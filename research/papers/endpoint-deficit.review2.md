# P07f · Second review — mathematical correctness and formal scope

**Agent verdict: minor revision; hold submission.** The Euclidean theorem and proof survive. The abstract's unqualified velocity separation is false for the unit velocities themselves, including in §3. Only the **scaled difference** is bounded away from zero. No spacetime or energy theorem was checked by the comparator. This is an independent agent review, not peer review or a fresh proof run.

## 1. Revision and evidence

| Inspected object | SHA-256 |
|---|---|
| [Draft](endpoint-deficit.md), 9,741 bytes | `a7f5001ccbe00516e3f89fee7c4e4e02e3c484f2048ca153ce0bc436e22ea3b4` |
| [First report](endpoint-deficit.review.md) | `b548110d11d39880bd79282dc0669f941f78ebd8f2982a621a57cde8f4f33140` |
| `DISCOVERIES.md` snapshot, lines 40–88, 284, 318–328, 405–407 | `00da6b7e45a69dcc9004516aa9489eba08ea57220b0ee4d72ccd8122ae7e1d6a` |
| `Challenge.lean` | `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617` |
| Submitted and current `src/Main.lean` | `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61` |

On 2026-12-12 UTC, internal `proof_status` for `achronal-endpoint-deficit` records project creation 05:56:51 → attempt **186** 06:00:47 (`proved`, zero errors/sorries; `propext`, `Classical.choice`, `Quot.sound`) → comparator **149** 06:00:52–06:01:52 (`plain`, accepted, exit 0, `nanoda` and `lean-default`). I hashed the submission text and reconstructed files (strip display numbers, restore final LF); both formal hashes match 149. The warning at `Challenge.lean:51` is the frozen `sorry` at 66, not the solution. Neither a paranoid run nor extra checks from task IDs 238/241/248 follow.

The [older six-draft tree](https://github.com/benbromhead/alcubierre_metric/tree/09bb91e/research/papers) lacks P07f. [Commit 6d93a11](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338) at 06:17:31 includes draft and first report together; their Git blob IDs match the reviewed bytes. Same draft digest now, not a revision resolving R18. The [full tree there](https://api.github.com/repos/benbromhead/alcubierre_metric/git/trees/ff8e290201821eff13e8ce74fb096c30e69f80d5?recursive=1) and [release list](https://api.github.com/repos/benbromhead/alcubierre_metric/releases) provided no replay bundle.

**R1 — open, internal-only, not publicly replayable.** Current `lean-toolchain` says `leanprover/lean4:v4.35.0`; `lakefile.toml:9–12` requests Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; `src/Statements.lean` just imports Mathlib. Receipt 149 warns that the manifest revision differs. `proof_status` denied `lake-manifest.json` and `comparator.json`: resolved pins and exact comparator configuration **unchecked**. Publish the exact challenge first, then solution/build sources, actual dependency closure, toolchain, comparator config/version, receipts and replay instructions; do not substitute the requested revision for the resolved one.

## 2. Definition map and proof attacks

Challenge and Main lines 1–46 match verbatim; Challenge 51–65 matches Main 106–120 verbatim. The ledger's abbreviated theorem header alone would not suffice.

| Draft notation | Formal meaning and location |
|---|---|
| $V,p=(x,y),d_r,K_R,L$ | Euclidean triples, pair, `displacement`, `starts`, selected displacement norm (7–12, 59–65 in Challenge) |
| $e,S$ | Unit direction at the selected pair; `supported` quantifies over the entire supplied relation, not just the truncation (16–18, 60–62) |
| $X,Y,A,B,s$ | `Screen.x,y`, accelerations at zero, variation parameter; local feasibility, derivatives everywhere, unit speeds only at zero (22–37) |
| $F,k,t$ | `flux, tidal`, independent integration parameter; ordinary derivatives including endpoints, continuity of $k$ on the closed interval (38–43) |
| $U,W$ | `TwoScreens` imposes mutual orthogonality at both ends (45–46), not transversality to $e$; no such restriction in 64–65 |

1. **Selection (Main 121–169).** Put $u=r-1>0$. The witness gives $L\ge T+\delta$. The projected displacement is at least $L-uR\ge T+\delta/2$, as is every dominating competitor's. Even the boundary is excluded by the tail cap. On the truncation the two nonnegative projection gains with weights $1,r$ sum to at most zero. Projection ties are allowed. Without the exterior cap, adding $(-3n,3n)$ to §3 preserves the truncation and variation premise but destroys support. Maximizing on all of $S$ fails already on the unmodified diagonal tail.
2. **Second derivative (Main 48–101, 170–174).** Interiority and continuity keep feasible pairs in the truncation locally. For $g=\|Y-rX\|^2$, $g'(0)=0$; positive $g''(0)$ would imply positive $g'$ just to the right, contradicting maximality by the mean value theorem. No continuous second derivative is needed. With $v=X'(0),w=Y'(0)$,
   $$0\ge g''(0)/2=u^2+r\|w-v\|^2+L[F(b)-F(a)].$$
   The sign is final minus initial by (2) and FTC. Summing twice proves (3) even with $U=W$. The formal root ends at $\le-2u^2$; strict negativity is arithmetic, not strict inequality against that bound. Hypothesis 4 covers **every** qualifying maximizer and direction at every $r>1$ but is used only for existence at the selected scale. A singleton origin witness has no unit-speed variations.
3. **§3 and R18a.** The maxima are $2+u$ and $2u$, tying at $r=3$; the interior witness still matters at equality, not above it. The circle gives $v=w=h$, $A=B=n$, $k=-u$. At $r=1$ the flux difference is zero. **Open:** rename §3 “Checking the all-scale hypothesis”; screens can still be written above three but no qualifying interior maximum exists.
4. **R18b — optional, absent; analytically sound, not certified.** In the first report's quartic example at $q=5/4$, the radial envelope $C-\rho^4+|q-r|\rho$ peaks at positive radius for $r\ne q$, including possible $\rho=1<R$. The two radii are nonzero and collinear directions allow the stated transverse circle velocities. At $r=q$, $X=sh$ and the rotating remainder of radius $C-s^4$ give $Y'(0)=h$, $e\cdot(Y''-qX'')(0)=-(q-1)^2/C$. Hence equality and no uniform negative unweighted upper bound as $C\to\infty$. Inclusion is not necessary for (3); keep outside the receipt if added.

**Further scale check, analytical only.** For $u=c\delta/R$, the first report's $0<c<3/4$ works. Even $c=3/4$ works for *existence* with projection target $T+(1-c)\delta$: a boundary value cannot exceed $T+\delta$, so if a boundary point maximizes, the origin witness ties and is interior. Any selected interior maximizer then beats the tail cap strictly in projection. This is not the draft's half-margin. Beyond this endpoint there is a real obstruction: take $T=\delta=1,R=2$, shrink §3's inner ball to radius $d>0$ and replace its tail by $(-2n,-3n/4)$. Branch maxima are $2+du$ and $5/4+2u$. For any $c>3/4$, choosing $0<d<2-3/(2c)$ leaves only the boundary maximum. Hypothesis 4 still holds at every qualifying scale: use the circle of radius $d$ with angle $s/d$ and divide §3's flux by $d$.

## 3. Independent exact calculation

Command: `python3 -` with the block on stdin (run in isolated Python eval, standard library only). Rows 1–4 use the branch formulas above, tail displacement 0 for §3 or $5/4$ for the modified tail. Columns: inner, outer, inner-circle product, proposed bound; row 4's circle is **not** maximizing. Last three rows use the quartic example's angular speed, giving final transverse velocity, two-screen integral and weighted product. Exact spot checks, not a proof over all scales or a Lean certificate.

```python
from fractions import Fraction as Q
for d,c,tail in [(1,Q(1,2),0),(1,4,0),(Q(1,4),Q(3,4),Q(5,4)),(Q(1,4),1,Q(5,4))]:
    u=Q(c)/2
    inner,outer=2+d*u,tail+2*u
    print(inner,outer,-2*inner*u/d,-2*u*u)
    assert -2*inner*u/d == -2*u*u-4*u/d
for C in [2,8,128]:
    q=Q(5,4); w=(1-q)/C
    yp=q+C*w; zpp=-C*w*w
    print(yp,2*zpp,2*C*zpp)
    assert yp==1 and C*zpp==-(q-1)**2
```

Observed:

```text
9/4 1/2 -9/8 -1/8
4 4 -16 -8
67/32 2 -201/32 -9/32
17/8 9/4 -17/2 -1/2
1 -1/16 -1/8
1 -1/64 -1/8
1 -1/1024 -1/8
```

## 4. Primary texts and remaining dispositions

[1] [Olum v2](https://arxiv.org/pdf/gr-qc/9805003), pp. 4–6, Condition 1(i)–(ii), (3)–(8): geodesically generated spacelike surfaces, causal isolation, genericity and the negative Ricci term in Raychaudhuri's equation; not projection ties.

[2] [Graham–Olum v2](https://arxiv.org/html/0705.3193v2#S4.SS1), §IV.1 Theorem 1, proof and following wormhole example: causal ordering at null infinities, simple connectedness and a homotopy obstruction. §IV.4 distinguishes segment integrals. No such causal data here.

[3] [Fewster–Kontou v1](https://arxiv.org/html/1907.13604v1#S2.SS2), §1 conventions and §2.2 (18)–(22): signature $+---$, $G=-8\pi T$; affine normal geodesic, fixed final point, boundary shape term and $n-2$ parallel directions with common weight from 1 to 0. No Ricci sign or trace transfers to (3).

[4] [Crandall–Ishii–Lions](https://arxiv.org/pdf/math/9207212), §3 p. 17 before (3.9): the block Hessian of $\alpha\|x-y\|^2/2$ at $\alpha=1$ on $(rv,w)$ gives precisely the squared mismatch. No viscosity theorem is needed.

- **R2 — partial; R3, R4, R5, R6 — not applicable here.** Give the abstract's numerical regime explicitly (below). No field content, gravitational units, counterterm, coupling, curvature amplitude/derivative test or residual/total stress tensor exists in this model. NEC/WEC/DEC/SEC are undefined for these data. No chart, extension, causal curve, achronality, completeness or inextendibility follows. The ledger's P07f.1 geometric bridge is separate and unchecked.
- **R7, R9 — scope passes. S10a, S10b, S10c — cosmology synthesis not applicable.** Distinct endpoint optimization, not FRW classification, a wall calculation or a physics theorem. **S11a, S11b** concern unrelated cosmology texts; unchecked here, not closed for those drafts. The actual comparisons above support scope only.
- **S12a — correctness half only;** require separate physical-relevance report and calculation on this digest. **S12b —** chronology above; no tensor reduction in this theorem. **S12c, R8 — open:** retain individual dispositions and require human QFT-on-curved-spacetime specialist review before submission.
- **New R18c — abstract correction.** Say $T,\delta,R>0$, $\|Y'(0)-rX'(0)\|\ge r-1$ **even for identical velocities**, and $L\int(k_U+k_W)\le-\delta^2/(2R^2)$ under the stated screen hypotheses. For §3, $\delta/R=1/2$, $r=5/4$. Do not drop $L$.
- **New R18d — minor clarity.** In §4 replace “Neither a pointwise sign” by “No sign at a prescribed point”: each continuous integrand is negative somewhere inside, but derivatives of endpoint-zero perturbations can change any chosen value. Use a single notation table and numbered references as above; label the formal comment “integrated trace” as scalar addition only.
