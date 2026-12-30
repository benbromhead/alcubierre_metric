# R24 · v7 · Independent correctness review 11

<!-- review: correctness 4269cb3878d7c47ffed0151120ffa0e119ede0b4cd9d6390bc57ecab4624d3ab -->

## Abstract — revise; HOLD

Fresh mathematical agent review, not human peer review. Verified the SHA-256 above on [1], **not** the older `27b568b4…` original checkout. The six local-law examples concern negative **total** affine averages, not necessarily negative matter averages. My independent tilted sums are −3.765726 and +3.745930 in units of 10⁻¹⁵; the total remains negative. The bag branch lower ratio exceeds 1.18450. **L926 needs a crest qualification**; this does not overturn the extension countertest. No blanket tensor, source, state or proof clearance.

| Symbol | Meaning |
|---|---|
| G | Einstein total |
| D | conserved residual G minus the model Q |
| Q | net curvature correction |
| Qq | assigned field correction |
| Qg | finite gravitational correction on the right |
| T | D + Qq |
| A | −α, only for α negative |
| r | β/A |
| q | assigned box coefficient divided by A |
| M, B, C | respectively branch mass, negative scalar moment, Euler moment of §5.2 |

## Required correction and independent checks

**R24v7E1, A02e.9a–b.** Replace “fixed active” in the NEC argument by “fixed $0<s<1$” [2], or explicitly separate the crest. On axis write $p=w_u,d=w_{uu},l=w_{xx},E=w_{su}$ and $B_0=l-2E-2w_sp$. Contracting the Ricci square gives $-2R_{su}R_{uu}$ before the conformal factor. Combining with the scalar term and differentiating $e^{-2w}B_0$ gives the polynomial part of $e^{2w}D_{uu}/2$ at resonance $b=3a$ as
$$a[4dE-10d_s p+6(pl_u-dl)].$$
At zero, $d_s=0$, $p=du-Kt/2$, $l=aKtu/2-C_xt^2$, $E=-8ad$, $d=-Ct^2$ in the notation of [3]. The linear terms cancel exactly; the constant is $-3K^2t^2/2-(32C^2+6aCC_x)t^4$, negative for sufficiently small fixed-profile amplitude. Away from resonance the leading terms follow from $B_0\sim-2dEu^2$, $\partial_s B_0\sim-2dJu^3$, $J=-2d$: the ss to uu quartic ratio is $(E^2-J)/d^2<0$ for $Ct^2<1/32$. Thus one test fails on both crest tails; not necessarily uu. The Gaussian makes affine cost finite while the scalar diverges. This checks the modified natural continuation, not all extensions or the archived charts. The yy correction has three products; I did not certify the entire divided remainder box.

**M1/P1, E1/E3/E4** [4]. L369–377 resolves the openness error: positivity of the quadratic on the whole axis kills the y slope then the linear coefficient. At zero the radius and slope are fixed by the event. A vertical ray loses an end even at zero. For the stronger GH claim the flat diamond interpolation is open by compact path image and closed by intrinsic compact diamond; the wedge inequality then forces equal y slopes by unbounded y and orders longitudinal slopes by the divergent forbidden wall. Reverse at an intersection. Vertical and changing lines together reach one forbidden side. This uses the specific wall and global residual NEC. Translating the two numerical rays aligns different events only in the ambient geometry. Flat null images are achronal; openness of the image gives neither angular stability nor all-null completeness.

L340: the parenthesis has linear coefficient $6\gamma-1$, respectively 0.75 and 3.19444…; the negative quadratic corrections and L310–318 bounds preserve the asserted comparisons to the exponential. The limit is not a floor. L879–890: the first divided bound propagates a zero by integrating in both directions, excluding the nontrivial matched pulses. The transported estimate instead costs $e^{5/8}$ from half the s width and $e^{11/16}/4$ from integrating the two exponential v tails. It requires bounded initial boosts and fixed order. **Clarify L890**: “of this kind” immediately follows absolute bounds, for which the chart question already has a negative answer; specify the **relative** test explicitly. P2 corrected: contraction is no norm, G3 includes zero, branch measure distinguished.

**M2, L695–724.** Differentiating the primitive gives $-u'/(2zv)-2v/z^3$; adding the displayed remainder gives $(u-zu'/2)/(z^3v)$. Both visits count positively, with smaller incoming endpoint, zero turn derivative and integrable square-root singularity. Substitution $w=x^2$ gives core integral $2/3-5/27=13/27$. The step penalty uses $4+3\cdot4=16$. Beyond the core the negative product is bounded by $(zd_S)^2S_{\rm bag}^2/2$ since $(x-4)(1+x/2)\le x^2/2$ for $x\ge4$. The tail leaves positive slack below. Hence $C>B>M$ per visit, $(169/200)B>M$, and the opposite field and sum signs follow without quadrature. This is not a proof of the entire switched pointwise estimate.

**Reproduction.** Isolated original JavaScript, command `node` with the following on stdin (executed in JS eval). Binary64 midpoint rule, 8192 panels, unit incident normalization, A=1, axial offset −1.84; integrate after parts, not by second differences. Samples, not sign enclosures.

```js
const M=4/1849+2/9+7/6/1.5**3+1/6,B=400*13/(29*27*1.5**5)-128*M/50000;
console.log(M,B,B/M,5200/63423-2.75**2/(2*1.95**3*.6*24));
for(const a of [0,.12]){
 let G=0,S=0,r=31/6-.0001,g=.125+r/6;
 for(let i=0;i<8192;i++){
  let s=(i+.5)/4096-1,t=1-s*s,x=.0008*Math.exp(-1.84+a*s-1/t),u=Math.exp(-2*x*(1+g*x)),j=x*(1+2*g*x),k=u*(1+6*g*x/(1+2*g*x)-x*(1+4*g*x)-3*j*j),w=-u*(j*(a-2*s/t**2))**2/1024/(1+a*a);
  G+=w;S+=w*(1+2*(1-9*r/31)*k)
 }console.log(G,S)
}
```

Observed:
```
0.736731232765125 0.8726652612132659 1.1845096588859803 0.04657566623693465
-2.644839207601142e-8 -3.765726122261305e-15
-2.6296379398037502e-8 3.745929806478693e-15
```

## Transfers and scope

**E2/E8, L838–858.** Reflection changes argument and physical pressure roles, not the affine end requirement. Bounded argument divided by squared profile gives mean 1/2 via its derivative; the tangent at 1/2 is $16w-4\le12$, so clipping preserves the lower estimate. At cost one monotonicity and that mean force approach from above and constant saturated product; the affine primitive is logarithmic, requiring the entire positive half-axis. On the whole axis the origin instead costs 3/2 at first contact. For negative sign WEC needs $6m(m-2)\ge0$ on the positive tail; DEC adds the pressure inequality, $6m^2/(m-1)\le32$ implies $m\le4$, so the nondecreasing w cannot exceed its mean. Then m cannot increase and strict deficit would force persistent growth of w. Positive SEC uses the same pressure test, not the same density. These are analytical, not the 3/11 jet theorem; full smoothing estimates and all no-return cases not independently certified.

[3] first 7476 bytes SHA-256 `34694dfaff980b10483ee1219104d5642ad4a6a1e7eaa2153fd61993c83c3239`; next 3418 `53e1b7c94b2eeee4c1495b5ccd69d9f532e6e5d5e549f4e4206a3575f217d698`. **A08e.60–62**: radial minus tangential, sum and negative tangential are the right tests for the spacelike exterior; DEC needs nonpositive sum. Substituting the contact midpoints into $T_{cycle}=-nA_{poly}/B_{poly}$ and $J=(n^2-1)/(T_{cycle}+4n+4)^3$ gives 0.000174128488 and 0.000692544603; upper-turn W gives 0.001210485726. Consistent samples, not exact root isolation or independent polynomial certification. **.56a–c**: the cone contributes one extra distance power in the wave operator, giving $4/(1/8)=32$ versus $4(5/4)(9/4)^2/12^2=45/256$ on the other side. Both forces vanish but their distance quotients diverge. Integrating the past slope gives distance $2/\sqrt{tp_-}$, hence quartic coefficient $p_-^3/16$. Conditional residual reconstruction only; not uniqueness or every smoothing.

**E5–7, M3/P3.** R20 review headers 5/6 through 15/16 correspond in pairs to v3–8, not current certification. L590 normal energy and bounded fibre parameter continue all geodesics; bounded global slice time controls angle and normal conformal distance. Timelike completeness plus GH thus meets [5] Theorem 1, unlike the finite planar past or null-incomplete shifted wave. R22 is not that extension. R19 (5) requires global NEC for monotonicity; the direct splitting comparison needs full slices, both ends, positive f and zero β, not merely the restricted sign test. [6] (19)–(21) and following cases reverse the inequality with divisor sign; their derivative is f not Euler-adjusted F. [7] (8),(11) give $T+Z=2xv$; [8] (33)–(35) permit linear coefficient −4 with $2\lambda^2=1$. Geometry, not source equivalence.

In Einstein units coefficients have length squared. Taking the stated weights (scalar, Dirac, vector: box 1,6,−18 or +12; Euler 1,11,62) over $360\pi$ times Planck length squared, the box shift is $-96\pi\kappa$ in Planck units. Changing vector convention at fixed net law requires $2\kappa=n_1/(576\pi^2)$; q changes −1 to 2/3. Neck spectral costs 16r and 16.02r give vector minima 1006 and 1007, scalar strict thresholds $5760\pi r$ and $5767.2\pi r$. Neck f minima −23/9 and −578/225 preclude positive division. Neither species scaling nor small pulse eigenvalues control boosted components or the simultaneous derivative test.

NEC/WEC/DEC/SEC ledger (reported scope, not independently closed): G and Q NNNN throughout the six; D pulses YYYN at small amplitude, AdS YNNN, shifted YYNN, throat YY conditional DEC N, bag YY cap/r-dependent DEC N. T exponential guarded negative-line cases and shifted scalar NNNN, negative-β assignments unknown, throat/bag YNNN for nonnegative q. Qq and Qg NNNN on throat/bag for $0\le q\le r$ and shifted scalar; unshifted Qg YYYY and Qq=Q. Other assignments unchecked. An integral alone does not establish pointwise positivity.

## Evidence and holds

Static local export check [1] §7: ten Challenge/Main theorem texts compared stripping spacing and line comments, input checksums against both maps, receipt pair hashes, twenty accepted exit-zero entries, Challenge/Main nanoda and three permitted axioms, Lean 4.35.0 and ordered manifest hash `0644754d…` agree. Bag Main uses existential cap and exact kernel identities; all-null predicate is not CauchyTime. Public remote identity, historical caches, checker builds, full imports, tensor reductions, switched bounds and independent replay **unchecked**. Receipts internal only. No proof execution. Require independent human QFT-on-curved-spacetime specialist for coefficient provenance, state, counterterms, scales and residual realization. HOLD submission.

1. [R24 v7](non-frw-anec-counterexamples.md), digest above.
2. [R11 v6](small-curvature.md) `4b04cd0f…`, [R17 v7](lorentz-jet-rigidity.md) `75eba34d…`, [R19 v7](frw-classification.md) `8ba4a7ac…`, [R20 v8](cauchy-chart-counterexamples.md) `d6c47405…`, [R22 v6](null-complete-bag.md) `c41d074e…`, local hashes checked.
3. [Separate analytical leads](../../logs/20261230T210003Z.md), byte windows above.
4. [v6 dispositions](../../logs/20261230T060002Z.md#L324-L332).
5. [Galloway–Ling–Sbierski](https://arxiv.org/pdf/1704.00353), p. 1.
6. [Lobo–Oliveira](https://arxiv.org/pdf/0909.5539), pp. 3–4.
7. [Podolský–Beláň](https://arxiv.org/pdf/gr-qc/0404068), §2.
8. [Podolský–Prikryl](https://arxiv.org/pdf/0812.4944), §4.
