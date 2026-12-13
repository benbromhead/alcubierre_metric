# P07f · Independent physical-relevance review of revision 3

<!-- review: physics cdbfa91a293cefd0417bcf8584ae4b7bac9d7c76b01a9bfef9fcaf347329302d -->

**Agent verdict: retain as an internal Euclidean lemma. Hold submission and P07f.1 as a physical application.** The negative product is real; it is not a measurement of curvature. The revised flat control survives a direct tensor test. The conditional geometric inequality has the right sign, normalization and quantifiers **if the requisite families exist for the weight being used**. Neither the formal theorem nor the examples furnish an escaping realization. This is an agent assessment, not peer review, a clean proof replay or human approval.

## 1. Evidence and notation

| Inspected evidence | SHA-256 |
|---|---|
| [Reviewed manuscript](endpoint-deficit.md) | `cdbfa91a293cefd0417bcf8584ae4b7bac9d7c76b01a9bfef9fcaf347329302d` |
| [Register](../../DISCOVERIES.md), especially 134–182, 439–449, 679–701, 827, 1596 | `1f0fc8abc0d8ca4bc8730f85168e3b7776f5015c0e32afbe3f677007fa8850d6` |
| [Report 1](endpoint-deficit.review.md) | `b548110d11d39880bd79282dc0669f941f78ebd8f2982a621a57cde8f4f33140` |
| [Report 2](endpoint-deficit.review2.md) | `184693d16c1c515e98da88a97b24f36e9e1cac376a92304ef0930d1517b8f3f9` |
| [Report 3](endpoint-deficit.review3.md) | `9b030a9095277709842cc6c8440dfaaad748b34611521a856a717581905588a0` |
| [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) | `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617` |
| [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) | `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61` |

The register and reports match the original evidence. Reports 1–3 concern **v1**, not the original repository's later v2 or this checkout's revised manuscript. I checked public bytes and order separately below.

| Symbol | Meaning |
|---|---|
| $S,(x,y),(u,v),e,n$ | Endpoint relation, selected and competing pairs, support direction, example axis |
| $T,\delta,R,r,c,L,M$ | Reference length, excess, start cutoff, tilt, tilt coefficient, selected norm, displacement ceiling |
| $C,q,\rho$ | Quartic-example size, equality tilt, start radius |
| $s,X,Y,\xi,\eta,A,B$ | Variation parameter, endpoint curves, their first and second derivatives at zero |
| $t,F,k$ | Scalar integration variable, primitive, its derivative |
| $g,\tau,\mathbf x,\mathbf z,H$ | Metric, coordinate time, shifted and inertial positions, coordinate translation |
| $\lambda,K,\ell,\mathcal R,\mathcal P$ | Affine parameter, tangent, affine cut separation, curvature operator, $\mathrm{Ric}(K,K)$ |
| $J_i,E_i,f,O$ | Variation fields, parallel screen classes, common weight, orthogonal endpoint transport |
| $b,d,h,m$ | Axial shift on the axis, first and second time derivatives, transverse Hessian entry in the tensor test |
| $G,\mathcal T,\mathcal Q,\mathcal D,\kappa$ | Einstein tensor, total stress, model term in geometric units, residual $G-\mathcal Q$, gravitational coupling |

## 2. What survives the physics tests

**Regime and cost (§§1–3).** The abstract now says $T,\delta,R>0$, not a perturbative limit. At $\delta/R=1/2$, $r=5/4$, the **product** bound is $-1/8$. In length units for both parameters, $F$ has units of inverse length and $k$ inverse length squared; the product is dimensionless. This fixes neither an absolute scale nor an affine normalization. With the same unit velocity at both ends the unscaled mismatch is zero, yet $\|\eta-r\xi\|^2=(r-1)^2+r\|\eta-\xi\|^2$. The maximum of half the squared norm therefore bounds $L e\cdot(B-rA)$ from above by the negative of that squared mismatch. The flux integral is terminal **minus** initial. Repeating one estimate is allowed; it is not a transverse trace.

At the unit-ball maximum the two branch values are $r+1$ and $2(r-1)$, so the interior pair still requires screens at 3, not above. At $5/4$ the product is $2(9/4)(-1/4)=-9/8$. In the quartic family the radial derivative away from $q$ is $|q-r|-4\rho^3$; the maximizing radius is positive, including possible saturation at 1. The two circles give velocities adding to the same unit vector. At $r=q$ the rotating remainder gives $e\cdot(B-qA)=-(q-1)^2/C$; the two-screen integral tends to zero from below as $C$ grows. This is sharpness for relations, **not** for full causal relations. For $r=1+c\delta/R$, the boundary objective at $c=3/4$ is at most $T+\delta$, so a maximizing boundary pair ties an interior witness. Strict interiority restores the strict tail gap, not the half-margin. The shifted-ball choice in §3 beats the origin branch by $cm_{\rm offset}/2+P_{\rm shift}-2>0$ while $P_{\rm shift}<3/2$ (offset and translation from that example). For $c>3/4$ a ball of radius below $2-3/(2c)$ loses to the boundary. No stronger selection follows.

**Flux freedom.** For any one screen continuity forces negativity somewhere inside, not at a specified point. An endpoint-zero perturbation of the primitive changes no integral. A constant derivative on an arbitrarily long interval makes both its amplitude and its higher derivatives small; an endpoint-zero sinusoid with bounded derivative amplitude and increasing frequency defeats any inferred derivative cutoff. These operations are permitted on scalars, not on a fixed metric with fixed affine endpoints.

**Flat extension, cuts and competition (§4).** Take light speed one, signature $-+++$ and $T=\delta=1,R=2$. The map $\mathbf z=\mathbf x-H(\tau)n$ has a global smooth inverse. Inertial separations for the two permitted displacements are $\pm n$ over one time unit, both null. The chosen connector is on $\mathbf z=(\tau-1)n$. Its affine speeds in and out are equal, even under a common affine rescaling. With final speed one, the actual projected difference is $n\cdot(B-A)=0$, not $-1/4$. Translating the whole line by the circle's change in starting position realizes these null variations exactly. Thus even null feasibility, a complete achronal ray extended in both directions and identical parallel transverse velocities do **not** give the proposed boundary normalization.

The full relation is $\|y-x-n\|\le1$: at every radius the displacement $2n$ violates the cap by $3/4$. The full truncated maximum $5/2$ at $(-2n,0)$ exceeds $9/4$ but sacrifices the end projection. The old pair still has support since strict domination would project above 2. This is not a counterexample with escape. Nor can one simply enlarge the radius to restore escape for this spatially homogeneous shift. Restricting to the open time slab cuts straight geodesics at finite affine parameter; the entire translated chart extends it and is geodesically complete. Straight null segments minimize spatial distance for every subinterval, so no timelike bypass exists anywhere on the extended line. There is no antipodal cut or sphere. Completeness of **all** geodesics also rules out a proper connected smooth isometric extension of the full four-dimensional manifold: a geodesic from the open image to its boundary in a convex normal neighborhood would continue in the image by uniqueness. Neither slab completeness nor an inextendibility assertion for another spacetime follows.

## 3. Independent tensor and sign calculation

I used a stronger local control to catch a curvature-sign error that an identically flat example cannot detect. Orient coordinate 1 along $n$. Replace $H'$ in the shift by

$$
b(\tau)+\tfrac12 m(\tau)((\mathbf x^2)^2+(\mathbf x^3)^2),
$$

where superscripts here label spatial **components** and the square outside each parenthesis is ordinary squaring. No axial dependence. On the axis $K=(1,1+b,0,0)$ is affine and null. At $m=0$ identically this is the paper's control with $b=H'$; otherwise it is a local sign test only, **not** an escaping model. Command: `node -` with the following block on stdin; executed in isolated JavaScript eval. No imports. The polynomial keys encode monomials in independent real jets. Integer and dyadic coefficients here are exact. The code differentiates the inverse by $-g^{-1}(\partial g)g^{-1}$ and forms all 256 components of $\mathcal R(\partial_i,\partial_j)\partial_l$, not just scalar invariants.

```js
{
// Formal polynomials, commuting b,d,h,m = shift, time jets 1,2, transverse Hessian.
const P=x=>x===0?{}:typeof x==='number'?{'':x}:{[x]:1};
function add(...ps){const a={}; for(const p of ps) for(const k in p){a[k]=(a[k]||0)+p[k];if(!a[k]) delete a[k]} return a}
function mul(...ps){return ps.reduce((p,q)=>{const terms=[];for(const i in p)for(const j in q)
 terms.push({[[...i,...j].sort().join('')]:p[i]*q[j]});return add(...terms)},P(1))}
const neg=p=>mul(P(-1),p),sub=(p,q)=>add(p,neg(q)),I=[0,1,2,3],sum=f=>add(...I.map(f));
const b=P('b'),d=P('d'),h=P('h'),m=P('m');
const g=(i,j)=>i+j===1?neg(b):i!==j?P(0):i===0?sub(mul(b,b),P(1)):P(1);
const inv=(i,j)=>i===j&&i===0?P(-1):i===j&&i===1?sub(P(1),mul(b,b)):g(i,j);
const dg=(a,i,j)=>a?P(0):i+j===0?mul(P(2),b,d):i+j===1?neg(d):P(0);
function dd(a,c,i,j){const t=a!==c||a===1?P(0):a===0?h:m;
 return i+j===0?mul(P(2),add(mul(b,t),a+c===0?mul(d,d):P(0))):i+j===1?neg(t):P(0)}
const di=(a,i,j)=>neg(sum(l=>sum(o=>mul(inv(i,l),dg(a,l,o),inv(o,j)))));
const low=(D,l,i,j)=>mul(P(.5),sub(add(D(i,l,j),D(j,l,i)),D(l,i,j)));
const G=(k,i,j)=>sum(l=>mul(inv(k,l),low(dg,l,i,j)));
const D=(a,k,i,j)=>sum(l=>add(mul(di(a,k,l),low(dg,l,i,j)),mul(inv(k,l),low(dd.bind(null,a),l,i,j))));
const R=(k,l,i,j)=>add(sub(D(i,k,j,l),D(j,k,i,l)),sum(o=>sub(mul(G(k,i,o),G(o,j,l)),mul(G(k,j,o),G(o,i,l)))));
const K=[P(1),add(b,P(1)),P(0),P(0)],nz=p=>Object.keys(p).length>0;
let gamma=[],flat=0;const ric=I.map(()=>I.map(()=>P(0)));
for(const k of I)for(const i of I)for(const j of I){if(nz(G(k,i,j)))gamma.push([k,i,j,G(k,i,j)]);
 for(const l of I){const q=R(k,l,i,j);if(Object.keys(q).some(s=>!s.includes('m')))flat++;
 if(k===i)ric[l][j]=add(ric[l][j],q)}}
console.log(JSON.stringify(gamma),flat,JSON.stringify(sum(i=>sum(j=>mul(ric[i][j],K[i],K[j])))));
}
```

Observed (nonzero connection entries; count of curvature components surviving $m=0$; null Ricci polynomial):

```text
[[1,0,0,{"d":-1}]] 0 {"m":2}
```

Thus only $\Gamma^1_{00}=-d$ survives on axis. For the homogeneous control this holds everywhere; all curvature and all its covariant derivatives vanish. For the perturbed case, independently let one transverse coordinate be $sf(\tau)$ and the axial speed be $b+ms^2 f^2/2+\sqrt{1-s^2(f')^2}$. This is null on the fixed compact interval for sufficiently small $|s|$; the longitudinal second displacement is $\int(m f^2-(f')^2)\,d\tau$. Doubling gives exactly the negative of the index integral with $\mathcal P=2m$ and speed ratio **one**. Neither the calculation nor this family certifies any maximizing pair or any Lean declaration.

## 4. Does P07f.1 follow?

**From the extra hypotheses in §4, conditionally yes; from `Arrival.advance`, no.** The distinctions matter:

1. With full causal competition in entire matched flat ends and a global time, extend a proposed timelike bypass to line points before and after both cuts. Push-up gives a timelike curve. Its flat legs cover strictly less distance than their elapsed times, forcing $e\cdot u<e\cdot x$ and $e\cdot v>e\cdot y$. This contradicts support, even allowing projection ties. A competitor restriction can remove precisely that curve [4]. Straight infinite tails with nonzero constant affine speeds prove line completeness, not spacetime completeness or inextendibility.
2. One must still establish the hypothesized null connector, direction matching, full relation, compact truncation, witness and escape in the intended geometry. For a smooth matched connector, the longitudinal test is substantive: stationarity says $e\cdot\eta=r e\cdot\xi$, while varying the null action gives $e\cdot\eta=K^\tau_{\rm in}e\cdot\xi$ after setting $K^\tau_{\rm out}=1$. Only a nonzero longitudinal projection determines the ratio. A useful construction to justify in an application is to shift the start along $e$, launch nearby null geodesics with the same initial direction in the flat cut and intersect the final cut transversely. This requires smooth flow through the interval and a common reparametrization; it is not a property of arbitrary $S$.
3. With the manuscript's commutator convention, the action's second derivative contains $+g(\mathcal R(J_i,K)J_i,K)=-g(\mathcal R(J_i,K)K,J_i)$ and the boundary term $e\cdot(B-rA)$. Projected parallel orthonormal classes and the **same** $f$ give the trace $f^2\mathcal P$ and derivative cost $2(f')^2$. Adding multiples of $K$ changes neither. At fixed flat cuts the velocities are spatial; the orthogonal map between the screens is essential. Squaring each column of $f_{\rm out}O-rf_{\rm in}I$ yields at least $(|f_{\rm out}|-r|f_{\rm in}|)^2$. This uses the pre-unit Hessian, not arbitrary repetitions in (3). A Jacobi family does not automatically realize every prescribed $fE_i$. To use $f=1$ one needs actual two-sided feasible variations for that weight, not existence for some weight. For the formal root one would additionally need the screen premise at **all** qualifying maxima for **all** $r>1$. Neither $r<1$ nor the register's distinct-line and stability extensions are certified.
4. For that constant weight only, zero curvature on both tails and $L\le M+\delta/2$ give $\int_{\mathbb R}\mathcal P\,d\lambda\le-\delta^2/[2R^2(M+\delta/2)]$. This uses an **upper** bound on $L$ and the stated affine normalization. Under $K\mapsto aK$ for constant $a>0$ the integral scales by $a$, not invariantly. The unit-ball coordinates do not support such an inference. The calculation proves no quantum inequality, state existence, stress realization or traveler trajectory.

**Joint regime attack (R3).** Let $D_*=\delta^2/[2R^2(M+\delta/2)]$ denote the conditional positive cost. For smooth flat joins, $\mathcal P$ and its first derivative vanish at both cuts. Integrating the constant, linear and quadratic envelopes from the nearer end forces

$$
\sup|\mathcal P|\ge D_*/\ell,\qquad
\sup|\mathcal P'|\ge4D_*/\ell^2,\qquad
\sup|\mathcal P''|\ge24D_*/\ell^3.
$$

Indeed the integrals of the distance to the nearer end and half its square are $\ell^2/4$ and $\ell^3/24$. These necessary bounds are on one affine contraction, not tensor norms. A uniform *pointwise relative* condition $|\mathcal P''|\le C_*|\mathcal P|$ with finite constant $C_*$ through the joins would force zero: on a short interval of length $w$ from zero data the supremum is at most $C_*w^2/2$ times itself; iterate. Even imposing it only where nonzero extends the inequality by continuity. This excludes that specific simultaneous test for a nonzero conditional cost. It does not exclude absolute cutoffs or ratios of suprema. No coefficient scales, frame norm, affine length ceiling or nonflat joint witness are given. Flat vacuum passes arbitrary positive **absolute** bounds simultaneously but fails escape; relative zero-denominator tests are undefined.

**R18v3P1 — minor sign qualification, §4 last paragraph.** To transfer the integral with its sign and magnitude, specify e.g. $G+\Lambda g=\kappa\mathcal T$ with **constant** $\kappa>0$ and all other terms accounted for. Then the metric term drops out and $\mathcal T(K,K)=\mathcal P/\kappa$. Mere pointwise positivity of a variable coupling does not suffice: on disjoint smooth bumps with integrals $-2,+1$, coupling 4 and 1 respectively gives a negative geometric integral but a positive stress integral. This is an algebraic warning, not a solution of a field equation. No such transfer is claimed in the theorem.

**Matter audit (R2, R5).** No scalar, spinor or vector counts (under either vector convention), mass, state, minimal/nonminimal matter coupling, finite counterterm split, reduction of order, effective coupling function or minimum positive floor is specified. There is no Planck-unit conversion from $\delta/R$; zero flat curvature is zero even in Planck units, not a bound on a nonzero source. In matched geometric units $\mathcal D=G-\mathcal Q$ is a **residual** absent realization. Residual NEC would imply $\mathcal Q(K,K)\le G(K,K)$ for that contraction only, not a norm comparison. The table uses standard non-strict energy conditions; a violation anywhere fails the global condition.

| Object and domain | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar screens, all §3 branches | undefined | undefined | undefined | undefined |
| Flat control $G$ | saturated | saturated | saturated | saturated |
| Stipulated zero vacuum stress | saturated | saturated | saturated | saturated |
| Unspecified $\mathcal Q$ and hence $\mathcal D$ | unknown | unknown | unknown | unknown |
| Conditional escaping case $G$, **if** the geometric cost holds | fails | fails | fails | fails |
| Physical $\mathcal T$ without a field equation | unknown | unknown | unknown | unknown |
| $\mathcal T$ under the constant-positive Einstein law **and** geometric cost | fails | fails | fails | fails |

The conditional failures follow from a negative null contraction somewhere and the null limits of WEC and SEC, with DEC implying WEC. For the local perturbed tensor test, $m<0$ anywhere on axis gives the same four failures for $G$ there; $m\ge0$ on that axis alone leaves all four global tests unknown. No stress tensor for that test is inferred. If one *chooses* $\mathcal Q=0$ in flat vacuum the residual also vanishes and saturates all four; that is not a quantum calculation.

## 5. Primary comparisons independently checked

[1] [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212), §3, display immediately before (3.9): diagonal identity blocks, off-diagonal negative identities at coefficient one. Evaluating on $(r\xi,\eta)$ recovers the cost. No theorem about jets or priority is needed.

[2] [Olum](https://arxiv.org/pdf/gr-qc/9805003), p. 2 (1)–(2), pp. 4–6 Condition 1(i–ii), (3)–(8): a coordinate speed can be flat; his surfaces contain spacelike geodesics from the base points and isolate one causal pair. Genericity and the negative Ricci term in the expansion law matter. Equal projections need not isolate endpoints.

[3] [Gao–Wald](https://arxiv.org/pdf/gr-qc/0007021), (2), discussion of (9), §2 Theorem 1 p. 6, §3 (16)–(17), Theorem 2 pp. 12–13: null convergence and genericity in both. The first requires null completeness and **both** events outside a larger compact set; the second uses a smooth timelike conformal boundary, strong causality and compact diamonds in the completion. Its relative boundary is for paths through the interior apart from endpoints. Neither is this finite-cut selector. I rely on the theorem wording, not the extracted PDF glyph for the genericity test in (9).

[4] [Graham–Olum v2](https://arxiv.org/html/0705.3193v2), §I Condition 1, §IV.1 Theorem 1, proof and wormhole example, §IV.4 last two paragraphs: self-consistent achronal ANEC is conjectural. The order at null infinities uses simple connectedness, asymptotic flatness, global hyperbolicity and genericity; fastest in a homotopy class may still be chronal. A source-to-destination integral is not a complete-line integral.

[5] [Fewster–Kontou v1](https://arxiv.org/html/1907.13604v1#S2.SS2), conventions at end of §1, §2.2 (18)–(22): $+---$, $G=-8\pi\mathcal T$ in their units, affine normal geodesic, fixed final point, initial shape term and parallel transverse sum with weight 1 to 0. Their displayed derivative-square sign reflects their signature; this is not a moving-cut realization.

[6] [Piccione–Tausk](https://arxiv.org/pdf/math/9905136), §2 pp. 3, 9–10, (1), (11), Theorem 2.7: commutator minus bracket, curvature arguments reversed relative to the negative term above, initial minus and final plus shape terms, normal incidence and terminal tangent coverage by initial-submanifold Jacobi fields for the decomposition. Not a construction of the required null families. No priority inference from these comparisons. Unrelated cosmology originals are not evidence here and were not rechecked.

## 6. Formal evidence, chronology and request dispositions

**R1 / S12b — partial.** I compared the nine raw public files at [backfill `8c403a4`](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit) and [revision `2241023`](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit) by SHA-256 to the local export. All matched, including [Challenge](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit/Challenge.lean) and [proof](https://raw.githubusercontent.com/benbromhead/alcubierre_metric/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit/src/Main.lean). Seven input hashes match `SHA256SUMS` and [receipt 149](../proofs/achronal-endpoint-deficit/receipts.json); `src/Statements.lean` imports only Mathlib. Public inputs supersede earlier access failures, not the missing historical artifacts.

Challenge/Main 1–46 agree: Euclidean triples, scaled subtraction, closed start cutoff (7–12), support over **all supplied pairs** (16–18), local feasibility, global first derivatives, unit speeds and accelerations at zero, ordinary flux derivatives including endpoints and continuity on the closed interval (22–43), orthogonality at both ends only for existence (45–46). Challenge 51–65 matches Main 106–120: positive parameters, inclusive tail, every qualifying interior maximizer and direction at every tilt above one, one selected tilt and any two screens on any common interval. Main 48–101 proves nonpositivity and FTC bound; 121–174 selects, applies existence and adds. Challenge 66 is the frozen `sorry`. The proof ends with a weak product bound; strict negativity is arithmetic. No tensor, example, stability claim or causal assertion is checked.

`proof_status` for this project records intact challenge, creation 05:56:51 UTC on 2026-12-12 → submission **186** 06:00:47, proved, zero errors/sorries → **149** 06:00:52–06:01:52, `plain`, `accepted`, exit 0, `nanoda` and `lean-default`, both hashes above. `comparator.json` compares Challenge/Main only for `Arrival.advance`, nanoda enabled, permitted axioms `propext`, `Classical.choice`, `Quot.sound` matching the recorded root. Receipt reports run-file configuration and matched build sidecar. Lean `leanprover/lean4:v4.35.0`; the [resolved manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) pins Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` matching Lake and export HEAD despite the historical warning and `inputRev` tag `v4.35.0`. Inherited resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`.

Checked public commit times and raw versions on that date: [06:17:31 v1 and report 1](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338), v1 `a7f5001ccbe00516e3f89fee7c4e4e02e3c484f2048ca153ce0bc436e22ea3b4` → [08:25:07 reports 2–3](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac) → joint proof backfill 09:11:40 → `2241023` 11:11:33 → [19:14:16 v2](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b) `8dc0118ac17ecd5015d92661f37d0434e4bdabe3bb7c1480418a28f1316093d6` → reviewed checkout. No authenticated public challenge-first history. The [guide](../proofs.md) does not supply exact historical imports, checker builds, raw run logs or a complete pre-backfill revision trail. The original run remains internal-only, not independently replayable from this extract; no clean or paranoid replay performed. Preserve those gaps and require independent pinned replay. The runnable check above covers the displayed metric, not the missing application.

| Request | Disposition on the reviewed digest only |
|---|---|
| R18a | Closed, §3 heading and tie/vacuity distinction. |
| R18b | Optional comparison incorporated and rechecked; relational equality only. |
| R18b.1 | Closed, §3 tie gives existence, not half-margin; larger tilts can lose interiority. |
| R18c | Closed, abstract names positive parameters, scaled mismatch and product. |
| R18d | Closed, §4 negativity somewhere, not at a prescribed point. |
| R18d.1 | Closed, scalar addition distinguished from trace; homogeneous flat control defeats restricted competition only. |
| P07f-P1 | Conditional derivation improved; hold actual application for the inputs in §4 of this report. Neither another chart nor a restricted relation supplies them. |
| P07f-P2 | Addressed, illustrative ratio and tilt, single notation table, numbered references and qualified sign. |
| R18v3P1 | New minor qualification: constant positive conversion or a separate weighted argument. |
| R2 / S10b | Abstract passes for a calculus lemma; no physical field dictionary or absolute regime exists here. |
| R3 | Joint test above; no small-and-slow nonflat witness. |
| R4 | Flat slab extension and enlarged competition checked separately, no residual sign or extension theorem for another domain. |
| R5 | Tensor statuses above; absent model is unknown, not zero by default. |
| R6 | No spherical extension applies; full Euclidean cuts and line tested instead. |
| R7 / S10a | Not an FRW classification cell; retain as a helper, not another synthesis. |
| R8 / S12c | Open. Preserve individual findings and require an independent **human QFT-on-curved-spacetime specialist before submission**. |
| R9 / S10c | Title and abstract correctly promise calculus, not propulsion, cosmology or a demonstrated replay pipeline. P05 separate. |
| S10d / S10e | Scope, residual terminology, line versus manifold, notation and numbered comparisons now distinguished. |
| S11a, S11a.1; S11b, S11b.1–2 | Historical cosmology, order reduction and associated source corrections not invoked here; unchecked for those papers, no closure. |
| S12a | Physical-relevance half with independent calculation here. Require separate correctness review and calculation on this identical digest; renew both after revision. |

S10.1–10 map respectively to R3, S10a, R9, R1/S12b, S12a–c/R8, R2, S10d, S10e, S11a–b and S10c. S01a–d, S02a–d, S03a–e, S04a–d, S08a–e and S05a–d (including their numbered counterparts) concern other metrics, cosmological coefficients, searches or stationary shifts; none is resolved by a homogeneous coordinate translation or this Euclidean root.
