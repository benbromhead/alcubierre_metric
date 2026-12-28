# A03 · Correctness attack 5 — positive coupling

<!-- review: correctness b53ff7464368e935250db397e913eb54bf5f095a2ed2fc856b640bc18b5f4478 -->

**Agent verdict: revise the comparisons and evidence map; hold external submission.** This is an independent mathematical correctness report, not peer review, a replay or a physical-relevance sign-off. I found no counterexample to the two chart theorems, the widening, the stated numerical enclosures or the new interior radiation example. I did find a counterexample to a range in the **linked synthesis**, a previously unexamined but accessible primary text, and a coordinate change needed to compare the proof witnesses literally. None requires narrowing the two theorems. Require independent clean replay and a **human QFT-on-curved-spacetime specialist** before submission.

**Object.** [Draft](positive-coupling.md) SHA-256 `b53ff7464368e935250db397e913eb54bf5f095a2ed2fc856b640bc18b5f4478`. Previous original checked separately: `1a361122c5e2d158ec4536d9d21f392e9b4abd47515307d0234e7ac27c0c9d52`. Findings below apply to the new bytes. I used the [six-draft requests](../../logs/002-six-draft-review.md), [register](../../logs/003-review-requests.md), later minor and interruption records (011, 012, 029, 035, 038, 046) and the new calculation leads in `20261228T070002Z` as questions to retest, not as proof. No advice in reports 1–4 transfers as approval.

| Symbol here | Fixed meaning |
|---|---|
| $e,n,b_0$ | Normal sign, proper normal coordinate and common positive warp: $(-1,t,a)$ or $(+1,s,b)$ |
| $H,U,X,Y,W$ | $b_0'/b_0,b_0^{-2},H^2+U,H'-U,Y+2X$; prime on these quantities is $d/dn$ |
| $G,T^Q,S_{\rm cl}$ | Total Einstein tensor, specified local curvature source and residual $G-T^Q$, all in gravitational units |
| $\alpha_c,\beta_c,c$ | Closed signed coefficients and inverse length; actual couplings $-e(\alpha_c,\beta_c)$ |
| $u,B,r,C$ | $-\alpha_c c^2,\beta_c c^2,B/u,\lvert\beta\rvert$ |
| $P,\mu,f,F$ | Schouten tensor, its metric coefficient, scalar-action derivative and null Ricci multiplier of (2) |
| $\rho,p,N$ | Closed residual density, pressure and sum; reused **as data**, not as the static observer's density and pressure |
| $T,x,z,q,K$ | $\tanh(cn),T^2,1-x$, profile polynomial and positive scale numerator |
| $P_F,P_\rho,P_N$ | Cleared polynomials of (8), with $z$ removed from the null numerator |
| $\eta,L,\ell,k$ | Conformal coordinate, total width, physical affine parameter, affine tangent |
| $C_r,C_*,\delta_*$ | Added radiation constant, maximum admissible constant, $C_*/\beta_c$; $C_*c^2$ is dimensionless |
| $G_{\rm N},\ell_P$ | Newton constant and its square root with light speed and $\hbar$ one |

## 1. Findings requiring attention

* **A03v5-C1 · material cross-paper correction, §§1, 6.4.** The [synthesis](frw-anec-classification.md) I compared had SHA-256 `3ad5d4b8f3b61a3d6eaa4cb1f9dfa67cb3376c0692f1735962013ca7f92faece`. Its abstract, §5.1 (especially lines 592–596), §6 and summary tables must not be used to justify a $0.85\%$ upper bound or $0.00285$ dimensionless upper bound. Even **endpoints** exceed these: $K=760$ left gives $\delta_*>0.008527$ and $K=821$ left gives $C_*c^2>0.0028534498$. The new draft correctly limits Table 4 to endpoints; its midpoint exceeds **all ten**, not just its row. The stronger, separately checked estimates below apply to these recipes only. Also, the synthesis's $-90$ vector offset compares two different subtractions, not a state term forced by the second prescription. Retain the correction in §6.4 and flag this disagreement where the companion is linked. This is not an objection to (1).
* **A03v5-C2 · primary-source correction, §7, S11b.2.** The publisher URL for Simon 1991 failed, but a public scan of **that paper** is readable; see [16] below. Replace the unqualified unchecked Simon entry with this limited comparison. The 1992 curved, matterless calculation [17] is closer than the 1991 flat linearization. Neither excludes the exact, reconstructed-source examples. In §2 specify that [13] is an equation-form comparison in this paper's curvature convention, not an import of its signed scalar (7).
* **A03v5-C3 · minor, §7 versus §5.** The Lean closed metric is diagonal in nested hyperbolic coordinates, **not** the displayed gnomonic pullback in the same coordinate variables. The change of variables below proves equivalence; add it to the witness map. No issue with the negated universals, which do not specify those coordinates.
* **A03v5-C4 · minor, S10e/S03e.** In (10) rename the scalar polynomial, degree and upper cut, e.g. $p_{\rm test},d_{\rm test},x_R$, rather than reusing $P,d,u$ from §§2, 4.1. Reserve $C$ for the coefficient magnitude, not the integration constant in §5, and $V$ for the potential, not also an unscaled null velocity. Prefer “null line” to “ray” for the two-sided curve. [Feff3 §2](../anec/round2/feff3.md) says sampled $N$, not explicitly $N/z$; the later recovery record describes the tail-divided variant in §4.1. Distinguish the sources for the detailed recipe. I did not reconstruct individual starts from private calls.

## 2. Reduction and attempts to break the sign transfer

**R12c, R12M1/A03-M1 and M1.1 resolved at formula level.** With $R_{ab}=m g_{ab}+2d w_a w_b$, $m=2\mu+R/6$ and $2d w^2=R-4m$, the Ricci-square null multiplier is $2m+2d w^2=R-2m$. Subtracting $2R/3$ gives $-4\mu$. This works for null and zero covectors. A rank-two difference cannot equal a nonzero multiple of an invertible four-metric. That proves uniqueness of $\mu$, not differentiability or equivalence to algebraic multiplicity. The product rule has the **plus** mixed term after solving for $f''/F$ along the line. Even positive scalar functions $e^\ell,e^{-\ell}$ have oppositely signed derivatives; this observation is not an on-shell example. No general endpoint term may be dropped. The abstract now gives the rank restriction and does not identify $F$ with a measured coupling.

**S12b, direct tensor check.** In proper normal gauge the intrinsic slice curvature is $-e$; the normal–slice symbols are $-eH g_{ij}$ and $H\delta^i_j$. The normal and slice sectional curvatures are $-e(X+Y)$ and $-eX$. Consequently the normal Ricci entry and slice multiplier are $-3(X+Y),-e(3X+Y)$ and $R=-6eW$. For any normal scalar the Hessian entries are its second derivative and $eH$ times its first derivative. Substitution in (1) gives normal entries $-6HR'-18eYW,3eX^2$ for the two corrections. If a tensor is represented by its normal entry and its slice multiplier, the null contraction divided by the squared normal velocity is the first minus $e$ times the second (extend the undivided identity to zero normal velocity). In coefficients of $1,\alpha_c,\beta_c$ the residual gives

$$
\begin{aligned}
\rho &: (3X,\;3YW-6HW',\;-3X^2),\\
N &: (-2Y,\;4YW+2(W''-HW'),\;4XY).
\end{aligned}
$$

The slice multiplier is $-ep$, not generally $p$. Differentiating with $X'=2HY$, $Y'=W'-4HY$ and $H'=Y+U$ cancels $\rho'+3HN$ coefficient by coefficient; no division by $H$. Vanishing slice divergence follows from metric compatibility and dependence on $n$ alone. Both $R$ and $\mu=-eX/2$ reverse, keeping $f,F$ fixed only under the stated simultaneous coefficient reversal. For an independent coordinate check the attachment starts with slice metric
$\mathrm{diag}(-e,1,1)/(1-e[-e y_1^2+y_2^2+y_3^2]/4)^2$ at the origin, differentiates the diagonal Christoffel formula and contracts *all* Ricci components. Homogeneity permits this frame. After cancelling slice scales, the tested differences have degrees at most $4,2,2,1,1$ in $H,U,H',W',W''$ respectively: Ricci is affine in $H^2,U,H'$, the algebraic corrections are quadratic, and scalar Hessians are linear in the two free higher jets. The Cartesian grid is thus an identity test by interpolation, not sampling along a particular cosmology.

**R5, R12P1/A03-P1.** The factors proved below give strict $N>0$ for all finite points of the unmodified examples. On the finite rows $N\le\rho$ and $2\rho-N\ge3c^2$; the large family has $N<\rho$. The canonical field $\varphi'=\sqrt N$ reproduces the residual with potential $-e(\rho-N/2)$; for the static case its kinetic norm is positive and a slice observer measures $p$, not $\rho$. The gradient is nonzero, so conservation yields the scalar equation. At an end put $h=\sqrt z$. Then $|d\varphi/dh|=\sqrt{P_N}/(q^2\sqrt{1-h^2})$ is analytic and nonzero at zero for each fixed allowed profile. Local analytic inversion suffices. No common potential, vacuum choice, stability or corresponding realization after a critical transfer follows.

| Tensor; yes = everywhere, no = fails somewhere | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Closed residual / its scalar | yes | yes | yes | no |
| Static residual / its scalar (five finite rows) | yes | no | no | yes |
| Either total $G$ | no | no | no | no |
| Either original $T^Q$ | no | no | no | no |
| Positive radiation by itself | yes | yes | yes | yes |
| Closed residual after transfer, $0\le C_r\le C_*$ | yes | yes | yes | no |
| Same residual, $C_r>C_*$ | no | no | no | no |
| Enlarged closed model source for $0\le C_r\le C_*$ | no | no | no | no |
| Independently unspecified quantum state | unknown | unknown | unknown | unknown |

Closed SEC fails in the tails where $\rho+3p\to-6c^2(1-B)$. The static principal data are $(p;\rho,-p,-p)$; SEC requires $N\ge0$ and $\rho-p\ge0$, while $p$ is eventually negative. A negative total null integral forces negative total contraction somewhere; a nonnegative residual there makes the specified model contraction no greater. WEC, DEC and SEC imply NEC by continuity. For the changed split $p-C_r/(3a^4)\le0$ makes residual NEC sufficient for DEC; failure of NEC rules out the other three. These conclusions are specific to the named tensors and the indicated transfer ranges.

## 3. Polynomial and scale attacks

**S03a, S03b, S03e.1, A03f/g.** I differentiated in $x$, not the paper's $T$ basis. If $j=q-2z\,dq/dx$, then $H/c=Tj/q$. With $X_0=xj^2+zq^4/K^2$ and $Y_0=zE$, $E=q(j+2x\,dj/dx)-2xj\,dq/dx-q^4/K^2$, the $z$ factor is removed *before* checking a tail. The two derivatives in `jet` implement $D=2Tz\,d/dx$ on an even rational expression, retaining the derivative of $T$ in the second step. In (5) $(1-\theta)u_0(r-r_0)=\theta u_1(r_1-r)$, so numerator inequalities extend affinely at fixed $x$, not at fixed proper time. Endpoints and alternate seam geometries are included. The three heights and two separate bridge heights are in the attachment; each is strictly below one in units of $\pi$.

I recovered **420 + 198 + 258** strictly positive transformed coefficients, with offsets on $P_F$, not $F$. Their least coefficients appear in that order below. Independently, over the original three recipes the raw minima obey
$$
4978.757\le\min P_F<4978.758,\qquad
689885673\le\min P_N<689885674,\qquad
\min P_\rho=456127914228267/10000.
$$
Upper tests are point evaluations and the density minimum is a compactified endpoint; the lower tests cover the entire intervals. I confirm the sharper **family** infimum $[.006575,.006577)$ for $F$ and supremum $(1.1995,1.20]$ for $2CX$ on Table 1. Those are not the extrema of each interpolant. All ten paired tests passed for $\rho/c^2\ge3(1-B)\ge1.9446$, $N/c^2\ge z/200$ (bridge $z/500$), $N\le\rho$ and the stronger DEC difference above. No dimensionful uniform density floor follows as $c\to0$ and $N$ itself tends to zero in both tails.

**R2, R3 analogue, S03a/c, S10b/d.** Reproduced per-interpolant ranges, using the adapted orthonormal frame and global sup norms of $Y$, not ratios at its zeros. For $D_j=C^{j/2}\|\partial_n^jY\|_\infty/\|Y\|_\infty$ use zero only for identically zero $Y$; $\mathcal B$ is §4.5's maximum of $|\alpha R|$ and the magnitudes of the $\beta$-scaled mixed Ricci eigenvalues.

| Row set | $\inf F$ | $\sup 2CX$ | $\mathcal B$ | $D_1$ | $D_2$ | $C\lvert R(0)\rvert$ |
|---|---|---|---|---|---|---|
| Table 1 | $[.006575,.040)$ | $(1.069,1.20]$ | $(1.8,2.1]$ | $(1.29,1.40]$ | $(3.86,4.28]$ | $>6.77$ |
| Bridge | $[.01,.09)$ | $(1.22,1.30]$ | $(2,2.3]$ | $(1.24,1.33]$ | $(3.76,4.15]$ | $>7.67$ |

The point $x=1/4$ defeats $F\ge1/2$ and makes $1-2CX<0$ at both ends of each row, hence everywhere in parameter, **not** everywhere in time. Removing a term at fixed geometry is not order reduction. The global $Y$ norm equals $Y(0)>0$ on these finite rows. Squaring the first derivative test preserves affinity; the second is checked with both signs. Lower witnesses use $T=13/50,0$. Table 1 gives $.11<C|R''(0)/R(0)|<.16$. All five fail amplitude $\le.1$ and each variation cutoff $\le.1^j$ separately, even scaling the derivatives by $|\alpha|$ instead. These cutoffs are diagnostic; there is no theorem here excluding other metrics satisfying them or a half-unit floor.

**Large family §6.1 (A03i/i.1), not a Lean root.** A fixed shape with a negative integral has $Y>0$ on an open interval. In end units, bounded $B$ on a subsequence permits a convergent subsubsequence and $u=B/r\to0$. The limiting NEC and $F\ge0$ give $1-2B\bar X=0$ on that interval, forcing constant $X$ and then $H=0$, inconsistent with $Y>0$. Unbounded $B$ permits a subsequence with $F/B\to-2\bar X<0$. Pigeonholing gives the finite-list obstruction. It does not apply to changing $q$.

For the changing shape I obtained both stated moments, $r_{\min}=16573167/592000<28$ and $dr/du=-1/(2u^2)-57/8<0$. The attachment removes $u$ from $P_F,Y_0$ and $u^2$ from $P_N$ exactly. All strict bivariate tests, including $P_\rho-zP_N$, pass at the stated depths. The derivative lower witnesses at $T=2/5,0$ and $|Y|/c^2\le11u$ give $D_1>26\sqrt B/11$, $D_2>108B/11$ while $\mathcal B\ge3B>3/2$. The nonzero linear coefficient $-439/50$ of $Y(0)/c^2$ ensures the denominator is of order $u$; the compact rational derivatives are also $O(u)$, so the $|\alpha|$-based rates alone vanish. This is a genuine failure of the **joint active-scale** test. At $u=0$ the strict signs are lost; $F_\infty=u(9/5+57u/4)$ rules out a common floor. No limit witness, sharp threshold below seven or uniform smallness is implied.

## 4. Radiation, vacuum and field dictionary

**R12a, R12P2/A03-P2; §§2, 6.3–6.4.** Tracing (1) gives $-6\Box R,E_4/2$ for the two tensors, so the Euler factor is $\beta=2(8\pi G_{\rm N})a_{\rm E}$ and $\alpha=(8\pi G_{\rm N})d_{\rm GP}$ before shifts. In units $\ell_P^2/(360\pi)$ the real-scalar, Dirac and vector pairs are $(1,1),(6,11),(\nu,62)$, with a Majorana half a Dirac and $\nu=-18$ versus $+12$. With the stated inverse-metric stress convention a matter-action addition $\lambda\int\sqrt{-g}R^2$ adds $2\lambda H^{(1)}$ before rescaling, so $\Delta\alpha=-96\pi G_{\rm N}\lambda$. The shift $-30$ units needs $+1/(1152\pi^2)$; it cannot change the Euler sign. Twelve scalars plus one vector give $(-6,74)$ versus $(24,74)$. Only the former unshifted enters the closed interval, neither enters the mirror. Substituting $r=37/3$ gives $u=2044287/98150000$, $c^2\ell_P^2=60\pi u\simeq3.92602$ and $R(0)\ell_P^2=6[2.64+(1000/680)^2]60\pi u\simeq113.13137$. Replication divides both by the copy count but leaves the dimensionless tests unchanged. The abstract now reports the regime, signs, chart restriction and principal numerical severity.

At fixed trace an isotropic conserved difference has pressure one third its density, hence density $C_r/a^4$. In [4] the vacuum tensor itself, not just its trace, agrees after the $H^{(3)}$ conversion. At $H=0$ identically, $Y=-X$, $W=X$, it gives $3(\alpha+\beta)/a^4$, i.e. 132 versus 222 per vector in corresponding units. A consistent shift moves the reference vacuum too. The extra $-90$ would arise only by holding the old reference fixed. This **does not** prove a Hadamard state on either extension or its chart restriction, nor supply boundary conditions or a controlled truncation. The draft takes the explicitly delimited route requested by P2.

**Table 4 and the interior attack.** For positive radiation moved to the model, NEC is exactly $C_r\le C_*=(3/4)\inf a^4 N$. Substituting (6), (9) gives $\delta_*=\inf 3K^4P_N/(4Bzq^8)$. The pole at $x=1$ is real; $x=0$ is an interior time, not an excluded endpoint. `rad` below tests every lower polynomial strictly and the next integer at the stated rational location. The ten ppm floors are **4799/5092, 8527/7070, 8111/5996, 3653/3627, 5570/6018** in Table 4 order. The common center refutes 3900 ppm throughout $K=616$; 4000 ppm survives on each of the other four rows. At $K=760$, equal weights on the coefficient pairs give $B=.30773$, $r=30773/1873$ (not the arithmetic ratio midpoint). Seven leaves at depth at most six and the upper witness $1093/10000$ give
$$
8769<10^6\delta_*<8770.
$$
Thus the new draft's distinct endpoint and interior quantifiers are essential.

**Additional independent recheck of A03h.2 and A03i.3 (R23v3E2b/c), not claims of an extra Lean certificate.** For each endpoint let $T_L(x),T_R(x)$ be its pointwise ppm ceilings. At fixed $x$ the mixed ceiling is $(1-w)T_L+wT_R$ with $w=\theta B_R/[(1-\theta)B_L+\theta B_R]$. Taking the infimum gives a concave function of $w$, which need not have its maximum at a vertex. The attachment places the maximum over these five recipes strictly between **8875 and 8876 ppm**. At $K=760$, $w=7381/10000$, $r=1400000/77857$ the lower check is uniform in $x$. For the upper check $x=2113/20000$ gives an increasing affine ceiling below 8876 through that weight, $x=0$ a decreasing one below 8876 from there onward. For other rows one common $x$ per row suffices. Similarly the minimum and maximum of $10^9C_*c^2$ lie strictly in $(804467,804468)$ and $(2853624,2853625)$, using affine tests on the unnormalized numerator. These bounds do not optimize over geometries outside the recipes.

For §6.1, independently extracting $J(x)=\tfrac34[u^2]P_N$ gives $J(1)=654003/10000>0$. The numerator $(3/4)P_N/(u^2 q^8)$ converges uniformly to $J$ on $[0,1]$ by exact factor removal and $q\to1$. Minimizers after dividing by $z$ stay away from $1$ by comparison to the bounded center value, so the infimum commutes with this limit. The strict lower test on $10^9J-164904282z$ and upper witness $x=1618989/12500000$ show
$$
.164904282 < \lim_{u\downarrow0} C_*c^2/u^2 < .164904283.
$$
The fractional limit $\delta_*/u^2$ is **twice** this, since $B\to1/2$. This confirms the draft's $O(u^2)$, not a dimensionful bound independent of the scaling choice.

## 5. Causality, completions and cuts

**R4/R6 analogues, §§5 and A.2–3 (analytical).** On the hemisphere $\cos\eta+Z_0>0$; differentiating the chart map uses $Z\cdot dZ=0$ and yields the required single smooth conformal representation. On the static chart $y=e^\omega>0$ and the polar map has conformal factor $b/y$ with increasing $\tau$. Neither requires surjectivity onto Minkowski. Along the line $d\ell=b_0^2d\eta=b_0\,dn$ (static $y=\sec\eta$, $d\tau=\sec^2\eta\,d\eta$). The positive floor guarantees a nonzero, all-real affine tangent. The total integrand is $-2Y/b_0^2$, with absolute integral at most $2L\|Y\|_\infty$. As an independent sign argument $v=1/b_0$ has zero endpoint trace and bounded $dv/d\eta=-H$. Dirichlet's inequality gives $\mathcal I\le2(1-\pi^2/L^2)\int v^2d\eta<0$. At $L=\pi$ this loses strictness, as it must for de Sitter. Also $W'/b_0\to0$, so residual NEC and (13) require a sign change of $Y$.

* **Closed.** Every designated segment has $|\Delta\eta|<\pi$, hence realizes round distance, including against competitors leaving the hemisphere. Integrating strict speed a.e. on a nondegenerate interval precludes an absolutely continuous future-timelike competitor. Other geodesics hit the omitted equator at finite affine length, and a diamond with tips near the cut contains a sequence escaping to it. The hemisphere is extendible, incomplete and not globally hyperbolic. On the full sphere symmetry retains all signs, causal curves have spatial limits at interior time endpoints, and the time slices are Cauchy. Conservation of $a^2|dZ/d\ell|$ and the constant metric norm bound both velocities; compact spatial slices and bounded time on every finite affine interval give continuation even for spacelike geodesics. The full product meets both hypotheses of [14], giving $C^0$-inextendibility.
* **Static.** The flat sector has the stated missing-axis diamond; $y=\tau\to\infty$ at fixed $s,z_{\rm spatial}$ is a different, finite-affine null escape since $\int_1^\infty y^{-2}dy<\infty$. The universal AdS fiber, not periodic time, removes this horizon. Its optical spatial metric is pulled back from the round sphere by $(\sin\chi\,e^{i\psi},\cos\chi\,e^{i\eta})$. The line becomes $\chi=0,T_g=\eta$; again no shorter path than the round distance and hence no timelike shortcut. Fiber homogeneity preserves the local inequalities; the diamond with center times $\pm2$ still approaches $\chi=\pi/2$, so **no** global hyperbolicity. Fiber reparametrization $d\sigma=d\ell/b^2$ gives constant signed speed squared $J_{\rm fib}$ and the global quadric equation $Z_{\rm fib}''=J_{\rm fib}Z_{\rm fib}$ in $\sigma$, liftable to the cover. Bounded $d\sigma/d\ell$, $(ds/d\ell)^2=g(k,k)-J_{\rm fib}/b^2$, and the smooth normal acceleration continue all affine geodesics. A proper connected same-dimensional $C^2$ extension would admit a geodesic exiting in finite parameter in a convex normal neighborhood, contradicting completeness. No $C^0$ conclusion from [14] here.

Neither full spacetime was required to be a single chart of the frozen law. The cuts protect the prescribed chart description, not the matter signs. No conclusion about a sibling metric or all complete **charts** follows.

## 6. Formal and revision audit

**R1/R12e/S12b: public export confirmed; clean replay and complete historical trail open.** I inspected read-only `proof_status` for precisely the following three projects and the public [source tree at ac594619](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs). All 54 public files matched the local export byte-for-byte after UTF-8 retrieval, including 48 input hashes in the checksum and receipt maps, the three checksum files and three receipt files. Each `Challenge.lean` rehashed from numbered lines and was intact. Prefixes through line 262 occur literally in the proofs (`W2Base1` for the bridge); the static specification differs from the others there only by a heading. All targets are in `MasterConjecture`; the frozen theorem's `sorry` is a specification, not proof evidence.

| Project suffix after `anec-effective-coupling-` | Statement / proof / local records | Scope |
|---|---|---|
| `wide` | [274–278](../proofs/anec-effective-coupling-wide/Challenge.lean#L274-L278) / [8612–8630](../proofs/anec-effective-coupling-wide/src/Main.lean#L8612-L8630) / [120, 121](../proofs/anec-effective-coupling-wide/receipts.json) | `effective_coupling_wide`, closed, $10\le r\le28$ |
| `static-wide` | [273–276](../proofs/anec-effective-coupling-static-wide/Challenge.lean#L273-L276) / [8636–8650](../proofs/anec-effective-coupling-static-wide/src/Main.lean#L8636-L8650) / [123, 128](../proofs/anec-effective-coupling-static-wide/receipts.json) | `effective_coupling_static_wide`, mirror, $10\le r\le28$ |
| `wide2` | [274–281](../proofs/anec-effective-coupling-wide2/Challenge.lean#L274-L281) / [573–601](../proofs/anec-effective-coupling-wide2/src/Main.lean#L573-L601) / [155, 161](../proofs/anec-effective-coupling-wide2/receipts.json) | `effective_coupling_wide2`, both signs, $7\le r\le10$ |

Recomputed SHA-256 pairs, Challenge then accepted Main, in table order:

```text
27848f7b387bd5082a20960511b6124dbe627a9841e5110a3f4a49364233105b  8afe4e9689c05f1e5e78a7d40467c665e7b95c774d9ec1c3b4428d6c92c02e1b
94eebbe787179c1bf932948e47988ea9b42ce66b8f3c591e4fdfe4e6db2c1f71  b9125fd73d71c44c968c5e04f1f42307ed78b13571684c9b6ebb73e5c2c10816
0af3d1e8e98bd477b1543a1e70f853450f092ff33efd34be6387aa4007750d11  4f6b9ac3bd189f04d1e6b60a89ba7f8c7b7967ef1d4cf43e572936099033ad86
```

Lines 19–64 define the same coordinate curvature and inverse contractions as (1); 103–134 and 187–191 require an all-real affine curve with everywhere nonzero null velocity, no AC future-timelike competitor a.e., and `Integrable` of the **total**, not an improper or artificially zero integral. Lines 158–182 and 199–237 require a smooth Lorentzian metric with timelike coordinate differential, all component equations, one global smooth conformal representation, smooth symmetric conserved total and residual and global causal WEC or null NEC. Auxiliary flat and radiation definitions do not constrain the roots. Lines 245–262 use the actual Schouten formula despite the inaccurate eigenvalue gloss at 248–250. Closed clauses are WEC plus both signs positive, WEC plus $F>0$, NEC plus $F>0$, always with the rank restriction; mirror clauses have only NEC with both or just $F>0$. The case splits at $14,20$ and $17/2$ include equality; quantification is **for every pair there exists a witness**, not one fixed metric independent of the pair. The forms do not assert FRW classification, quantitative floors, DEC/SEC, absence of static WEC, changing split, extensions, reconstructed matter, slow variation or §6.1.

**Coordinate bridge for C3.** In [closed Main](../proofs/anec-effective-coupling-wide/src/Main.lean#L4413) 4413, 4475–77, 5647–48 and `W2Base3` 229, 291–93 the successive spatial weights are prefix products of $\operatorname{sech}^2\xi_i$ in formal coordinates $\xi_i$. Put $s_i^*=\operatorname{sech}\xi_i$, $t_i^*=\tanh\xi_i$. Then
$$
(Z_0,Z_1,Z_2,Z_3)=(s_1^*s_2^*s_3^*,t_1^*,s_1^*t_2^*,s_1^*s_2^*t_3^*).
$$
Differentiating gives exactly those weights. The map to §5 is $y_i=Z_i/Z_0=\sinh\xi_i\prod_{j>i}\cosh\xi_j$, a global triangular diffeomorphism by inversion from the last coordinate back. In particular `gamH` uses $\xi_1=\operatorname{arsinh}(\tan\eta)$, giving the paper's $y_1=\tan\eta$. The static `Ex`, `adsm`, `gamA` at 3051, 3066 and 3882 implement the coordinates of Appendix A. The three `qP` definitions at 6167, 6850, 7507 in both long files and `W2PaDefs`/`W2PbDefs` 15 use $q(T^2)$, matching all five rows. This bridge is a hand check, not a new root.

**Chronology.** UTC, 11–12 Dec 2026: closed lock 23:51:59, attempt 150 23:58:02, static lock 23:59:00; closed plain finished 00:02:25, bridge lock 00:06:20, closed paranoid 00:13:21. Static 152 failed 00:22:26, 153 proved 00:26:35, plain/paranoid finished 00:30:07 / 01:21:43. Bridge 177 failed 04:00:48. The 8,122-line ledger code hashes to `0bd6ae7bd9e22737084f72b634c30de0d480263b2cdec1e9f25e7bd10aed3155`, **not** either receipt. The actual 603-line split Main matched both at 07:11:09 / 09:29:39. In dependency order the 27 `W2` modules plus Main have aggregate `eec34cddbc6618900140e38fe7264b740e357d532b335c65fe9d2a44ec6284c2` (hash lowercase hex digests joined by LF, no trailing LF), as in [011](../../logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md). The first two lemma codes match their receipts; bridge successful submission history and separate axiom-audit output remain unavailable. Its empty ledger axiom list is not axiom freedom.

All six comparator records are accepted, exit zero, plain then paranoid. Each exported configuration is `Challenge` versus `Main` for one named target, nanoda enabled, permitting `propext`, `Classical.choice`, `Quot.sound`; plain reports nanoda and lean-default, paranoid additionally leanchecker-paranoid, lean4lean, con-leche and con-ron. Lean `v4.35.0`; Mathlib Lake pin, resolved revision and recorded export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. All three manifest package arrays agree, including the eight resolved transitive commits ([manifest](../proofs/anec-effective-coupling-wide/lake-manifest.json)). `inputRev` is the tag `v4.35.0` rather than the commit request. The historical warning is described by the [export notes](../proofs.md); it did not appear in the short status tails I inspected. These are accessible replay **inputs**, not independent replay, historical cache, checker-binary or import attestations. Missing historical artifacts remain internal-only or unavailable; I ran no Lean job.

[Report 1](positive-coupling.review.md) concerns `8d116a903f9ad8b7cf3bd6a9e30ac1364c007c1dc7a7cd40d4751f53ff4ec1f6` (historical binding, not independently recovered); [2](positive-coupling.review2.md), [3](positive-coupling.review3.md) and [4](positive-coupling.review4.md) concern `385fd92010ddd66d57bc4aa53cbb541a0b3c7613d9850e164928cf40cadb1d44`. Rehashed report prefixes are `f84e690d`, `dc0461a8`, `26cae60d`, `dc2acfd5`. Public ancestry and paper bytes: [09bb91e](https://github.com/benbromhead/alcubierre_metric/commit/09bb91e90f4167d3df0c4f1a0dae35d97789fbaa) had `385fd920`, none of the three exports; [8c403a4](https://github.com/benbromhead/alcubierre_metric/commit/8c403a4e258fbed3b7d139e198120925b7c16d23) backfilled 9/9/36 files together, same paper; [fdf8f32](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) and `ac594619` had `1a361122`, not this revision. This is not a public challenge-first chronology.

## 7. Primary passages and request dispositions

Numbers [1]–[14] follow the manuscript. I inspected the indicated full-text passages, not just landing pages; [15]–[19] are additions for this review.

* [1, Condition 1, pp. 2–3](https://arxiv.org/pdf/0705.3193v2) concerns the **full**, self-consistent stress where semiclassical gravity applies, explicitly well below Planck curvature. [2, §III (37)–(42)](https://arxiv.org/pdf/0910.5925v2) prescribes a localized conformal perturbation and integrates a negative null contraction; its negative parameter called beta is not the mirror coefficient in (1). [5, (2.3)–(2.6), Theorem 3(b)](https://arxiv.org/pdf/2605.18965v2) uses the same affine weighting and positive closed curvature contribution. Bounded curvature combinations, the floor, bounded $H$ and finite $L$ ensure both bulk terms are finite here. Neither that convergence result nor a bounce proves the split or achronality.
* **R12a/S03c:** [3, §2 after (14)](https://arxiv.org/pdf/2012.10554v2) relates scheme dependence to a finite local $R^2$ action. [4, (2.13a,b), (2.14e), (4.1)–(4.3)](https://arxiv.org/pdf/2308.11040v1) uses the same first tensor, opposite third tensor and a **plus** coefficient on the latter; its homogeneous isotropic closed-vacuum comparison is stronger than trace matching alone. [7, (3.1)–(3.9) and following paragraph](https://arxiv.org/pdf/0712.2786v3) separates a traceless state piece, counts Majoranas and fixes the Euler normalization. [11, (2.3)–(2.10), (2.15)–(2.16) and following paragraph, (2.27)–(2.28)](https://arxiv.org/pdf/hep-th/0010232v4) counts Dirac fermions, explicitly contrasts point splitting/zeta versus dimensional regularization, and gives a vacuum constant equal to **their** $\alpha/2$, not universally zero in every decomposition. Their continued closed de Sitter has $Y=0,L=\pi$. I used [4] for the variation sign, not a Euclidean-to-Lorentzian counterterm identification.
* **R12b/d addressed, R12c comparison retained.** [6, (2)–(4) and following paragraph](https://arxiv.org/pdf/hep-th/0602260v2) reverses normal sign, potential and slice curvature, not both anomaly coefficients. [7, (2.2), §3.1 n. 6](https://arxiv.org/pdf/0712.2786v3) allows the AdS ansatz but excludes that case in its horizon argument. [9, (2), text at (13), (16)–(18)](https://arxiv.org/pdf/1211.4628v1) uses flat slices and sets the derivative anomaly to zero; no assertion of an error in its normalization is needed. [10, (2), (16), (18), (23)–(27), n. 6](https://arxiv.org/pdf/0809.0005v2) has a subcritical wall, a width- and boundary-dependent Casimir term and no finite $R^2$ contribution. [8, §2.3 (2.8)–(2.11)](https://arxiv.org/pdf/gr-qc/0003025v2) treats endpoint and possible pole terms for a nonminimally coupled scalar, not this stress law.
* **S11b, S11b.1.** [12, §III (3.5)–(3.11)](https://arxiv.org/pdf/gr-qc/9211002v1) substitutes first-order radiation-plus-$\Lambda$ dynamics and explicitly divides by $\dot a$ at (3.8). The new manuscript does neither. Expanding v1 (3.12)–(3.13) gives $2\dot a_0\dot a_1=-a_1/(2a_0^3)-\tilde\alpha_3/a_0^6$, not the plus correction printed in (3.14). This comparison is unused; the [journal](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.47.1339) returned 401 and remains unchecked. [13, (1)–(7)](https://arxiv.org/pdf/0807.2443v2) has the null projection structure of (3) for the selected Lagrangian and $\beta=0$, but additional focusing inequalities; its (7) gives $-6H^2(1-q_{\rm dec})$, opposite to the draft's flat scalar. Translate conventions before comparing any signed coefficient. [14, Theorem 1](https://arxiv.org/pdf/1704.00353) requires a time-oriented at least $C^2$ spacetime, global hyperbolicity and timelike geodesic completeness, not one complete line.
* **S11b.2, C2.** [15, Simon 1990 p. 3730 §§V–VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11) distinguishes quantum origin from a requirement that corrections remain small. [16, Simon 1991 p. 3313 (18)–(24)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1991.pdf#page=6), scan SHA-256 `61b0ad05165a4677f1a3f4cc8beb25a92b00fd9759e0ec9676664778c4be92aa`, keeps perturbatively expandable solutions of the **linearized flat-space** equations through first order; one cannot divide by $\hbar$ while retaining that accuracy. This is the work cited as inaccessible in §7. [17, Simon 1992 pp. 1954, 1957–58 (6)–(9), (30)–(38)](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2) uses a particle-free homogeneous isotropic state with local corrections on the left. In (9) the derivative bracket equals $2HW'-YW$ and the algebraic bracket $X^2$. Comparing the **displayed Friedmann equations** gives $\alpha_c=6(\alpha_S+\beta_S),\ \beta_c=-\gamma_S$ with his subscripted coefficients, not equality of like-named symbols. On the matterless perturbative closed branch $\widetilde\Lambda=\Lambda(1-\gamma_S\Lambda/3)$ through first order, not the arbitrary residual and unreduced dynamics here.
* **S11a open; S11a.1 limited evidence.** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757) and [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) were unavailable (401, including alternative full-text endpoints); [Starobinsky 1980](https://doi.org/10.1016/0370-2693(80)90670-X) provided metadata, not readable primary equations. No priority inference. I did read [18, Anderson erratum, lower notice p. 2695](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.2695.2): the lower limit of (3.3) is the beginning of the universe and only the time-symmetric bounce ACS, existing for **their** ratio above three, has finite probability there. This is not an ANEC threshold or an identified coefficient map. [19, Starobinsky 1981 pp. 438–439 (1)–(4)](http://jetpletters.ru/ps/1520/article_23236.pdf#page=1) uses opposite metric signature, photon $k_2=62,k_3=-18$, scales $360\pi/(G_{\rm N}k_2),-360\pi/(G_{\rm N}k_3)$ and nonlocal polarization in perturbations; it does not substitute for the 1980 paper or give stability of the profiles.

**Remaining routing, not blanket closure.** R2–6 above are rechecks for this paper only. **S03d** is addressed by the restricted abstract, (2) and Appendix A. **S03e** is addressed as a disclosed discovery heuristic with explicit seeds, grid, rounding and exact rejection test, not recovery of every historical search or proof of optimality (C4). **R7/S10a**: keep a technical companion for the raw arithmetic, reconstruction and transfer test, not a second classification. The common hypothesis map belongs with the flat-first synthesis; correct C1 there and keep chart and full-spacetime cases distinct. **R9/S10c**: title and abstract concern conditional cosmology, not propulsion, P05 or a validated public workflow. **S10d/e**: meanings of residual, coupling, derivative diagnostic and completeness are explicit; retain C4. The eight Markdown tables have consistent row widths, all 18 relative file targets exist, the six proof line ranges match, and the numbered source targets resolve; reference access is not the same as equation verification. **S12a**: this is only the independent correctness half; require a separate physical-relevance report on the exact same digest, with its own calculation. **S12b**: both tensor checks and the revision trail are above, with R1 limitations. **R8/S12c** remain open. No automated disposition authorizes submission.

## 8. Attached independent calculation

Command: **`python3 -`** with the complete Python block on standard input and assertions enabled. Standard library only; I ran it in isolated Python 3.12.3 with fresh globals, no project imports, input files or external services. `build` returns $P_F,P_\rho,P_N,X_0,Y_0,W_0$, the factor of $Tz$ in $Y_1$, then $Y_2,W_2$. `bern` uses a common denominator times the degree factorial, so division by each binomial is exact. `split` clears a new power of two and `test` fails on an unresolved leaf. `box` converts the independent $u$ coefficients first, then checks the entire $x$ interval. The program uses no search outputs except explicitly transcribed rational witnesses. These are arithmetic and tensor checks, **not Lean**.

```python
from fractions import Fraction as R
from itertools import product
# Diagonal metric in normal / stereographic slice coordinates at slice origin.
# i is the diagonal index; c,d are coordinate derivative indices.
I=range(4); count=0
for e,H,U0,J in product((-1,1),range(-2,3),(1,4,9),(-1,0,1)):
 sig=[e,-e,1,1]; g=[R(e)]+[R(v,U0) for v in sig[1:]]
 def d(i,c): return 2*H*g[i] if i and not c else 0
 def dd(i,c,m):
  if not i or c!=m: return 0
  return g[i]*(e*sig[c] if c else 2*(J+2*H**2))
 def G(a,i,j): return ((a==j)*d(a,i)+(a==i)*d(a,j)-(i==j)*d(i,a))/(2*g[a])
 def DG(m,a,i,j):
  num=(a==j)*dd(a,i,m)+(a==i)*dd(a,j,m)-(i==j)*dd(i,a,m)
  return (R(num,2)-G(a,i,j)*d(a,m))/g[a]
 def ric(i,j):
  return sum(DG(k,k,i,j)-DG(j,k,i,k)+sum(G(k,k,h)*G(h,i,j)-G(k,j,h)*G(h,i,k) for h in I) for k in I)
 X=H*H+U0; Y=J-U0; W=Y+2*X
 v=[ric(i,i) for i in I]; S=sum(v[i]/g[i] for i in I); norm=sum((v[i]/g[i])**2 for i in I)
 assert all(ric(i,j)==0 for i in I for j in I if i!=j)
 assert S==-6*e*W and v==[-3*(X+Y)]+[-e*(3*X+Y)*g[i] for i in I if i]
 for V,Z in product((-1,1),repeat=2):        # free W', W''
  h=[-6*e*(Z*(i==0)-G(0,i,i)*V) for i in I]; box=sum(h[i]/g[i] for i in I)
  def parts(i):
   m=g[i]; r=v[i]; t=r-m*S/2
   h1=2*h[i]-2*m*box+m*S**2/2-2*S*r
   h3=r*r/m-2*S*r/3-m*norm/2+m*S**2/4
   return t,-e*h1/6,-e*h3
  rho=(3*X,3*Y*W-6*H*V,-3*X**2); N=(-2*Y,4*Y*W+2*(Z-H*V),4*X*Y)
  assert parts(0)==rho
  for i in I[1:]: assert tuple(q-e*r/g[i] for q,r in zip(rho,parts(i)))==N
  dX=2*H*Y; dY=V-4*H*Y
  dr=(3*dX,3*dY*W+3*Y*V-6*J*V-6*H*Z,-6*X*dX)
  assert all(r+3*H*n==0 for r,n in zip(dr,N)); count+=1
print(count,'normal/slice and conservation identities')
from fractions import Fraction as R
from math import comb, factorial, lcm
class P(dict):                         # keys = powers of x and u
 def __add__(a,b):
  c=P(a)
  for i,v in poly(b).items(): c[i]=c.get(i,0)+v
  return P((i,v) for i,v in c.items() if v)
 __radd__=__add__
 def __neg__(a): return a*(-1)
 def __sub__(a,b): return a+(-b)
 def __rsub__(a,b): return (-a)+b
 def __mul__(a,b):
  c=P(); b=poly(b)
  for (i,j),v in a.items():
   for (k,h),w in b.items():
    t=i+k,j+h; c[t]=c.get(t,0)+v*w
  return P((i,v) for i,v in c.items() if v)
 __rmul__=__mul__
 def __pow__(a,n): return poly(1) if n==0 else a*(a**(n-1))
 def dx(a): return P(((i-1,j),i*v) for (i,j),v in a.items() if i)
 def at(a,t): return sum(v*t**i*U**j for (i,j),v in a.items()) if any(j for i,j in a) else sum(v*t**i for (i,j),v in a.items())
 def stripu(a,k):
  assert min(j for i,j in a)>=k
  return P(((i,j-k),v) for (i,j),v in a.items())
def poly(b): return b if isinstance(b,P) else P({(0,0):b})
x=P({(1,0):1}); U=P({(0,1):1}); z=1-x
def qpoly(v): return sum(t*x**j for j,t in enumerate(v))
def mean(v): return sum(t*R(comb(2*j,j),4**j) for j,t in enumerate(v))
def build(q,K,u,B):
 d=q.dx(); j=q-2*z*d; g=q**2; k=g*g*R(1,K*K)
 X=x*j*j+z*k; E=q*(j+2*x*j.dx())-2*x*j*d-k; Y=z*E; W=2*X+Y
 def jet(w):
  m=2*(q*w.dx()-2*d*w)
  return m,(1-3*x)*q*m+2*x*z*(q*m.dx()-3*d*m)
 m,h=jet(W); a,b=jet(Y)
 F=g+2*u*W-2*B*X
 p=3*X*g-3*B*X*X-3*u*Y*W+6*u*x*z*j*m
 n=-2*E*F-2*u*(h-x*j*m)
 return F,p,n,X,Y,W,a,z*b,z*h
# Polynomial -> normalized Bernstein array multiplied by a positive integer.
def bern(p):
 assert all(j==0 for i,j in p)
 n=max(i for i,j in p); L=lcm(*(v.denominator for v in p.values()))*factorial(n)
 t=[int(p.get((i,0),0)*L)//comb(n,i) for i in range(n+1)]
 return [sum(comb(k,i)*t[i] for i in range(k+1)) for k in range(n+1)],L
def split(t):                         # each child gains a factor 2^n
 l=[]; r=[]
 while t:
  l.append(t[0]<<(len(t)-1)); r.append(t[-1]<<(len(t)-1))
  t=[a+b for a,b in zip(t,t[1:])]
 return l,r[::-1]
def test(t,d,strict):
 if min(t)>0 or (not strict and min(t)==0): return 1
 assert d>0 and min(t[0],t[-1])>=0, (d,t[0],t[-1])
 return sum(test(a,d-1,strict) for a in split(t))
def check(p,d=0,strict=False): return test(bern(p)[0],d,strict)
rows=[
 (680,[-820,485,-446,289,-129],[(10,2631,4799,0,2),(14,1813,5092,0,1)]),
 (760,[-558,223,-195,109,-57],[(14,2229,8527,117,7),(20,1517,7070,0,0)]),
 (821,[-388,101,-88,38,-24],[(20,1759,8111,83,6),(28,1238,5996,0,0)]),
 (616,[-1080,868,-980,1035,-1008,669,-235],[(7,3282,3653,0,3),(R(17,2),2609,3627,0,1)]),
 (615,[-1069,817,-890,898,-850,550,-194],[(R(17,2),2674,5570,0,2),(10,2212,6018,0,0)])]
seq=[[],[],[]]
def tab2(p,cut,out):
 t,L=bern(p); n=len(t)-1
 for j in range(cut):
  left,t=split(t); L*=2**n
  out.extend(R(v*comb(n,i),L) for i,v in enumerate(left))
 out.extend(R(v*comb(n,i),L) for i,v in enumerate(t))
def rad(K,q,B,n,j,h,d):
 v=4*B*z*q**8; w=3*10**6*K**4*n-j*v
 count=check(w,d,True); assert (w-v).at(h)<0
 return count
for row,(K,v,ends) in enumerate(rows):
 cs=[1000]+v; q=qpoly(cs); g=q*q; t=R(1,4); low=row>2
 print(K,mean(cs)/K,end=' '); check(q-100,3); check(1001-q,3)
 for side,(r,s,j,k,d) in enumerate(ends):
  u=R(s,100000); B=r*u; F,p,n,X,Y,W,a,b,h=build(q,K,u,B)
  assert 3*(1-B)>=R('1.9446')
  for w in (p-3*(1-B)*g*g,p-z*n,2*p-z*n-3*g*g,n-R(1,500 if low else 200)*g*g): check(w,3)
  if not low:
   idx=2*row+side
   tab2(n,[2,1,1,0,0,0][idx],seq[0])
   tab2(F-R([12328076,2489533,10101781,2920759,9037860,2651573][idx],1000),side,seq[1])
   tab2(p,0,seq[2]); check(F-R('4978.757'),11); check(n-689885673,16); check(p-R(456127914228267,10000))
   if idx==0: assert n.at(R('.804641'))<689885674 and p.at(1)==R(456127914228267,10000) and (2*B*X-R('1.1995')*g).at(R('.229'))>0
   if idx==1: assert F.at(R('.264156'))<R('4978.758')
   if idx==5: assert (F-R('.006577')*g).at(R('.276'))<0
   assert R('.11')<B*abs(h.at(0))/(g.at(0)*W.at(0))<R('.16')
  l,f,m,M,A,D,E,G,I,J,S=map(R,('0.01 .09 1.22 1.30 2 2.3 1.24 1.33 3.76 4.15 7.67' if low else '.006575 .040 1.069 1.20 1.8 2.1 1.29 1.40 3.86 4.28 6.77').split())
  check(F-l*g,7); check(M*g-2*B*X,7)
  assert (F-f*g).at(t)<0 and (2*B*X-m*g).at(t)>0
  y=Y.at(0)/g.at(0); assert y>0
  for w in (y*g-Y,y*g+Y,W,W.at(0)*g-g.at(0)*W): check(w)
  for w in (6*u*W,3*B*(X+Y),B*(3*X+Y)):
   check(D*g-w,3); check(D*g+w,3)
  assert (3*B*(X+Y)-A*g).at(0)>0 and (6*B*W-S*g).at(0)>0
  for w in (G*G*y*y*g**3-B*x*z*z*a*a,J*y*g*g+B*b,J*y*g*g-B*b): check(w,3)
  assert (B*x*z*z*a*a-E*E*y*y*g**3).at(R(13,50)**2)>0 and B*abs(b.at(0))>I*y*g.at(0)**2
  print(j,rad(K,q,B,n,j,R(k,1024),d),end=' ')
  assert R('.00080')<=B*j/10**6 and B*(j+1)/10**6<=R('.002854')
  assert (j>4000 if K!=616 else j<3899 and k==0)
  if K==760:
   if not side: old=u,B
   else:
    um=(u+old[0])/2; bm=(B+old[1])/2; nm=build(q,K,um,bm)[2]
    print('mid',bm/um,8769,rad(K,q,bm,nm,8769,R(1093,10000),6),end=' ')
 print()
for s in seq: print(len(s),min(s))
ca=[R(j,2000) for j in [-7400,16180,-2174,-1880,389]]
cb=[R(j,100) for j in [-415,668,5020,-2246,-4027]]
q=1+U*qpoly(ca)+U**2*qpoly(cb); B=(1+R(11,5)*U-R(57,4)*U**2)*R(1,2)
lim=R(37,2000); F,p,n,X,Y,W,a,b,h=build(q,1,U,B)
def box(p,d=0):
 m=max(j for i,j in p); r=max(i for i,j in p); count=0
 for k in range(m+1):
  w=P()
  for (i,j),v in p.items():
   if j<=k: w[i,0]=w.get((i,0),0)+v*lim**j*R(comb(k,j),comb(m,j))
  count+=check(w,d,True)
 print((m,r,count),end=' ')
print('moments',mean(ca),mean(cb),'r_min',sum(v*lim**(j-1) for (i,j),v in B.items()))
for w in [q,F.stripu(1),p,p-z*n,n.stripu(2),11*q*q+Y.stripu(1),11*q*q-Y.stripu(1)]: box(w,4 if w==n.stripu(2) else 0)
T=R(2,5);box((T*z*a.stripu(1)-26*q**3).at(T*T));box((b.stripu(1)-108*q**4).at(0));print()
print('central leading Y',Y[0,1]); r=R(37,3); l=R(2631,100000); v=R(1813,100000)
u=(14-10)*l*v/(l*(r-10)+v*(14-r)); print('field u',u)
# Independent relative and absolute tests, plus the u -> 0 limit.
for row,(K,v,ends) in enumerate(rows):
 q0=qpoly([1000]+v); D0=4*z*q0**8; arr=[]
 for side,(r,s,*rest) in enumerate(ends):
  u=R(s,100000); B0=r*u; N0=build(q0,K,u,B0)[2]; P0=3*K**4*N0
  check(10**9*P0-804467*D0,3,True)
  if K==616 and side: assert (10**9*P0-804468*D0).at(0)<0
  if K==821 and not side: check(10**9*P0-2853624*D0,12,True)
  hit=[0,R(2113,20000),R(203331,2500000),0,0][row]
  assert (10**9*P0-2853625*D0).at(hit)<0
  arr.append(P0*R(10**6,B0))
 if K!=760:
  hit=R(83,1024) if K==821 else 0
  assert all((a-8876*D0).at(hit)<0 for a in arr)
 else:
  L0,R0=arr; w=R(7381,10000); mix=(1-w)*L0+w*R0
  assert check(mix-8875*D0,7,True)
  assert (R0-L0).at(0)<0<(R0-L0).at(R(2113,20000))
  assert all((mix-8876*D0).at(t)<0 for t in [0,R(2113,20000)])
  print('relative max: 8875..8876, witness r',1/((1-w)/14+w/20))
print('absolute extrema in 10^-9 units: 804467..804468; 2853624..2853625')
lead=P(((i,0),v*R(3,4)) for (i,j),v in n.items() if j==2)
print('tail',lead.at(1),'limit leaves',check(10**9*lead-164904282*z,18,True))
assert (10**9*lead-164904283*z).at(R(1618989,12500000))<0
```

Observed output (after the tensor check: $K,L/\pi$, endpoint ppm floors with leaf counts, midpoint ratio/floor/leaves where applicable, then Table 2 counts and minimum unnormalized coefficients; triples are degrees in $u,x$ and strict leaf totals):

```text
360 normal/slice and conservation identities
680 174023/174080 4799 3 5092 2
760 194423/194560 8527 8 7070 1 mid 30773/1873 8769 7
821 52535/52544 8111 7 5996 1
616 1261335/1261568 3653 4 3627 2
615 628277/629760 5570 3 6018 1
420 38241587882207445633900954882639/30091611558208895713280
198 1282357839932006303/77577846784000
258 456127914228267/10000
moments -77617/256000 -193/12800 r_min 16573167/592000
(2, 4, 3) (9, 17, 10) (18, 34, 19) (18, 34, 19) (16, 33, 56) (7, 17, 8) (7, 17, 8) (9, 0, 10) (11, 0, 12)
central leading Y -439/50
field u 2044287/98150000
relative max: 8875..8876, witness r 1400000/77857
absolute extrema in 10^-9 units: 804467..804468; 2853624..2853625
tail 654003/10000 limit leaves 21
```
