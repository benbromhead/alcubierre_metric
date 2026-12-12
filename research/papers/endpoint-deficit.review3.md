# P07f · Physical relevance review (agent, independent)

**Verdict: accept the Euclidean implication only; hold submission and any geometric application.** At the draft digest below, §§1–2 prove a statement about the supplied relation. Section 4 correctly disclaims a spacetime conclusion. Even making every pair in §3 null-related and the selected ray part of a complete achronal line does **not** turn its negative flux into negative Ricci curvature. This is not human peer review.

## Evidence and scope

| Object inspected | SHA-256 |
|---|---|
| [Draft](endpoint-deficit.md) | `a7f5001ccbe00516e3f89fee7c4e4e02e3c484f2048ca153ce0bc436e22ea3b4` |
| [Original agent report](endpoint-deficit.review.md) | `b548110d11d39880bd79282dc0669f941f78ebd8f2982a621a57cde8f4f33140` |
| [Register](../../DISCOVERIES.md), lines 46–88, 318–328 | `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` |
| Frozen `Challenge.lean` | `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617` |
| `src/Main.lean` | `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61` |

I hashed the files independently (for the two internal sources, removed `proof_status` line prefixes and restored terminal LF). The original report targets these same draft bytes; no revised §3 was supplied. In `achronal-endpoint-deficit`, definitions through line 46 agree, and challenge 51–65 matches Main 106–120. Local feasibility, derivatives on all of $\mathbb R$, two-sided flux derivatives even at the cuts, unit speeds only at zero, orthogonality only for existence, and the all-$r>1$ premise match §1. The bound permits repetition. Main 69–101 proves the one-arm estimate; 121–174 selects on the truncation and proves support on all of $S$. Neither `tidal` nor the comment “integrated trace” imposes a tensor law.

Internal chronology (UTC 2026-12-12): project created 05:56:51 → submission **186** 06:00:47 (proved, zero errors/sorries; `propext`, `Classical.choice`, `Quot.sound`) → comparator **149** 06:00:52–06:01:52 (plain, accepted, exit 0, nanoda and lean-default, both hashes above). Challenge integrity intact; its statement stub accounts for the warning. No replay here. Toolchain `leanprover/lean4:v4.35.0`; `lakefile.toml:9–12` requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, **not** evidence of the resolved revision: comparator warns of a stale manifest. Access to `lake-manifest.json` and `comparator.json` denied by the status interface; contents unchecked.

The [09bb91e papers](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e/research/papers) predate P07f; [3e1aca3 papers](https://github.com/benbromhead/alcubierre_metric/tree/3e1aca3b5e8885b5d2211e8be147d4d78d9e9954/research/papers) list draft and first report. [Public history](https://github.com/benbromhead/alcubierre_metric/commits) records the later review policy, not a versioned replay bundle. No public link established for these exact Lean files, resolved dependencies, comparator settings or receipts. **Internal-only, not publicly replayable.**

## Physical stress test: the §3 data inside flat spacetime

| Symbols | Meaning |
|---|---|
| $T,\delta,R,L$ | reference displacement, excess, start cutoff, selected scaled norm; all lengths |
| $r,e,n$ | dimensionless tilt, support direction, example axis |
| $s,t,F,k$ | endpoint variation parameter, flux parameter, primitive, derivative (not a null tangent) |
| $\tau,\lambda,K$ | coordinate time, affine parameter, affine tangent |

Take $c=1$, lengths in the example's unit, $T=\delta=1$, $R=2$. On all of $\mathbb R^4$ set
$$
g=-d\tau^2+|d\mathbf x-b(\tau)n\,d\tau|^2,
\qquad b=H',
$$
where $H$ is smooth, zero for $\tau\le0$ and one for $\tau\ge1$. The global coordinate $\mathbf z=\mathbf x-Hn$ gives Minkowski space. In the axial block only $\Gamma^1_{00}=-b'$ can be nonzero, so curvature and all its derivatives vanish. Between cuts 0 and 1 the full relation is $|y-x-n|\le1$. Both §3 displacements $2n,0$ are **null**. The selected pair $(-n,n)$ lies on the straight inertial line $\mathbf z=(\tau-1)n$, complete and achronal. The two inner variations translate this line transversely to first order. Yet its affine time speeds are **1 and 1**, not $r$ and 1. The true projected acceleration difference is zero, while (2) gives $1-r=-1/4$ per arm. The full relation allows displacement $2n$ at every radius, violating the tail cap $5/4$; its truncated objective is maximized at the boundary, not at $-n$. This tests a restriction of competitors, **not** a counterexample to P07f.1 with full escape.

There is no physical amplitude, species count, scheme, effective coupling, matter source or tensor in §3. In this external vacuum control the Einstein tensor and zero stress obey NEC/WEC/DEC/SEC with equality; all absolute curvature and derivative cutoffs hold simultaneously, relative ratios with zero denominators are undefined. The interval is not a spacetime boundary. No completeness or inextendibility theorem about an arbitrary realization follows. If $s,t$ are lengths, $F$ has inverse-length units and $k$ inverse-length-squared units, compatible with but not identifying curvature. In fact on $[0,h]$, $F=r+(1-r)t/h$ gives arbitrarily small constant $|k|$ and zero derivative as $h$ grows, at fixed deficit. Conversely smooth endpoint-zero oscillations permit arbitrarily large derivatives. No Planck-scale inference survives this freedom.

### Independent runnable check

Run as JavaScript (`node -`, block on stdin); executed in isolated JS eval. $b,d$ sample shift and time derivative; indices 0,1 denote time and axis. The connection samples check the algebra, not a bound. Flatness for all shifts follows from the coordinate change. The last three lines use exact binary rationals and §3's two branch maxima. Not a Lean certificate.

```js
{
for (const b of [-2,0,3]) for (const d of [-3,1]) {
  const inv=[[-1,-b],[-b,1-b*b]], dg=[[2*b*d,-d],[-d,0]];
  const D=(i,j,k)=>i===0 ? dg[j][k] : 0;
  for(const a of [0,1]) for(const i of [0,1]) for(const j of [0,1]) {
    const G=[0,1].reduce((z,l)=>z+inv[a][l]*(D(i,j,l)+D(j,i,l)-D(l,i,j))/2,0);
    if(G!==(a===1 && i+j===0 ? -d : 0)) throw Error('connection');
  }
}
const r=1+1/(2*2), L=Math.max(2+(r-1),2*(r-1));
console.log('intervals',...[2,0].map(z=>(z-1)**2-1));
console.log('tail excess',2-(1+1/4),'L',L,'product',2*L*(1-r),'bound',-2*(r-1)**2);
console.log('true boundary',1-1,'scaled boundary',1-r);
}
```

Observed:

```text
intervals 0 0
tail excess 0.75 L 2.25 product -1.125 bound -0.125
true boundary 0 scaled boundary -0.25
```

## What the proposed application still needs

**New P07f-P1 — conditional hold on register P07f.1, not a demand to expand this lemma.** Supply a separate derivation before citing it as physics. The following checks isolate the missing inputs:

1. Specify matched inertial ends and the **full** causal relation; prove compactness/closure, uniform escape and displacement bound $W$. With an actual connector and straight matched null tails in direction $e$, a timelike bypass could be lengthened to span both cuts and made timelike throughout. Its first flat leg gives $e\cdot u<e\cdot x$ and last gives $e\cdot v>e\cdot y$, contrary to (1). This is why full competition matters. Infinite flat legs with nonzero constant affine speeds give line completeness, not spacetime completeness or maximality. A finite segment alone gives neither the line nor control of the integral outside it.
2. Prove null geodesic matching and the speed ratio by first variation. For freely realizable initial shifts $\xi$ with terminal response $\eta$, stationarity gives $e\cdot\eta=r e\cdot\xi$. The null first variation with **already matched** directions gives $e\cdot\eta=K^\tau_{\rm in} e\cdot\xi$ if $K^\tau_{\rm out}=1$. The ratio requires a longitudinal variation, not just transverse witnesses. Show feasible families at all required maxima if invoking hypothesis 4.
3. In signature $-+++$ with the curvature convention of [4], a genuine null variation with transverse field $J$ gives boundary difference $-\int (|D_\lambda J|^2-g(\mathcal R(J,K)K,J))\,d\lambda$ by twice varying the zero action. One must construct the families with fixed cut times and projected parallel orthonormal screens modulo $K$, then trace in a common frame. For $J_i=fE_i$ the endpoint speeds are $|f_{\rm in}|,|f_{\rm out}|$, generally **not unit**. The register's weighted Hilbert–Schmidt bound therefore needs the pre-unit Hessian calculation, not (3); $r<1$ also lies outside the root. With $f=1$, the signed trace identification, flat tails and $L\le W+\delta/2$ would give $\int\mathrm{Ric}(K,K)d\lambda\le-\delta^2/[2R^2(W+\delta/2)]$. Neither a realized field state nor a residual energy condition follows. Even translating this into a total stress statement requires the signed field equation and positive coupling.

## Primary comparisons checked

1. [Olum, gr-qc/9805003v2](https://arxiv.org/pdf/gr-qc/9805003), pp. 2, 4–6, (1)–(2), Condition 1(i–ii), (3)–(8): coordinate advance can be flat; his surfaces contain radial spacelike geodesics, isolate one causal pair and the argument uses genericity and $-\mathrm{Ric}(K,K)$ in Raychaudhuri. Projection ties are weaker.
2. [Graham–Olum, 0705.3193v2](https://arxiv.org/html/0705.3193v2#S4.SS1), §I Condition 1, §IV.1 Theorem 1 and following wormhole example, §IV.4 last two paragraphs: complete self-consistent achronal ANEC is conjectural; the null-infinity order and homotopy restriction matter, and a segment integral is different.
3. [Fewster–Kontou, 1907.13604v1](https://arxiv.org/html/1907.13604v1#S2.SS2), end §1 and §2.2 (18)–(22): signature $+---$, $G=-8\pi T$, affine normal geodesic, fixed final point, $f(0)=1,f(\ell)=0$ and parallel transverse sum. Not a two-moving-cut realization or a transferable energy sign.
4. [Piccione–Tausk, math/9905136v3](https://arxiv.org/pdf/math/9905136), §2 pp. 3, 9–10, (1), (11), Theorem 2.7: timelike negative, curvature commutator minus bracket, initial minus and final plus shape terms for normal incidence. Their index decomposition assumes terminal Jacobi coverage, not supplied here.
5. [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212), §3 display before (3.9): squared-distance block Hessian on $(rv,w)$ gives $|w-rv|^2$ at unit coefficient. No jet theorem or priority inference is needed.

## Request dispositions on this digest

- **R18a open (minor):** §3 line 87 still says “at every scale.” Rename “Checking the all-scale hypothesis”: $r+1=2(r-1)$ at 3, above which no interior maximum exists.
- **R18b optional — decline incorporation here.** The earlier report's $q=5/4$ construction gives $e\cdot Z''=-(q-1)^2/C$, hence equality after multiplication by $2C$ and no uniform negative unscaled bound as $C\to\infty$. Away from $q$, positive maximizing radius permits the two circle velocities. A tilt $1+c\delta/R$ works for $0<c<3/4$ by the strict tail margin. These are mathematical comparisons, not physical sharpness or part of the receipt.
- **R1 open:** publish frozen statement first, solution and supporting modules, resolved pins, toolchain, comparator config, logs, ordered revisions and replay instructions. **R8 open:** require a human QFT-on-curved-spacetime specialist before submission.
- **R2, R3, R4, R5, R6 not applicable as cosmology requests:** no anomaly tensor, slow-variation hypothesis, residual, FRW domain or sphere. Do not import those interpretations. The flat control and competition extension above test the relevant analogues. **R7 separate:** this is an endpoint lemma, not a classification cell. **R9 satisfied:** title and abstract promise no warp drive or cosmology result.
- **S10a, S10b, S10c; S11a, S11b out of scope:** no FRW synthesis, P05 reduction or anomaly-cosmology literature inference. No sibling requests closed. **S12a partial:** this physical calculation is attached; pair separately with a correctness report on the identical hash. **S12b partial:** timeline above; no draft tensor reduction, and the application remains outside the receipt. **S12c open:** itemized here; human review pending.
- **New P07f-P2 (minor):** use a notation table and numbered bibliography throughout; in the abstract state $T,\delta,R>0$, the bound on **$L$ times** the integral, and the illustrative $\delta/R=1/2$ as an example, not a regime constraint. In §4 clarify “no pointwise sign”: continuity forces negativity somewhere, not everywhere or at any specified point.
