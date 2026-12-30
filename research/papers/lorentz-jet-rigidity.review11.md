# R17 / A08e v6 · independent physics review

<!-- review: physics 4dbeffcb87f9b21326572783b770375a5d5ab5b0f80dd27e9d27003810fa9e98 -->

**JetPhysicsVI · agent verdict: retain as a conditional mathematical companion; hold submission.** This is not peer review. For the prescribed local split (8), no independent traceless data, a single-valued profile and one unbroken variable-argument null chord complete both ways **in the chart**, I find the application sound. The recorded jet implication stops at $3/11$, the analytical one in [v6](lorentz-jet-rigidity.md) at $15/26$. Neither requires low Planck curvature or slow variation. The products at $3/4$ have negative infinite total integral, not finite ANEC violations. **Separately**, I find the later one-sided argument through $94/125$ sound with the additional selected-end condition. It does not increase the unconditional bound or cover a changed stress prescription. I find no state construction, general small-and-slow theorem or sharp general threshold here.

**Evidence cutoff.** I hashed the draft (marker), [S requests](../../logs/002-six-draft-review.md) `4003a69e`, [R requests](../../logs/003-review-requests.md) `f7b883ed`, [earlier throat](../../logs/20261228T180002Z.md) `6442307c`, [v5 record](../../logs/20261229T090002Z.md) `39a3cb959859b9f28f2f5469fb4950cdd42345565734e136878f48c5787270ca` including lines 254–305, and v5 `edeae436` with [8](lorentz-jet-rigidity.review8.md) `37ca888d` and [9](lorentz-jet-rigidity.review9.md) `320c31c4` (SHA-256 or prefix). [Later evidence](../../logs/20261230T050002Z.md) only through byte 5242 `addb5ebb1812eb89aaae1a0a1e2910471fec22941871267afe3f6684a6ceeb22` for .34–36, extended through byte 8958 `92845a45de9767649776d5cd72c75e253b1442b6d467e7ca94736c0172b5e829` for .37–38. I did not consult a companion v6 review. Equations and bibliography numbers refer to v6 unless indicated.

| Notation | Meaning in this report |
|---|---|
| $q,Q,\ell,p,p_j,H,U,\theta$ | Minkowski square, transported value, normalized affine parameter, inverse conformal factor, argument jets, $p^2,pp_1,-U$ |
| $m,X,R,u,v,N,\kappa,T$ | (1), (4); $T=p^2N$ is a contraction |
| $g,J,G,T^Q,E,A_E$ | Metric, Minkowski position dyad, effective total, model, residual, residual metric coefficient |
| $\alpha,\beta,c,D_*,f,F$ | Two squared-length coefficients, spectral cut, largest absolute coefficient, $1-\alpha R/3$, $f-8\beta m$ |
| $L,K,w,C_s$ | Radius scale, $L^{-2}$, product sign, independent traceless constant |
| $\mu,Z,A_t,B_t,S_t,D_0,D_1$ | Throat inverse squared scale, cosine squared, $\mu$ times $\alpha,\beta,C_s$ respectively, residual ratio intercept and slope |
| $r,B_c,d,\nu,e_d,h_d,W_d,Y_d$ | $\alpha/\beta$ if defined, $c/(1-c/3)$, correction and exponent, coefficients and corrected quantities in (7d) |
| $\Phi,\Psi,\omega,g_s,M,V$ | Original and slope-adjusted flux, $qU/H$, slope weight, $\beta m/f,\beta U/f$ |
| $y_0,z_0,V_0,J_0$ | $\beta u/c,\beta v/c,\beta U/c,371/1000$ when using .37 |

## 1. Revision decisions

* **R17v5M1, P1 — addressed.** Abstract now says coefficient-weighted; (7c) cannot bound bare expansion independently of $\beta$. The pre-rigidity floors for $(f,F)$ from $(1-c/3,1-5c/3)$ are $(10/11,6/11),(5/6,1/6),(21/26,1/26)$ in the three ranges. Only $f$ weights the affine measure in §4. No minimum nonzero coefficient; after rigidity both factors equal one. **.33**: at zero coefficients without sign, $2+\sin(q^2)$ has comparable affine measure, $U=4q$ at $q^2=2\pi j$ but $p_2=-4q^2$ at $q^2=2\pi j+\pi/2$. No unweighted estimate follows.
* **M2, S10e/S10.8 — addressed for the requested collisions.** $\mathcal C,\omega_S,n_{\rm fac},d_{\rm half}$ are separate from $U,\nu,d$. Observer specified before component comparisons. The notation key and numbered references work. **L1 — link defect removed; rendering caveat.** I parsed both inequalities with markdown-it CommonMark and Bun: neither creates a link. Both plain parsers display a literal comma in place of TeX `\,`; mathematically this is a thin space before the sum of squares. Prefer `\cdot` if plain-text readability matters. I did not verify a typeset renderer; hold that visual check.
* **M3 — addressed.** The last sentence of the second proof now limits that proof, not knowledge of all larger cutoffs. The independent .30 calculation below matters here.
* **P2, S01d — addressed for this paper.** The abstract fixes (8), excludes extra traceless stress and distinguishes this cut from a Planck test. At a negative total projection with nonnegative residual, $T^Q_{kk}\le G_{kk}<0$; no ordering of tensor norms. Keep this qualification on transfer.
* **M4, P3, A08e-P5, R24e/R24v3E12/R24v4E5 — version and comparison addressed, no sibling sign-off.** I checked [Track B v5](non-frw-anec-counterexamples.md) `814701f2c5a48426be6af79a8c413390e8261d3a4dccafd3c6e27202364ed87b`, abstract, §1.3 row, §6.1 (26)–(28) and lines 705–741, §6.2 and Appendix A. The half proof is there, $15/26$ a distinct R17 v5 comparison. Its $Q,D$ are model and residual, and $U=-\theta_L$ gives $|t_J-(3y_J-z_J)/48|$, not a sum. The pivot and minimum agree with §7 below. Whole-orbit control is not implied by that transfer. Its scalar component tolerance $10^{-2}$ at both derivative orders is not the norm test $\epsilon^j$ on both fields plus a Riemann ceiling. No transfer of .34–38 to general Track B examples.
* **E1 — conditional only**, §4 below; **E2 — signed and boundary tests checked**, §§3–4, state question held; **E3 — addressed** by the narrower reference [3], §6 below. None grants review of a future integrated revision.

## 2. Mathematical scope, metric reduction and domains

**R17a, R7, S10a/S10.2.** The [flat comparison](flat-frw-rigidity.md) `c80606bb9f8176992830262afff824da7b6dbb8d4b9e0412a5fac424d91c0814` (1),(7)–(9) has the same stress convention but a Hubble cubic with one common quadratic coefficient; here the normalized diagonal and mixed corrections differ by $-8\beta X/f$. The specific contribution is the $Q$-dependent derivative of $2m\theta$ with two controlled coefficients, not a new general focusing theorem. The flat $9/11$, strict coupling tests and cosmic-axis classification are not jet results. Retain a supporting reduction in Track B rather than another classification or pipeline paper.

**R17c/c.1, v3E1–2, v4E1–2.** Positive $p$ gives an open argument image, not surjectivity. The five derivative laws suffice for the mean-value comparisons. No division by $8\alpha Qp^3$ at the cone or assumption of continuous $p_4$. Weakening positivity permits $p=Q=0,p_1=1$ with other jets zero. The constant unit profile meets every premise for each nonnegative cut in range. From $\theta\dot m=-m\kappa/2+X\theta^2$ I recover (5) and cancellation of the leftover $-8\beta m\kappa$. At $9/20$ the unweighted determinant bound is $32/289$. At half the corner determinants are $23/9,0,44/9,3$; a nonzero limiting expansion at the exceptional corner would require $m+X\to0$ by (7b), whereas $\beta(m+X)\to-1/24$. The strip can only be crossed once since each visit crosses $Q=0$; on the tails bounded logarithm excludes infinite monotone limit, and the continuous quadratic form, not $T$, admits the primitive comparison.

Outwards on each sign interval $(U/q)'=(X-m)/q^2$. A nonzero limit at infinity gives eventual negativity or quadratic growth of $H$; a finite outer end gives bounded slope, $H\to0$ by affine divergence, then $U\to0$ by $qU^2=H(U-m)$. This proves $|\beta U|\le5c/12$ even towards an inner zero. Above half slope the barrier derivative has sign $-(2\omega-1)(1+\operatorname{sgn}(q)|\beta|v/c)$; no hit implies increasing bounded normalized square and a sequence of slopes approaching half. The resulting denominator $12(\omega-1/2)^2+3/2$ gives the first clip by maximization and the second by discriminants $-29952,-24113952$. Below half use $1/3+1/12$ for the second. Differentiating $-Q\theta^3/H$ gives $(-m-2\theta+3X)\theta^2$. For $d=3$ the $X$ term in $h_d$ thus has **positive** sign. §7 tests the clipped vertices. A uniform positive pivot and determinant there give a common positive eigenvalue floor by bounded trace and convex combination of the **matrices**. The reciprocal argument needs both affine ends here.

**A08e-P1, R4.** A reproducible hand reduction independent of the supplied code: substitute $\partial_a p=2p_1 x_a$, $\partial_a\partial_b p=2p_1\eta_{ab}+4p_2J_{ab}$ into the conformal connection. The derivative terms of Ricci give $(2\partial^2 p+\eta\Box_\eta p)/p-(2dp\otimes dp+\eta|dp|^2_\eta)/p^2$; the connection products add $(2dp\otimes dp-2\eta|dp|^2_\eta)/p^2$. In mixed indices let $P=x\otimes x^\flat_\eta$, so $P^2=qP$. Ricci becomes $uI+8pp_2P$ and the mixed Hessian of any scalar profile $h$ is
$$2p(p-2qp_1)h'I+4p(ph''+2p_1h')P.$$
Thus the $P$ coefficient in $H^{(3)}$ is $8pp_2(2u+8X-2R/3)=-64mpp_2$. In $E$ it is $8Fpp_2-4(p^2 f')'=4N$, including nilpotent $P$. Lowering yields (9). Only nonzero $2\eta(x,n)$ can be normalized to one; the connection then gives $k=p^2n$, $d\ell=dq/p^2$, $T=p^2N$, not $N$ or $\kappa$. Both $q,\ell$ have units length squared, $p_j$ length$^{-2j}$, $k$ inverse length and the contractions inverse fourth power versus inverse square for orthonormal tensors. Reversal preserves sign, not the selected-end label in §5.

**R4, R6, v3C1, A08e-P3.** A flat timelike shortcut would be necessary for a chart shortcut. This does not establish achronality in arbitrary extensions. For a connected same-dimensional $C^2$ proper extension the endpoint map for four successive short null flows has invertible differential at zero durations in independent directions. Broken-null reachability classes are open, so some null segment would first exit at finite affine time at a regular point. This tests inextendibility separately from completeness.

* Only after constancy is $Q$ onto. A missing off-line point yields an incomplete extendible flat chart even so; no proper-map conclusion. A past-sheet bump is missed because $q=1-2t<0$ on the chosen chord occurs at positive time only. Some negative second derivative spoils global sign. On whole sine and bump examples bounded $p^2,p_1/p$ give at most linear growth for position and velocity divided by $p^2$; complete for all geodesics, no regular extension. Sine also loses sign. Inverted cones instead extend flatly at one finite end without continuing their jets. All these zero-cost examples have $f=F=1$.
* De Sitter: the primitive $-4L^2/p$ diverges only at $q=-4L^2$, finite at both ends of the cut $(0,L^2)$. Complete vertex lines have zero slope. The last embedding coordinate exceeds $-L$; the full hyperboloid preserves the sign, has complete ambient linear geodesic evolution and is inextendible. Finite cylinder null segments cover less than $\pi$ on $S^3$, hence minimize. This does not fix the chart or settle A01's hemisphere question.
* Polynomial slab: at the nonvertex cone $R=u=v=0$ but $\mathrm{Ric}=-8J$, $N=30$, $\kappa=-2$. On $|q|\le10^{-3}$ the elementary bounds $|m|,|X|<0.00101$ give amplitudes below $(.073,.025,.025)$ and $N/p>29$. Both cuts are finite. §7 gives exact minima on the closed slab (infima on the open slab); both derivatives are positive on the negative axis and exceed 23 on the small positive side. On $[0,3]$ the degree-five Bernstein floors $-247/5,-421/5$ exceed the values at $-11/10$; translation about three gives positive coefficients. Thus full infima at the excluded simple root $q_-<-11/10$ are $1-16m(q_-),1-24m(q_-)$, negative. There the affine end is infinite but $N/p\to2(q_--1)<0$. The other end has finite affine distance and $R\sim-4q^5$; constant-argument lines are complete. Hence the natural extension is incomplete yet has no regular null exit. Neither sign nor amplitude is rescued.
* Products: $H=|q|/L^2$ gives logarithmic divergence at zero and infinity, not smoothness on the entire argument axis. The line and hyperquadric geodesics separate and are complete, hence no regular extension. Their chart chords are achronal. On variable chords $\kappa=-K^2/2$ integrates to $-\infty$; on constant-argument lines it vanishes. Neither yields an integrable violation.

## 3. Physical regime, simultaneous tests and realization

**R2, S10b/S10.6.** Traces of the bare tensors in (8) are $-6\Box R$ and $R^2/3-\mathrm{Ric}^2$. Multiplication by $8\pi G_{\rm N}$, $\ell_P^2=G_{\rm N}\hbar$, gives coefficients in units $\ell_P^2/(360\pi)$ equal to $(n_s+3n_M-18n_v,n_s+11n_M/2+62n_v)$ in [1], changing $-18$ to $12$ in [2], with $n_M=2n_D$ for Dirac counts. The Lorentzian source addition $+\hbar\zeta\int\sqrt{-g}R^2$ with negative twice inverse-metric variation adds $2\hbar\zeta H^{(1)}$ before conversion, so $\Delta\alpha/\ell_P^2=-96\pi\zeta$, $\Delta\beta=0$. No metric term. These are prescriptions, not a determination of state stress.

For one scalar the isolated scalar ceiling allows $|R|\ell_P^2$ up to $1080\pi/11$ or $2700\pi/13$ at the respective headline cuts. Tuned de Sitter has amplitudes $(1/4,1/16,1/16)$, $(f,F)=(11/12,7/8)$, $L^2/\ell_P^2=2/(15\pi)$ and $R\ell_P^2=90\pi$. On positive products the no-fermion choices $(n_s,n_v)=(58,1),(13,1)$ in the two respective schemes give weights $(40,120),(25,75)$, $L^2/\ell_P^2=8/(9\pi),5/(9\pi)$, $R\ell_P^2=27\pi/4,54\pi/5$. Replication divides Planck curvature but not the dimensionless costs. At fixed counts the tuned squared radius scales to zero with $\hbar$, not a regular finite-radius perturbative branch.

**R3, S10.1, A08e-P2, v4P1/E4 (.20–23), .32.** Use local orthonormal legs for a fixed smooth observer; the mixed product triad has Gram matrix $\omega_i\omega_j+\delta_{ij}-\omega_i\omega_j$ for the sphere normal. No global angular pair required. Rotations preserve the norm; boosts do not. For either product the curved-factor projector after a radial boost has nonzero Euclidean singular values $1,1,\cosh(2\chi)$, hence unsigned curvature square $K^2(4+8\cosh^2(2\chi))$ (§7 tests both signs). Adapted minima also follow from the signed contraction. At $D_*>0$ uniform Cartesian control on full orbits forces $p_2=0$ from $-u+8pp_2x_0^2$; a nonconstant affine profile has at most one divergent endpoint. This needs orbit coverage, not one chord.

Require spectral control **and** $D_*\|\mathrm{Riem}\|\le\epsilon$ **and** both scalar and Riemann variation lengths of orders one and two at least $\sqrt{D_*}/\epsilon$, undivided at zeros. Parallel curvature gives infinite lengths when nonzero. At $\epsilon=.01$ stated de Sitter and products fail on costs $\sqrt{24}/48,3\sqrt{12}/8$; decreasing $K$ at fixed coefficients rescues de Sitter costs, not the chord. The slab fails already at $dR=-144x_a dx^a\ne0$ and $R=0$; Hessian $-144g+384J$. The first undivided bound propagates zeros by Grönwall along paths. Flat cases pass, zero coefficients make the extra test empty. No conclusion for general slow spacetimes.

On products $F=1-2wK(\alpha+\beta)$, so NEC requires $w(\alpha+\beta)\ge L^2/2$. Minimizing $K\max(6|\alpha|,2|\beta|)$ gives $3/4$ at $wL^2(1,3)/8$, $(f,F)=(3/4,0)$. For $w=1,\beta>0,r>-1$ the minimum at fixed ratio is $\max(3|r|,1)/(1+r)$; no solution at $r\le-1$. Minimizing $D_*$ instead gives $L^2/4$ at the equal pair, cost $\sqrt{12}/4$, spectral cost $3/2$, $(f,F)=(1/2,0)$; one scalar on the positive product gives $L^2/\ell_P^2=1/(90\pi)$. Negative tuning cannot be an unshifted nonempty list. Taking $\beta>0,\alpha=-L^2/2-\beta$ preserves the negative-product sum but $f=-2\beta K$, $F=0$, scalar cost $3+6\beta K$.

**R5, S10d/S10.7, .24.** NEC/WEC/DEC/SEC in order, domain-wide unless a point is specified. N means an actual failure, ? insufficient evidence. A negative null test defeats the other three by timelike limits.

| Case | $G$ | specified model | residual |
|---|---|---|---|
| Only all-null residual sign given | ???? | ???? | Y??? |
| Constant or inverted flat, including completion | YYYY | YYYY | YYYY |
| Sine or sheet bump, zero coefficients | NNNN | YYYY | NNNN |
| Stated de Sitter cut, patch or completion | YYYN | YYYN | YYYN |
| Nonvertex cone point or sufficiently thin polynomial slab | NNNN | NNNN | YNNY |
| Full positive polynomial component | NNNN | NNNN | NNNN |
| Tuned negative product, also restored sum | NNNN | NNNN | YNNY |
| Tuned positive product, also restored sum | NNNN | NNNN | YYYN |
| Throat below, NEC with $B_t>0$ or signed optimum shown | NNNN | NNNN | YNNY |
| Throat $A_t=B_t=1/4,S_t=-5$ | NNNN | NNNN | NNNN |

At the cone $G=-8J,T^Q=-144g-128J,E=144g+120J$; a timelike boost suppresses the dyad arbitrarily. Trace-reversed metric coefficient $-A_E-2qN<0$ persists on a thin slab, giving SEC. At $q=2$, $m=0,N/p=-190/9$ despite positive $\kappa$. On products $E=-3wKg/2$, while **both** other tensors have negative crossing contraction for either sign. Bare $H^{(1)}/6=H^{(3)}=K^2\operatorname{diag}(3,-1,-1,-1)$ radial first is YYNY for positive product and NNNN for negative; each originally weighted term is NNNN. After the negative-product counterterm the first still fails all four but the third is YYYY with density $3\beta K^2$, pressure $\beta K^2$. Bare first/third are YYYY/YNNY in de Sitter, YNNY/YYYY at the cone, YNNY/NNNN on the thin slab (third changes null sign), NNNN/NNNN on its full extension. These bare polynomials are not independent matter sectors.

The canonical scalar $\phi'=\sqrt N/p$, $|d\phi|^2=4qN$, potential $-A_E-2qN$ realizes exactly **the residual** locally on the strict slab. Divergence implies its equation away from the vertex then by continuity there; not continuable as this real scalar into $N<0$. Signed vacuum terms could supply the pure metric residuals. Unspecified state stress is ????; none of this constructs a Hadamard state.

**.31 — genuine split sensitivity.** For a radial traceless addition conservation reduces to $q(B_0/p^4)'+3B_0/p^4=0$ for dyad coefficient $B_0/p^2$. Thus $B_0=C_s p^4/q^3$; smooth nonvertex cone passage excludes it but separate sign domains need not. On products the model gains $wC_s/(4L^6)$ on a crossing. With $(\alpha,\beta)=(1,2)$, $C_s=12-2wL^2$ restores the tuned sum. At $L^2=100,10000$ the negative/positive pairs are $(212,-188),(20012,-19988)$, unshifted $F=1\mp6/L^2$ (minus for positive), spectral costs $.06,.0006$ and adapted costs $2\sqrt{12}/L^2$. The latter example passes both $.01$ tests **only if the added coefficient is omitted**. Indeed $|C_s|K\to2$; the addition is not perturbatively small relative to the total. At large radius the addition alone fails NEC for either sign. This changes (9), not a counterexample to it.

## 4. Separate earlier analytical evidence

**v4E3, v5E2, .10b–c, .29–29b, .32a.** For $Z=\cos^2(\log(q/q_{\rm ref})/\sqrt8)$ on the central lobe and $H=2\mu qZ/3$, the barrier is saturated: inverse normalized square $3/2+12(\omega-1/2)^2$, all slopes attained. This sharpens sign-free estimates only. The affine measure $3\,d\log q/(2\mu Z)$ diverges at both finite argument boundaries. Proper radial warp $\sqrt{3/(2\mu)}\cosh(\sqrt{\mu/3}\,x)$ bounds inverse squared slice speed and the radial speed via the conserved slice norm. Complete including slice geodesics, hence inextendible; chords achronal. Not globally hyperbolic: fixed-angle diamonds in the conformal strip can approach its missing timelike edges. A regular zero-radius horizon argument from [1] does not prescribe data here.

Radial/tangential sectional curvatures are $-\mu/3,\mu(Z-1/3)$. Adapted unsigned square $12\mu^2[1/9+(Z-1/3)^2]$ peaks at $20\mu^2/3$ at the center. $R=\mu(6Z-4)$ crosses zero with $|\partial_xR|=8\mu^{3/2}/3$; length scale $\sqrt{3/\mu}$ does not save the relative test. The shifted model adds mixed entries $\mu S_t Z^2(3,-1,-1,-1)/9$, alone YYNY for positive $S_t$, NNNN for negative, YYYY for zero. I obtain
$$D_0=1+2(B_t-A_t)/3,\quad D_1=2A_t/3-2B_t+2S_t/9,\qquad E_{\rm rad}/\mu=1+B_t/3-3D_0Z-3D_1Z^2/2.$$
Conservation gives $E_{\rm rad}-E_{\rm tan}=(2Z/3)\partial_Z E_{\rm rad}$, hence crossing ratio $D_0+D_1Z$ since $\kappa=-\mu^2Z^2/3$. Slice projections vanish. The weighted mean of $Z$ is $3/4$ by the cosine second and fourth moments, giving $I_G=-\pi\mu/\sqrt2$, $I_E/I_G=1-(A_t+5B_t-S_t)/6$. The $1/4,1/4,-5$ case has positive residual average but fails near the ends; model fails at the center. Global NEC iff $A_t\ge B_t+3/2$, $B_t\ge3/4+S_t/6$. For positive $B_t$ in this region the density is negative near the ends but $E_{\rm rad}+E_{\rm tan}=\mu(2+2B_t/3-4D_0Z-D_1Z^2)>0$, giving SEC.

Unshifted cost $\max(4|A_t|,|B_t|)$ has minimum nine at $(9/4,3/4)$, $E=5\mu g/4$, minima $f=-1/2,F=-3/2$. For $n$ scalars matching $B_t$ needs $\mu\ell_P^2=270\pi/n$, raising $A_t$ requires $\zeta=-n/(17280\pi^2)$. Both unshifted schemes have $A_t\le B_t$. With the free shift and $B_t>0$ the infimum six is approached at $A_t=B_t+3/2,S_t=6B_t-9/2$ as $B_t\downarrow0$; **at the included center** $f\le-2B_t/3,F\le-2B_t$. No traceless tuning repairs this.

Allow both signs: $3/2\le A_t-B_t\le(5/4)\max(4|A_t|,|B_t|)$ forces minimum $6/5$ at $(3/10,-6/5)$. **The shift is not unique for NEC**: every $S_t\le-117/10$ works there, equality giving zero residual null contraction and $E=3\mu g/5$. The local factors $(7-3Z)/5,(3+9Z)/5$ have minimum $4/5$ and unattained infimum $3/5$ respectively. Neither the negative field weight nor the state choice is supplied. Hold any realization or uniform-smallness claim.

**v5E1, .25–27.** Under the extra sublinear condition at all infinite argument ends, clip $3\beta u/c+\beta v/c$ to the scalar strip and the interval $[\beta v/c-3,\beta v/c+3]$. Its multiplier in the support functional is $4/3+2r$, the remaining slope $-10/3$. The lower endpoint never decreases; the upper can improve from $\beta v/c=-1$ only if $|r|<1/2$, too slowly. Thus select that face and the sign-favored endpoint except at $r=-2/3$, whose support $10/3$ cannot saturate at $c\le1$. At $r=-9/31,0,6/31,1/2,1,3/2,2$ I get capped sufficient ceilings $1,1,31/35,3/4,9/10,27/28,1$. Under these cuts $\Phi$ is nondecreasing. The §5 tail argument with $\nu=1$ works on either reflected end since $U\to0$, corrections bounded by $4/3+o(1)$, determinant limit inferior at least $2/9$. Equality on a nonzero interval would fix $m,X$ with $v\ne0$; $X=0$ gives nonpositive support there, otherwise $m'=0$ gives $p_1=p/(2q)$ and $v=0$. This is not the strict bounded-profile receipt.

**.28.** Without end rates, $24m=R-2v$ gives $|\beta m|/c\le(2+1/k_0)/24$ for $|r|\ge k_0\ge1$. Replacing the half-hit bound by four times this value gives the three improved barriers and positive box determinants in §7 with $d=8/3,\nu=5/2$. Thus $9/13,3/4,9/11$ suffice at $k_0=1,3/2,3$ respectively. Only the first row reaches an unshifted nonempty field list (pure scalars); neither scheme otherwise attains $|r|\ge1$.

**.30–30a.** §7 recovers the positive minimum at $577/1000$, failure of the old exponent's box test at $429/743$, and positive minimum there with $\nu=73/30$. At the latter $f\ge600/743,F\ge28/743$; bounded weights and the same reciprocal proof apply. I support that **separate** sufficient improvement, not a new physical regime. A negative box determinant is not a nonconstant solution.

## 5. Later one-sided criterion, not v6 or a receipt

**.34.** The total integral on $[a,b]$ equals $2[U(b)-U(a)]-2\int_a^b U^2d\ell$. With $\beta\ne0$ bounded $U$ therefore makes failure to tend to minus infinity imply square integrability on that end. At infinite argument, bounded $H'=2U$ bounds $H/|q|$, so $\dot U=U^2+(H/q)X$ is bounded, disjoint intervals force $U\to0$ and averaging $H'$ gives sublinearity. In fact the same Lipschitz argument for $U$ works at finite ends too: $H\to0$, and even at argument zero bounded slope implies $H=O(|q|)$. Thus the selected integral actually converges under the stated nondivergence condition; if both converge the total is $-2\int U^2d\ell$. No symmetric principal value or assumed absolute integrability. No integration of $p_4$.

**.35–36.** $\Phi=-HW$ gives $D\Phi=HN+[6-2\alpha R-\beta(4u-2v)]U^2$. Through $3/4$ this is nonnegative. Reflection of parameter and argument, odd jets and **both coefficients** reverses flux preserving sign and tests; it is not a fixed-field symmetry. A positive future lower bound is impossible at finite argument since $\dot f=(2f-8\beta m)U-\Phi/H$ would force unbounded negative change. At positive infinity with negative $\beta$, $m\le U$ gives $V\le M$; enclose by $|M|\le1/6,-5/12\le V\le1/6$. At $d=8/3$, $e_d=8(2M+V)/3,h_d=16(M+V)/3$. §7 verifies the four positive determinants at $\nu=3/2$. Uniform positivity gives $Y_d\ge0$ on this tail by future completeness alone. Then $0< a_0\le\Phi\le d\beta qU^3$ forces $H'$ negative by at least a constant times $q^{-1/3}$ in magnitude, impossible. Thus $\beta\Phi\ge0$. For positive $\beta$ after orientation we are on the selected end; $U\to0$ gives $|e_d|,|h_d|\le8/9+o(1)$ and $\nu=1$ works. The cubic now forces $H\to\infty$ and $U>0$, but $\dot{\log f}\ge U/2=\dot{\log H}/4$, impossible. At $\Phi=0,c=3/4$ saturation requires $\alpha R=\beta u=-\beta v=3/4$ on any interval with $U\ne0$; the constant-$m,X$ contradiction above applies. At $\beta=0$ use (7) with no errors; at $c=0,\beta\ne0$ use the outer estimate directly.

**.37 — tested the stronger flux, not monotonicity of the old one.** Set $g_s=1/20$ below zero, $1/20+4\omega^4$ up to $3/5$, then integrate derivative $16(3/5)^3(13-20\omega)$ to $13/20$, then freeze. Both joins match value and slope, $0<g_s<4/5$, $0\le\omega g_s'\le3$. Using $HD\omega=v/12$, $qDU=U+X-m$ and $24(1-\omega)V_0=3y_0-z_0$, the correction $\Psi=\Phi-\beta qg_sU^3$ changes the coefficient of $U^2$ by
$$c\{g_s[(3y_0-2z_0)/4-4V_0]-\omega g_s'z_0/12\}.$$
No division at zero slope. Above $6-8c$ in units of $c$, dropping $2(1-\alpha R/c)$, the lower bound is
$$g_s(5/4-4V_0)+\omega g_s'/12+3(1-y_0)+(1+z_0).$$
The last two coefficients are conservative since the exact ones are $4-3g_s/4$ and $2-g_s/2-\omega g_s'/12$. For nonpositive slope $V_0\le1/6$ gives $7/240$. Through $11/20$ use $V_0\le1/[6(1-\omega)]$: subtract $11/500$, multiply by $1-\omega$, and the degree-five polynomial has strictly positive control values on the three intervals in §7 (symmetric multilinear evaluation with repeated endpoints, not samples). From $11/20$ to $3/5$ set $V_0\le J_0$ by the sign-free clip; the fourth-power coefficient is positive and the left value $1479509/60000000>11/500$. Through one the excess is at least $4-24J_0(2/5)$, larger than $(4J_0-5/4)4/5+11/500$. Above one either $V_0\le0$ or the excess exceeds four. Thus $D\Psi\ge HN+(17/31250)U^2$ through **$94/125$**.

**.38.** Reflection preserves slope and reverses $\Psi$. At a finite end $qU^3=H(U-m)U\to0$ so positive flux would again force the forbidden change in $f$. At positive infinity for negative $\beta$, use the earlier rectangle enlarged by $B_c\le282/281$ (all four determinants positive, §7). For positive $\beta$ require just the selected-end sublinear rate if infinite, implied by .34's integral premise; then both correction magnitudes have limsup at most $(8/9)(282/281)<1$. Hence $HW_d=-\Psi+(d-g_s)\beta qU^3\ge0$ eventually. Since $0<d-g_s\le d$, the two contradictions of .35–36 survive. Strict coercivity now forces $U=0$. This gives a useful finite-total-integral exclusion **only in this jet class**. Select the end by increasing $Q$ for positive $\beta$, decreasing for negative, not by an unrelated physical time orientation. The products fail that premise, so crossing their spectral cost is consistent.

## 6. Primary texts and exported evidence

**R17b, A08e-P3/P4, v3C2/L1, S11b/S11b.2/S10.9.** I opened the following primary texts at the indicated locations. These support limited comparisons only.

1. [Grisa–Pujolàs v3](https://arxiv.org/pdf/0712.2786v3), (2.2)–(2.4), (3.2)–(3.10), discussion after (3.3),(3.9): spatial warp, inverse fourth power and regular horizon, negative Euler sign, Majorana weights, no extra finite term. Their zero-box specialization does not realize the tuned throat.
2. [Gao–Anderson–Link v1](https://arxiv.org/pdf/2308.11040v1), (2.13a,b),(4.1)–(4.3b): minus variation, same first and opposite third tensor, plus third coefficient, spin-half weights 6 and 11. Homogeneous radiation plus conformal vacuum is not a state theorem on these domains.
3. [Hawking–Hertog–Reall v4](https://arxiv.org/pdf/hep-th/0010232v4), (2.5)–(2.10),(2.12)–(2.18),(2.27)–(2.28): Dirac counts, zeta/point-split $-18$ versus dimensional $+12$, Euclidean term, radiation constant, regular pole restriction and closed cosh continuation. The printed (2.14) shows $3b/b'$ rather than $3b'/b$ from (2.13),(2.15); v6 correctly avoids reliance on that factor and a Euclidean-to-Lorentzian source sign.
4. [Afanasev–Katanaev](https://inspirehep.net/files/eefa6cb27ed4c1e3c4ff6dd8eb9d0d98), §2 (1)–(3): opposite signature, $-q$, minimal scalar constrained via the logarithmic conformal factor. Same ansatz, different problem.
5. [Folkestad–Hernández-Cuenca v1](https://arxiv.org/pdf/2106.09037v1), §4 Lemmas 1–2, (4.1)–(4.2): complete **background** geodesic in zero null curvature, reciprocal falloff or constancy under convergence. Bounded inverse transfers completeness forward, bounded factor backward. Here only the rescaled chord must be complete.
6. [Jacobson–Kang–Myers v1](https://arxiv.org/pdf/gr-qc/9503020v1), §5 (24)–(27): entropy-weighted horizon expansion becomes $2\theta+\dot f/f$ at $\beta=0$; no horizon conclusion here.
7. [Woolgar–Wylie v2](https://arxiv.org/pdf/1707.09058v2), (1.1), Definitions 1.2–1.3, Theorem 1.6(i) and next paragraph, (4.7), proof after Lemma 5.2: potential $-\log f$ in synthetic five gives $(T+8\beta m\kappa)/f$, not the corrected expansion. Printed extra completeness proviso omits finite five; proof uses completeness after conformal change. $f\,d\ell$ diverges here on this chord only; no global NCD, null completeness or splitting inference.
8. [Nakayama v1](https://arxiv.org/pdf/1211.4628v1), (2), discussion at (11)–(13),(16)–(18): spatial warp, non-anomalous NEC, derivative anomaly removed. No claim of error in (15).
9. [Parker–Simon v1](https://arxiv.org/pdf/gr-qc/9211002v1), §3.1 (3.5)–(3.11), especially after (3.8): first-order radiation and cosmological term substitutions divide by nonzero velocity. Not a proof across a turning point.
10. [Santos et al. v2](https://arxiv.org/pdf/0708.0411v2), (3),(5)–(9) and following positivity premise: opposite fluid signature, positive action derivative, Jordan-frame Hessian and fluid terms distinct. No equivalence between positivity of a sum and separate signs assumed.
11. [Simon 1990](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=11), p. 3730 end §V and §VI, scan `5618b4f41f527`: quantum origin alone does not require constraints; small perturbative corrections motivate Taylor selection; vacuum qualification with matter.
12. [Simon 1992](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1992.pdf#page=2), pp. 1954, 1957–58 (6)–(9),(30)–(38), scan `c57d14a515a03`. In the page image (9) the third bracket squares the classical combination giving $\Lambda^2/9$; (35)–(38) give $\Lambda(1-\gamma_S\Lambda/3)$ and cosh, not literal cos in (31). LHS local terms and perturbatively selected vacuum branch, no identification of $\gamma_S$ with $\beta$ or equivalence to action (39). Authoritative editions and errata remain unchecked for stronger claims.
13. **S11a held.** [Fischetti–Hartle–Hu](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.20.1757), [Anderson I](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.28.271), [II](https://journals.aps.org/prd/pdf/10.1103/PhysRevD.29.615) and corresponding APS full-text endpoints returned 401. [Starobinsky](https://www.sciencedirect.com/science/article/pii/037026938090670X) returned 400, alternate Elsevier PDF request 406. Equations unchecked; no priority inference.

**R1/S10.4/S12b — partial.** I retrieved the 27 raw files at the [public pin](https://github.com/benbromhead/alcubierre_metric/tree/ac594619384a5e967345031d24b2ecf6b5ba4809/research/proofs); all matched local exports, including Statements, both digest maps, configurations, receipts and build inputs. Each listed run reports accepted/exit 0 with the indicated source pair, final ID in each row paranoid, others plain. Ordered by reported start (plane Dec 11, jet then flux Dec 12 UTC); submission numbers are attributions, not IDs.

| Project / reported submission → receipts | Challenge / Main SHA-256 |
|---|---|
| [Plane](../proofs/anec-small-plane/receipts.json) 132 → 88,95 | `e67b96a553233e53259350c73df44f7ee1255e846c804f72cfe5e580a34036f5` / `e240ea86e5a24946c777f6ffa202253ad929d7f9257ea2d78abe8dde9076cd8e` |
| [Jet](../proofs/anec-small-lorentz/receipts.json) 183 → 144,145 | `6b2fbaeee9ddb41f17d79ad7d2e89b1e4157a2e1c9b81db7c95dd646a85105b5` / `f98dd53b9440914b9eb30f033d75b0c06686f1347bc33cd01a4430b6198100f6` |
| [Flux](../proofs/anec-small-lorentz-rigid/receipts.json) 254 → 223,224,225,227,230,232,245 | `3eb570e9629c2a0ee599eb0d6650db3bf2f8c5b03d4b3e5141f707fec48ff497` / `8c845165776474e429979ce7b96fc2fd4289c39870964fb6e066ce3832d7c7d4` |

Lean `leanprover/lean4:v4.35.0`; one Challenge → Main target each, Nanoda true, allowed `Classical.choice`, `Quot.sound`, `propext`. I compared all nine full [manifest](../proofs/anec-small-lorentz/lake-manifest.json) package pins across projects. Mathlib input `v4.35.0`, resolved/Lake/export `56a005855ea17e0b0958f73ec801ae140b0a1679`; other resolved prefixes plausible `dfa4f38190`, LeanSearchClient `d6b4c7be5b`, importGraph `a41f0e9a4d`, proofwidgets `df72b022e5`, aesop `4a174c490d`, Qq `dce0ad79c4`, batteries `66e469188f`, Cli `c24fe6078c`.

[Jet Challenge](../proofs/anec-small-lorentz/Challenge.lean) 9–18 and 36–56 match [Main](../proofs/anec-small-lorentz/src/Main.lean) 9–18 and 215–235: (1), universal real parameters and six whole-line functions, positivity, five pointwise derivative laws, ceiling and three absolute bounds, pointwise sign, simultaneous conclusion. Only identity derivative, scalar test and polynomial sign in conjunct two. Specification `sorry` is not a proof. Main 238–340 uses $p^2\mathrm{dfL}$, $4m$, weight one and onto primitive of **one**, not $p^2$. Plane Main 11–181 equals jet 22–192. [Flux Challenge](../proofs/anec-small-lorentz-rigid/Challenge.lean) 12–23 equals Main 80–91: full argument line, bounded positive profile and bounded correction, multiplier and profile times derivative, three derivative laws, exact flux, strictly positive coercivity and both divergent tails. §4's bound $6-c\min(8,6+8|r|)>0$ follows from the three tests and $R=3u+v$; it is a hand application, not either root.

I matched public [v1](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/6d93a11/research/papers/lorentz-jet-rigidity.md) `02ceaf87` and first report together, [v2](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/ac594619384a5e967345031d24b2ecf6b5ba4809/research/papers/lorentz-jet-rigidity.md) `bcb61a88`, [v4](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/59691974d2637d05f1df7f778c56107c9203f075/research/papers/lorentz-jet-rigidity.md) `65729156`. Recorded sequence: reports 1–3 on v1, no pair retroactively on v2, 4–5 on v3 `7184aa9e`, 6–7 on v4, 8–9 on v5, then v6. [Small6 §0](../anec/round2/small6.md) `b34b73fd` assumes the whole inverse image, [H9](../anec/round2/audit-G.md#L98) `9f51da97` (101 lines `88931b2a`) separates hand and formal evidence, [Small16 §9.3](../anec/round2/small16.md#L224) `8341f24f` gives the flux combination. These three matched public bytes. Historical environment, exact checker contents, pre-backfill and within-revision order and raw runs remain **internal-only, not replayable as run**. No clean replay performed; require independent pinned replay.

## 7. Independent runnable check · S12a

Command `python3 -` with the block on stdin, standard library. I ran this calculation in an isolated eval namespace. Inputs: analytical clip and correction above; throat $\mu=1$, radial Hessian from twice differentiating $6Z-4$, radial pressure from (8), tangential entry independently from trace; $Z=0$ is a limit. The finite vertex and polynomial-control checks are exhaustive for those enclosures, not for all possible profiles. Three throat values and two boosts test formulas, not global bounds. No manuscript or report code executed. Not a Lean certificate.

```python
from fractions import Fraction as R
from itertools import product,combinations
from math import prod,comb
# Half of the symmetric clipped box: floor and reflection.
a=R(371,1000); b=R(223,500); s=(-1,1)
edges=set()
for y,z in product(s,repeat=2):
    y,z=R(y),R(z)
    edges.add((y,z,max(-a,(3*y-z)/48-b)))
    for i,j in ((y,3*y-48*(b-a)),((z+48*(b-a))/3,z)):
        if max(abs(i),abs(j))<=1: edges.add((i,j,-a))
def det(E,H,n):return (4*n*(2-H)-(2*n-n*E-2)**2)/4
for c,n in [(R(15,26),R(12,5)),(R(577,1000),R(12,5)),(R(429,743),R(12,5)),(R(429,743),R(73,30))]:
    scores=[]
    for (y,z,t),u in product(edges,s):
        r=u*3*c/(3-c)
        scores.append(det(r*(5*(3*y-z)/24-3*t),r*((6*y-z)/12-6*t),n))
    print(len(scores),min(scores))
# Throat, mu=1. Spatial radial pressure directly from (8), tangent by trace.
for A,B,S in [(R(9,4),R(3,4),0),(R(3,10),-R(6,5),-R(117,10)),(R(1,4),R(1,4),-5)]:
    def pair(z):
        C=z-1/R(3); D=-1/R(3); u=2*C+D; v=3*D; t=3*u+v
        box=8*z-12*z*z-12*z*(1-z)
        tr=-t-A*box+B*(t*t/3-3*u*u-v*v)
        first=24*z*(1-z)+t*t/2-2*t*v
        third=v*v-2*t*v/3-(3*u*u+v*v)/2+t*t/4
        radial=v-t/2+A*first/6+B*third-S*z*z/3
        return radial,(tr-radial)/3
    print(*(str(x) for z in map(R,[0,R(2,3),1]) for x in pair(z)),1-(A+5*B-S)/6)
# Rectangle in (M,V), d=8/3; fourth-order correction cancels X.
for r in [R(1),R(282,281)]:
    for m,v in product([-r/6,r/6],[-5*r/12,r/6]):
        print(det(8*(2*m+v)/3,16*(m+v)/3,R(3,2)),end=' ')
    print()
# Blossom for (1-w)*(5g/4+w*g'/12-11/500)-2g/3.
def blossom(x):
    mean=sum(x)/5; fourth=sum(prod(v) for v in combinations(x,4))/comb(5,4)
    return (R(1,16)-R(11,500))*(1-mean)+R(19,3)*(fourth-prod(x))-R(2,3)*(R(1,20)+4*fourth)
for l,h in [(R(0),R(1,5)),(R(1,5),R(2,5)),(R(2,5),R(551,1000))]:
    print(min(blossom([l]*j+[h]*(5-j)) for j in range(6)))
w=R(11,20); c=R(94,125)
print((R(5,4)-4*a)*(R(1,20)+4*w**4)+4*w**4/3,6-(8-R(11,500))*c)
for k,j,r in [(R(1),R(287,1000),R(9,10)),(R(3,2),R(13,50),R(1)),(R(3),R(23,100),R(9,8))]:
    m=(2+1/k)/24
    print(1+24*j-12*j*j/m,min(det(r*8*(2*i*m+h*j)/3,r*16*(i*m+h*j)/3,R(5,2)) for i,h in product(s,repeat=2)))
for u in (16,24):
    def val(x):
        p=1-x*x/2+x**3/6; d=x*x/2-x
        return 1-u*d*(p-x*d)-8*x*p*(x-1)
    print(val(-R(1,1000)),val(-R(11,10)))
for w in s:
    L=[R(3,4),R(5,4),0,0] if w==1 else [R(5,4),R(3,4),0,0]
    def P(i,j):return (-1 if i==0 else 1)*(i==j)-w*L[i]*L[j]
    print(w,sum((P(i,k)*P(j,l)-P(i,l)*P(j,k))**2 for i,j,k,l in product(range(4),repeat=4)))
```

Observed output: four clipped tests; three throat rows (radial, tangential at each point, then average ratio); two rectangles; three polynomial minima and the adjoining branch and flux floors; three ratio discriminants and minimum determinants; slab and comparison values; boosted squares.

```text
12 29279/12250000
12 55063784519/36693306250000
12 -749997529/250000000000
12 259202907551/144000000000000
5/4 5/4 5/4 5/4 5/4 5/4 0
3/5 3/5 3/5 3/5 3/5 3/5 0
13/12 13/12 5/108 31/324 1/4 -23/36 -1/12
11/3 83/36 41/9 1/12
1156587/315844 727571/315844 1440843/315844 22195/315844
93/50000
109/37500
3497664183731/3000000000000000
1479509/60000000 17/31250
-607/31250 43679/1000000
-38/625 2939/72900
-41/4375 1199/14400
731987996996999/750000000000000 -4356581/75000
362992496996749/375000000000000 -2150789/25000
-1 321/8
1 321/8
```

**Disposition.** R9/S10c/S10.3,7,10: title, abstract and application support a mathematical companion, no warp-drive, quantum-state or independent pipeline claim. Keep P05 separate. R10–16, R18–19 and S01–05/S08 sibling-specific requests are not resolved by this review. S12a supplied here for physics only; require independent correctness evidence on these exact bytes. R1/S12b and S11a remain held as above. **R8/S10.5/S12c: require a human QFT-on-curved-spacetime specialist before submission**, including review of actual final conventions, state and boundary conditions, perturbative branch and regime. No automated approval.
