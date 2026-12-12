# Positive pulse realization — independent correctness report

**Verdict: revise; hold for submission.** I found no counterexample to the three coordinate claims of the [draft](positive-pulse-realization.md) at SHA-256 `3edc85796c347a6e3c17412667193720b86e650f07895fade71eb963547475dc`. The radial description needs a time qualifier. More importantly, a wall component that vanishes in the off geometry puts a much tighter necessary ceiling on the signal than the advertised parameter ranges suggest. This is an agent's mathematical review, not peer review, a kernel rerun or a physical validation. Human specialist review in quantum field theory on curved spacetime is required **before submission**, not merely before a semiclassical claim.

## Requests and dispositions for this revision

1. **R21M1 — substantive, open (abstract, §§1, 3).** Say *radial launch velocity*, not a radial propagating probe. At $t=120-\mu$, $B$ and $(-220,0,0)$ both have $d_A=120$. The on field is nonzero at the first and zero at the second: there $r>41$, so it agrees with the off solution, which is radial about $A$ on the slab and silent at this radius then. Qualify off silence and the first-nonzero infima by **from launch** ($0\le t$). At $t=-120$ the literal trimmed flat formula at $B$ is the negative of the nonzero $t=120$ value; the trim is one there. Even a different smooth extension can be altered away from the slab. The actual root is not contradicted.
2. **R21M2 — substantive, open (abstract, §§4–5).** Add a necessary scale bound such as the wall test below. Distinguish all joint witnesses from the more restrictive $a^2/32$ recipe, a ceiling from a feasible value, and the shift parameter from peak speed ($b=2\mu$ at the core midpoint). Include packet resolution and derivative cost at the same scale. Keep the numerical slab, $a$, radius ratio, fixed loading and non-detector limits already in the abstract.
3. **R21M3 — minor, open (§§1–3, 6).** Specify $R\ge0$ in the general mixed bound. The algebraic launch condition uses $R^2$: without this sign the point path at $m=0,R=-1,T=120$ defeats the bound $121$. Separate root outputs from proof choices and corollaries in the theorem summary: only the lower half of (10) is a root inequality, the general mixed bound is intermediate in 177, and (8) is not an all-time identity for the final trimmed $U$. State the smooth global time extension used **before** applying (2) to the periodic solution known on a strip.
4. **R21M4 — minor, open (§§1, 5).** Reserve $\eta$ for the flat metric or for tolerance, not both; distinguish $w$ as intermediate time from a wave argument and $J$ as scalar increment from a path function. The notation table and numbered references otherwise fit the common template. Specify that $L$ is the pulse's coordinate duration in physical units, also the proper duration for a $j$-normal observer or at a mark, not for every fixed interior coordinate: the latter gets $L\sqrt{1-b^2}\,dt$. State the fate of the energy tests on the continuation separately from failure of the loaded equations.
5. **R21M5 — minor, open (§5, prior work).** Keep the normalization conditional on [2] (16), not on its covariant-metric variational definition (3). Spell out that the two opposite coefficient signs accompany opposite action signs, not opposite physical energies. In the Low comparison distinguish full matter data from the projected constraint sources printed there.
6. **R21M6 — evidence hold, open (§6).** The [register](../../DISCOVERIES.md) inspected at SHA-256 `c27f7aede1df8cf01447f7b88dd9391ac1ff92b6594dbb650d4fa3a5d2f1153e` did not contain the cited R21 scope check. Link a versioned artifact or remove that attribution; do not count this report retrospectively. Keep the ordered draft/report/revision record, independent clean replay with actual checkouts and warning reconciliation, second physical-relevance check on the same digest and human review as separate gates. No public replay verified.

## Reduction and quantifier audit

**Propagation.** Inverting the $t,x$ block gives determinant $-1$ and inverse rows $(-1,-b),(-b,1-b^2)$. Thus $D_m d=-N_m V-b_xV+\operatorname{div}Z$. Commuting $N_m$ past each spatial derivative gives $-b_i Z_1$; in the current the two free derivative terms cancel. In (5), $|\mathcal E-V^2-Z_1^2|\le\mathcal E$ and each cross product and $dV$ cost at most $\mathcal E$. For the gap, longitudinal overshoots $l,r'$ on the left and right give transport derivative $-2(T-w)-2l(mI'-b)-2r'b$. The distance-gradient norm is bounded by $2(T-w)$ for the **squared** distance inside. Multiplication by twice the positive gap preserves the flux sign. Even when the segment collapses, the positive-part squares are $C^1$. The base has zero spatial gradient of the difference by equal displacement on the entire slice; the tip needs only continuity. The box strictly contains the weighted spatial support. This gives the claimed strict intermediate time, not an actual causal route; no caller needs a symmetric speed bound for negative $m$.

**Evolution.** The five rows have free couplings $\dot V=\operatorname{div}Z$, $\dot Z=\nabla V$ up to transport and lower orders. In the projected gradient row it is essential that $\partial_i Z_1=\partial_1 Z_i$. The remaining undifferentiated $W,V$ pairing is bounded, not skew. For integer grades the recurrence $\|Y\|_{j+1}^2=\|Y\|_j^2+\sum_i\|\partial_iY\|_j^2$ and convolution by differentiated smooth coefficients give precisely the indicated commutator estimate with the **real** pairing. The forcing from projecting the operator costs $j+2$ after the tail estimate, the initial tail only $j+1$. Uniform bounds in arbitrarily high grades give summable coefficient majorants in three dimensions; the equations, not convergence of values alone, give the time derivatives. The collar argument works irrespective of drift because its comparison is flat: $r-|t|>R_0$, $r+|t|<2H_0-R_0$. A smooth multiplier one on $(-2,122)$ supported inside $(-3,123)$ makes the comparison pair global (Main 3124–3142, 3195–3200); the later slab cutoff is a different step. Dilation by a nonzero query time multiplies the flat residual by its square. No projection preserves exact support.

**Preparation and transfer.** The $y$-primitive difference in (7) is $2(1-at)$ on the buffer. The sphere identity follows from the radial plus angular decomposition of the Euclidean Laplacian; the radial average in (8) integrates a smooth odd function and its even primitive handles $t<d_A$. The sample factor in the specification is $t/(2rt)$, canceled only for $t,r>0$. A translated solution solves the *uniform* shift equation, not the cutoff equation globally. For a transfer failure, $x\le101+1/2-100+1=5/2$, $x\ge20-1-20=-1$ and $r^2\le25/4+400-(33/2)^2=134$. This excludes the discrepant region even for boundary points. At contact the bump contributes zero; at the point front $\int_0^{\rho/2}l\,dl=\rho^2/8$ and $2t_+\le240$ give 1920. The distributed front is not the point minimum. The independent flat comparison bounds the gradient-disagreement region by $18+(121-100)=39<41$, so the selector plateau covers it, not just the metric wall. The buffers ensure equality of germs. A gate switching only on metric support would not justify the gradient cancellation.

**Positivity.** On the affine band $\mathcal R_0=a^2F\operatorname{diag}(3,1,1,1)$. The compact continuity argument compares curvatures first, independently of the eventual wave scales. The trim equals one on the full plateau and on the slab where the fields might be nonzero ($121^2+400^2<500^2-1$). After trimming, the simultaneous gradient bounds are finite even though $\Omega$ is unbounded to the past. The three scaled entry costs sum to $3a^2/32<a^2/8$; even the weaker bound loses at most $a^2/2$ in the quadratic form in four dimensions. Symmetry matters and follows from the connection trace. The construction's minimum full kinetic eigenvalue on the slab is indeed $h$, attained, while on the whole target the infimum is zero already along the probe direction. These are coefficient norms in the given field coordinates; this is not a varying Newton constant. No numerical lower bound on $h$ or the reading follows by discarding $C$: increasing the auxiliary bound $C$ in (12) can make both arbitrarily small. The loading is fixed for the two signs, not for arbitrary amplitudes.

## Additional necessary bounds, not comparator outputs

At $t=100.25$, $(x,y,z)=(0,35/2,0)$ put $o=3599/4000$, $p_*=1/(1+e^{8/3})$, $v_*=I'=p_*(1-p_*)160/9$ and

$$
d_*=I''=p_*(1-p_*)[(1-2p_*)(160/9)^2-3328/27],\qquad C_w=o^2d_*-2aov_*.
$$

Here $b_x=0$, $b_y=-2\mu v_*$, $b_{xx}=-4\mu v_*/35$, $b_{xy}=0$. The frame formula in §5 gives $\operatorname{Ric}(j)_{xy}=b_{ty}/2$ and the $xx+yy$ sum $b b_{xx}$ (the rotation commutator cancels in this sum). In the conformal spatial Ricci add $2(\log\Omega)'K$ and, since $\operatorname{tr}K=0$ here, $(\Omega''/\Omega+((\log\Omega)')^2)\mathrm{Id}$. Thus

$$
o^2\mathcal R_{\mu,xy}=-\mu C_w,\qquad
\mathcal R_{\mu,xx}+\mathcal R_{\mu,yy}=2a^2/o^2-2\mu^2v_*^2/35.
$$

For conservative rational bounds, $14<e^{8/3}<15$ by summing through degree six and bounding the remaining tail by the degree-seven term times $3/2$. Thus $1/16<p_*<1/15$, $v_*<2$ and $C_w>0.89^2(14/240)[(13/15)(160/9)^2-3328/27]-0.004>6.9$.

- **Any witness of 177:** (4) and positive $H$ force $\mathcal R_\mu(e_1+e_2,e_1+e_2)>0$, hence $\mu<a^2/C_w<1.5\times10^{-7}$. At launch at $A$, $H_{00}>0$ forces $\epsilon/e<\sqrt3 a$. Using (9) gives $|\psi(t_+,B)|<9\times10^{-28}$ in the specified field units.
- **Recipe in §4:** the scaled $xy$ variation alone requires $\mu C_w\le a^2/32$. Thus $\mu<5\times10^{-9}$, $\rho<5\times10^{-13}$ and (10), (12) give $|\psi(t_+,B)|<4\times10^{-32}$. These are necessary ceilings, neither sufficient choices nor optimized extrema. The larger illustrative parameter in 162 uses other profiles and is not a positivity certificate.
- **Joint scale test:** in units $X=L/\ell_P$ the displayed wall contraction and absolute third derivative meet tolerance $\zeta$ iff $X\ge\max(2\mu/\sqrt\zeta,(2\epsilon/(e\rho^2\zeta))^{1/3})$. The *relative* launch test $\ell_P^2|\partial_{\rm space}^2\dot\psi/\dot\psi|=2/(\rho X)^2$ at the center additionally needs $X\ge\sqrt{2/\zeta}/\rho$, so even $\zeta=0.01$ forces $X>2.8\times10^{13}$ for the recipe. At fixed witness all three tests can be met by rescaling; none controls a supremum of higher derivatives, behavior at zeros, or detector noise.

## Geometry, source and extension

The operational contractions follow from the metric, not from any semiclassical split. With four identity fields plus two real scalars, kinetic sign $-M_*^2/2$, $M_*^2=1/(8\pi\ell_P^2)$ in $\hbar=c_{\rm light}=1$ units, the on-shell stress is $M_*^2G[g]$ and its orthonormal scale is $M_*^2/L^2$. No cosmological, potential, anomaly or finite curvature-counterterm contribution is specified. No quantum species count or state follows. For each positive square the flux magnitude is at most the observer density by $2|xy|\le x^2+y^2$; the trace-reversed contraction is a square. Thus NEC/WEC/DEC/SEC all hold on the slab for each kinetic sector and the sum, hence for $G[g]$, and trivially for $G[j_0]$. All four fail somewhere for $G[j_\mu]$ by the negative plus null contraction $-16\mu^2-8\mu/35$ at the midpoint. Separate operational matter: all four unknown. Any $G$ minus a putative model term is a residual absent a matter realization. For a material equation the variation of $F$ contributes $-\tfrac12\partial_\alpha F\,(\nabla\psi)^2$ in the divergence-minus-force convention; the Bianchi argument needs the full force and invertible material map. It is not the frozen conclusion.

The longitudinal bound is strict for a timelike competitor, hence gives achronality even across the pulse. The axis stays in the core when it matters, so the affine increments in §5 are correct. The open slab is extendible and incomplete; bounded coordinate speed gives Cauchy slices, not completeness. In the all-time extension the same line is complete, **but** at $t=123.25$ the unshifted metric factor has $\Omega>0.87$, $|\Omega'|<0.25$, $\Omega''=a(2v_*+t d_*)>1$. For either setting and $k=\partial_t+\partial_x$,

$$
G[g]\,(k,k)=4(\Omega'/\Omega)^2-2\Omega''/\Omega<0.
$$

All four Einstein-tensor tests therefore fail somewhere on this extension; the operational verdicts are unchanged. This is an earlier failure of positive sourcing than the flat-tail mismatch, not a failure on the slab. For these particular extended **metrics** one can go further analytically. Over a compact time interval causal speed bounds bound $|d\log(dt/d\lambda)/dt|$ by the geodesic equation and bounded connection, preventing affine blowup there. On each tail conserved spatial momentum $P$ gives $d\lambda/dt=\Omega^2/\sqrt{|P|^2+\kappa\Omega^2}$ ($\kappa=0,1$ for null, unit timelike; use $\Omega=1$ for $j$). Both integrals diverge. This yields causal completeness. Smooth inextendibility into a connected larger spacetime follows separately: a chain of short timelike geodesic segments of either orientation in convex neighborhoods could otherwise join an image point to the exterior, and the first exit would truncate a timelike geodesic at finite affine parameter. This is not an argument about low-regularity extensions, a complete coupled development or every possible continuation.

## Independent runnable calculation

Bun 1.4.5, no packages. Save the block as `check.js` and run `bun check.js`. I ran the same calculation in isolated JavaScript. It forms the metric jets in order $t,x,y,z$, differentiates the inverse by $-g^{-1}(\partial g)g^{-1}$, and contracts coordinate Christoffels independently of the frame derivation. Unit drift extracts coefficients, **not** an admissible loaded witness. Floating-point checks at specific events are neither a proof of extrema nor Lean.

```js
const ix = [0,1,2,3], sum = f => ix.reduce((z,i)=>z+f(i),0);
const mat = f => ix.map(i=>ix.map(j=>f(i,j)));
// Scalar 2-jets: value, partials, symmetric second partials.
const jet = (v,d=[0,0,0,0],h=mat(()=>0)) => ({v,d,h});
const mul = (a,b) => jet(a.v*b.v,ix.map(i=>a.d[i]*b.v+a.v*b.d[i]),
  mat((i,j)=>a.h[i][j]*b.v+a.v*b.h[i][j]+a.d[i]*b.d[j]+a.d[j]*b.d[i]));
function ric(b,o) {
  const bb=mul(b,b), oo=mul(o,o), w=b.v;
  const g=mat((i,j)=>mul(oo,i+j===0?jet(bb.v-1,bb.d,bb.h):
    i+j===1?mul(jet(-1),b):jet(+(i===j))));
  const u=mat((i,j)=>(i+j===0?-1:i+j===1?-w:i===j?(i===1?1-w*w:1):0)/oo.v);
  const du=ix.map(r=>mat((i,j)=>-sum(k=>sum(l=>u[i][k]*g[k][l].d[r]*u[l][j]))));
  const c=ix.map(l=>mat((i,j)=>(g[j][l].d[i]+g[i][l].d[j]-g[i][j].d[l])/2));
  const G=ix.map(k=>mat((i,j)=>sum(l=>u[k][l]*c[l][i][j])));
  const D=(r,k,i,j)=>sum(l=>du[r][k][l]*c[l][i][j]+u[k][l]*
    (g[j][l].h[r][i]+g[i][l].h[r][j]-g[i][j].h[r][l])/2);
  return mat((i,j)=>sum(k=>D(k,k,i,j)-D(j,k,i,k)+
    sum(l=>G[k][i][j]*G[l][k][l]-G[k][i][l]*G[l][j][k])));
}
const a=.001, o=3599/4000, affine=x=>jet(x,[-a,0,0,0]);
const p=1/(1+Math.exp(8/3)), v=p*(1-p)*160/9;
const d=p*(1-p)*((1-2*p)*(160/9)**2-3328/27);
const d3=p*(1-p)*((1-6*p+6*p*p)*(160/9)**3-
  3*(1-2*p)*(160/9)*3328/27+6*(256+256/81));
// Quarter-pulse wall, radius 35/2 on y axis, unit drift for coefficients.
const h=[[d3/2,0,-2*d,0],[0,-4*v/35,0,0],[-2*d,0,0,0],[0,0,0,-4*v/35]];
const wall=jet(v/2,[d/2,0,-2*v,0],h);
const q=ric(wall,affine(o)), C=-o*o*q[1][2];
const bg=ric(jet(0),affine(o));
const maxErr=Math.max(...mat((i,j)=>Math.abs(bg[i][j]*o*o/a**2-
  (i!==j?0:i===0?3:1))).flat());
const mid=jet(1,[0,0,-4,0],mat((i,j)=>i+j===0?-8:i===j && (i===1||i===3)?-8/35:0));
const r=ric(mid,jet(1)), kk=(r,x)=>r[0][0]+2*x*r[0][1]+x*x*r[1][1];
const nn=kk(r,1), trace=-nn+r[1][1]+r[2][2]+r[3][3];
const t=123.25, ext=jet(1-a*t*(1-p),[a*(t*v-1+p),0,0,0],
  mat((i,j)=>i+j===0?a*(2*v+t*d):0));
const f=x=>x.toPrecision(8);
console.log('background error <1e-12',maxErr<1e-12);
console.log('midpoint Gnn G++ G--',...[nn+trace/2,kk(r,2),kk(r,0)].map(f));
console.log('wall coefficient and recipe ceiling',f(C),f(a*a/(32*C)));
console.log('xy and spatial trace errors <1e-12',
  Math.abs(C-(o*o*d-2*a*o*v))<1e-12,
  Math.abs(q[1][1]+q[2][2]-2*a*a/(o*o)+2*v*v/35)<1e-12);
console.log('extended Ric(k,k)',f(kk(ric(jet(0),ext),1)));
```

Observed output:

```text
background error <1e-12 true
midpoint Gnn G++ G-- -4.0000000 -16.228571 -15.771429
wall coefficient and recipe ceiling 7.4596044 4.1892302e-9
xy and spatial trace errors <1e-12 true true
extended Ric(k,k) -2.4835159
```

## Evidence revisions and limits

- [162 specification](../proofs/intrinsic-causal-mission/Challenge.lean), [proof](../proofs/intrinsic-causal-mission/src/Main.lean), [receipt](../proofs/intrinsic-causal-mission/receipts.json): Mission.one, attempt 195 error → 196 proved → 162. Challenge `c02b3df80d7a41e55ea305e21cd23e7db7016d3e231bcd81bd5d20acd9f780a0`, Main `c2758a1f5813f5a7699038a3bce609daead784bb5ebfe5f960586756ad3bc22c`. Lines 266–310 and 1842–1886 respectively: independent comparison, **conditional** mission; no unsigned existence or positivity. Comments 189 onward do not change that.
- [177 specification](../proofs/positive-pulse-realization/Challenge.lean), [proof](../proofs/positive-pulse-realization/src/Main.lean), [receipt](../proofs/positive-pulse-realization/receipts.json): Mission.positive_realized, attempt 208 proved → 177. Challenge `8e6c30a2d229137e1b44aac159ca3d49a923ee7a1f81a3c417f38978f2407679`, Main `95b9f521d5d4aa88d3844cb137115a874fda5c8eae1c6b3cda4d51d6d79f1a66`. Lines 198–240 and 7170–7212 agree. Lines 140–147 and 199 quantify smooth global pairs for nonnegative drift, 200–204 all real drifts with compact smooth velocity and zero displacement; 205–240 a **single** tuple before either Boolean. Lines 152–177 include a flat radial sample only at positive radius and $0<t\le120$; 181–185 require pullback, selector force and two divergences only on the slab. The selector plateau really does extend beyond the upper cut. The full clock integral, not physical synchronization, is explicit at 217–218.
- I compared the common definition block through Loaded modulo comments and spacing and checked the draft's 45 named proof locators. Key bridges: 582, 678, 793, 866 establish the current comparison; 1021, 1417, 1611–1628, 1666–1678 feed the conditional lemma at 1840. The mode argument at 3786, 3981, 4055–4073, 4930, 5352 and 5969 reaches 6126–6160, which actually builds the inputs. Compact trimming 6520, continuity 6913, coercivity 6951 and entry estimates 7026 feed 7097–7148, then 7213–7235 specialize the earlier lemma. This resolves the supplied-wave, comparison and joint-positivity objections to using **162 alone**, not by changing what 162 proves. No full line-by-line proof re-elaboration.
- Contiguous internal source pages with line counts 314/1960 and 244/7238 respectively reproduced both digest pairs with terminal LF. Both frozen records intact, plain accepted exit 0, nanoda and lean-default, permitted propext, Classical.choice and Quot.sound. All seven local inputs per project matched the local hash maps. Both configurations compare Challenge to Main for the roots above. Lean v4.35.0; [manifest for 162](../proofs/intrinsic-causal-mission/lake-manifest.json) and [manifest for 177](../proofs/positive-pulse-realization/lake-manifest.json) have identical resolved revisions for Mathlib and eight transitives. Mathlib inputRev v4.35.0, Lake request/resolved revision/reported export HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. Both histories report a manifest warning. The [archive procedure](../proofs.md) and local backfill do not authenticate historical checkouts, supply an ordered public draft history or substitute for replay.

## Primary texts and inherited requests

Numbers 1–5 follow the draft. I checked the following locations rather than relying on abstracts.

1. [Mathlib, pinned SmoothTransition](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean#L34-L150): nonpositive branch zero and transition quotient agree with (3).
2. [Nashed–Nojiri v1](https://arxiv.org/html/2402.12860v1#S3), §II (3), §III (14)–(22): with multipliers and potential zero, (20) gives $A=-M_*^2\operatorname{Ric}$ **if** $2\mathcal G=M_*^2 G$. For the usual positive Einstein–Hilbert action variation with respect to the lower-index metric in (3) instead gives the negative sign. The comparison is algebraic in (16), not a reconciliation of conventions or validation of the constraint perturbation claim. For this witness the inverse diagonal entries used in (15) are nonzero by $|b|<1$.
3. [Bär v2](https://arxiv.org/pdf/1310.0738v2#page=19), pp. 19–23, Definition 5.1, Example 5.2, Theorem 5.3, Corollary 5.4 (12), Theorem 5.6: with the $dt$ cone the least principal eigenvalue is $\xi_0+b\xi_1-|\boldsymbol\xi|$. The Cauchy and smoothness hypotheses fit. The support statement uses closed supports; the energy estimate on earlier slices also explains why a nonzero forcing value can be extracted before the tip. No claim to new propagation physics. [Rauch](https://sites.lsa.umich.edu/jbrauch/wp-content/uploads/sites/1356/2024/09/speed3.pdf), pp. 2–4, (1)–(5), Theorems 1–2 and Remark 1, treats homogeneous evolution with bounded coefficient derivatives and a coarser speed estimate.
4. [Alcubierre](https://arxiv.org/pdf/gr-qc/0009013#page=4), pp. 4–5, 8, (2)–(10), (18)–(19): same negative ADM shift, moving center and different profile; his extrinsic curvature sign is opposite to the draft's frame $K$. The normal density sign survives this distinction.
5. [Low v1](https://arxiv.org/pdf/gr-qc/9812067v1#page=5), pp. 2–5, (2.2), Theorem 2.4, Corollaries 2.5 and 4.1: fixed evolution and agreement off the decision region. The displayed constraint data $J_a,\rho$ need not specify the fields: sign reflection itself leaves the quadratic stress unchanged. The setting change is a change in selector data outside the packet, not a localized decision at $A$.

**Disposition by scope.** R1/S12a–c partial (source and reductions here, R21M6 outstanding); R2–3/S10b,d partial (R21M2, M4); R4/R6 domain analogues checked above, no spherical or mirror assumption; R5 slab split passes; R7/S10a,c and R9 favor a separate coordinate construction, not another cosmology classification or a warp inference. S08e/S10e numbering passes, notation M4. S05a's reproducibility concern addressed here for this distinct nonstationary calculation only; S01–04, S05's stationary claims, S08 cosmology and S11 cosmological literature do not transfer. R8 remains open. The register's P12l–s and P12m.1–2 cautions about cutoffs, signed data, finite clocks, exterior comparisons and resolution remain relevant. The contribution is a joint inverse construction with a formal coordinate proof, not a priority claim, a validated apparatus or a demonstrated public verification pipeline. No earlier report or sibling request is closed by this review.
