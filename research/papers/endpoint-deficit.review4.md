<!-- review: correctness cdbfa91a293cefd0417bcf8584ae4b7bac9d7c76b01a9bfef9fcaf347329302d -->
# P07f · Correctness review 4

**Agent verdict: accept the Euclidean theorem and analytical examples; hold P07f.1 and external submission.** This is an independent agent assessment, not peer review or a Lean replay. I found no counterexample to the stated implication. The sharp product is attained; the projection guarantee has a different sharpness mechanism. At the limiting tilt a boundary maximizer can tie, but cannot displace every interior maximizer. No flux-to-curvature identification follows from the formal hypotheses.

## 1. Revision and evidence

| Object | SHA-256 |
|---|---|
| [Reviewed manuscript](endpoint-deficit.md) | `cdbfa91a293cefd0417bcf8584ae4b7bac9d7c76b01a9bfef9fcaf347329302d` |
| [Register](../../DISCOVERIES.md), especially 140–168, 182, 405, 439–449, 678–704, 820–829, 1596, 1613 | `1f0fc8abc0d8ca4bc8730f85168e3b7776f5015c0e32afbe3f677007fa8850d6` |
| [Report 1](endpoint-deficit.review.md) | `b548110d11d39880bd79282dc0669f941f78ebd8f2982a621a57cde8f4f33140` |
| [Report 2](endpoint-deficit.review2.md) | `184693d16c1c515e98da88a97b24f36e9e1cac376a92304ef0930d1517b8f3f9` |
| [Report 3](endpoint-deficit.review3.md) | `9b030a9095277709842cc6c8440dfaaad748b34611521a856a717581905588a0` |
| [Challenge](../proofs/achronal-endpoint-deficit/Challenge.lean) | `7bf228cb78f395ebc7636923b571634ea747bbc44c61c0bd13788238f0d6c617` |
| [Main](../proofs/achronal-endpoint-deficit/src/Main.lean) | `6ce5a566ea45863a6bb99208d3ed2d712bf9a5e65da622e9318ba7449c466d61` |
| [Receipt extract](../proofs/achronal-endpoint-deficit/receipts.json) | `2364ea3e0b791efc999f1da8ee7b5a43f89309e699e3ff6e8201242a1db0df4e` |

**Order, 2026-12-12 UTC.** Report 2 records creation 05:56:51 and submission 186 at 06:00:47 (zero errors/sorries); those events are secondary evidence here. The published extract records 149, 06:00:52–06:01:52, plain, accepted, exit 0, nanoda and lean-default, matching both formal hashes, run-file configuration and matched build sidecar. I checked public commit entries and downloaded raw files without authentication:

- [06:17:31](https://github.com/benbromhead/alcubierre_metric/commit/6d93a11d64c2200623842ef7c4efa9b20094d338): v1 `a7f5001ccbe00516e3f89fee7c4e4e02e3c484f2048ca153ce0bc436e22ea3b4` and report 1; [08:25:07](https://github.com/benbromhead/alcubierre_metric/commit/73387c733b9058afaade6408544d7c2d2ec32cac): reports 2–3 on v1. All three report hashes matched.
- [09:11:40 backfill](https://github.com/benbromhead/alcubierre_metric/tree/8c403a4e258fbed3b7d139e198120925b7c16d23/research/proofs/achronal-endpoint-deficit): statement **and** proof together. All nine public files matched local SHA-256 values both there and at [11:11:33](https://github.com/benbromhead/alcubierre_metric/tree/224102343a2c39b59572ab8c65d300fd08bbb081/research/proofs/achronal-endpoint-deficit). [19:14:16](https://github.com/benbromhead/alcubierre_metric/commit/fdf8f323260ff7f56a8db2a3943a09c16c9a701b): v2 `8dc0118ac17ecd5015d92661f37d0434e4bdabe3bb7c1480418a28f1316093d6`, matching the register's pending revision, **not** the checkout reviewed above. No prior verdict transfers.

Both hash lists cover the same seven inputs. `src/Statements.lean` imports only Mathlib; `comparator.json` targets only `Arrival.advance`, Challenge versus Main, nanoda enabled, permitting `propext`, `Classical.choice`, `Quot.sound`. Toolchain `leanprover/lean4:v4.35.0`; [manifest](../proofs/achronal-endpoint-deficit/lake-manifest.json) SHA-256 `51a793214f201a59cf2253999aea110893803cf07ecb52b2272995a536cafc25` resolves Mathlib to `56a005855ea17e0b0958f73ec801ae140b0a1679`, agreeing with Lake and export HEAD despite `inputRev` `v4.35.0`. Inherited resolved prefixes: plausible `dfa4f381`, LeanSearchClient `d6b4c7be`, importGraph `a41f0e9a`, proofwidgets `df72b022`, aesop `4a174c49`, Qq `dce0ad79`, batteries `66e46918`, Cli `c24fe607`. Public inputs, not an authenticated challenge-first history. Original dependency bytes, checker builds, full logs and pre-backfill changes remain internal or unavailable; the historical run is not independently replayable from the extract. [Replay instructions](../proofs.md) are not evidence of clean replay or paranoid verification.

## 2. Statement audit and attempted failures

| Notation | Meaning |
|---|---|
| $S,K_R,p=(x,y),(u,v)$ | Relation, start truncation, selected and competing pairs |
| $T,\delta,R,c,r,\alpha$ | Reference length, excess, cutoff, tilt coefficient, scale, $\alpha=r-1=c\delta/R$ |
| $L,e,\Phi$ | Selected scaled norm, its unit direction, squared scaled norm along a variation |
| $X,Y,s,\xi,\eta,A,B$ | Endpoint curves, variation parameter, first and second derivatives at zero in endpoint order |
| $U,W,F,k,t,[a,b]$ | Screens, scalar primitive, derivative, flux parameter and interval |
| $n,h,m,d,P$ | Example axis, transverse unit vector, ball offset, radius, translation length |
| $q,C,\rho,D$ | Quartic scale, size, start radius, remainder radius |
| $\tau,H,\lambda,K,M,f,O$ | Time, flat translation profile, affine parameter, tangent, displacement bound, common weight, transverse transport |

The definitions through line 46 and Challenge 51–65 versus Main 106–120 compare equal as text. Challenge 66 is the statement stub. Lines 7–18 use Euclidean triples, a **closed** start cutoff and support on all of $S$. Lines 22–46 require local two-sided feasibility, first derivatives everywhere, unit speeds and derivatives of the velocities only at zero, ordinary primitive derivatives even at the interval ends, continuous $k$ there, and both endpoint orthogonalities for `TwoScreens`. There is no condition of orthogonality to $e$. The positive parameters, origin witness, inclusive tail cap and universal variation premise match §1. Existence quantifies over all qualifying interior maximizers and aligned unit directions for **each** $r>1$; the proof uses one. The conclusion gives one common selected pair and direction, one existential interval, then every ordered interval and any two screens there, including repetition.

**Selection (Main 121–169).** Compactness and the origin give $L\ge T+\delta>0$. For $c=1/2$, $e\cdot(y-x)=L+\alpha e\cdot x\ge T+\delta/2$. A dominator has at least this projection, so neither it nor the selected pair can start at or beyond the cap radius. Now $e\cdot(v-y)+r e\cdot(x-u)\le0$ by truncated maximality: two nonnegative terms vanish. In fact equality forces $v-ru=Le$ by equality in Cauchy–Schwarz, not equality of pairs. Adding $(-3n,3n)$ to the unit-ball example defeats support without changing the truncation or variation hypothesis. Opening the inner ball instead destroys attainment at $5/4$; for larger tilts any attained maximum is on the tail boundary, so hypothesis 4 does not repair noncompactness. The singleton fails only the needed existence test among hypotheses 1–4.

**Deficit (Main 48–101, 170–174).** Feasibility and continuity keep starts inside locally. At the maximum $\Phi'(0)=0$; $\Phi''(0)>0$ would force $\Phi'>0$ immediately to the right, contradicting the mean value theorem. The product rule and FTC give

$$
 \tfrac12\Phi''(0)=\alpha^2+r\|\eta-\xi\|^2+L[F(b)-F(a)]\le0,
 \qquad F(b)-F(a)=e\cdot(B-rA)=\int_a^b k.
$$

Lean uses reverse triangle rather than expanding the square. Addition proves the weak product inequality; strict negativity is arithmetic. Equality requires **each** arm to have zero second derivative of the objective and equal velocities, then stationarity forces those velocities transverse. One-sided feasibility would fail: $X=(-1+s)n$, $Y=X+2n$ at the selected unit-ball pair allow zero flux on the right. Without unit speeds take $X=sh$, $Y=qX+(C-s^4)e$ at $r=q$ in the quartic family: unequal speeds absorb the tilt and zero flux works. These are not counterexamples to the actual root.

## 3. Extremizers and tilt thresholds (analytical only)

- Translated balls maximize at the far axial point by equality in the triangle bound, with value $P+\alpha(m+d)$. Circular variations give $A=B=n/d$, hence $k=-\alpha/d$ on the unit interval. Any interior union maximum must maximize a containing branch, even at ties. The diagonal example compares $2+\alpha$ and $2\alpha$: the interior pair still qualifies at 3, not above. At $5/4$ the product is $-9/8$, not the extremal $-1/8$. At 1 strictness fails. Full-relation maximization is impossible on the unbounded diagonal tail.
- In the quartic family the compact inner branch is the entire truncation. For $r\ne q$, the radial derivative $|q-r|-4\rho^3$ gives the stated positive radius, including saturation at 1; equality aligns both summands with $e$. Even at saturation the fixed-radius circles are feasible. Their transverse velocities add to $q h+(1-q)h=h$. At $q$ only zero starts maximize, in every remainder direction. The quartic radial term has no second jet there; rotation contributes $-(1-q)^2/C$ axially. Thus with two orthogonal choices the product is exactly $-2(q-1)^2$ and the integral tends to zero from below as $C$ grows. This defeats a stronger coefficient at the selected scale or a negative integral bound depending only on the fixed parameters, not a bound with an additional common upper bound on $L$.
- For $0<c<3/4$ the crude projection beats the cap. At $3/4$ the boundary value is at most $T+\delta$; **if** a boundary maximum occurs the origin witness ties it. Every interior maximizer has strict projection $>T+(1-c)\delta$ by strict interiority, enough for global support. With $q=11/8,C=2$ the added pair $(-2n,-3n/4)$ indeed ties at 2 and creates no interior obligation. Existence, not universal interiority, survives.
- For $1/2<c\le3/4$, $P>2-c$ permits $2(2-P)/c<m<2$ and then $0<d<2-m$. The translated branch beats the origin branch by $P-2+cm/2>0$; the latter strictly beats $5/4+c$. Projection is exactly $P<3/2$. More generally for **any** $0<c\le3/4$ take $P=2-c+\varepsilon$ with $0<\varepsilon<c$, choosing $m,d$ as above. The guaranteed projection at these fixed units is an **infimum**, not an attained equality. For $c>3/4$, $2-3/(2c)>0$ and choosing $d$ below it makes the boundary strictly win. At every other scale where screens are required the same circles work. These examples distinguish the half-margin threshold from the existence threshold.

## 4. Independent calculation

Command: `node -` with this block on stdin; ran in isolated JavaScript eval, no dependencies. Exact small binary rationals, $T=\delta=1,R=2$. Jet rows give scale, norm, two-arm integral, product and half second derivative; $C=D+\rho^4$. Ball rows give coefficient, origin, translated and boundary values (last row duplicates the origin branch). These are checks, not continuum proofs or a Lean certificate. The last loop factors out $H''$, takes axis 1, and tests twice the Christoffel coefficients computed from the inverse metric and derivatives. The code's `b` there is $H'$, not an interval end. Degree at most three in the shift makes four distinct values sufficient by polynomial interpolation.

```js
{
const q=5/4;
for (const [r,rho,D] of [[q,0,2],[q,0,64],[q-1/16,1/4,2],[q+1/16,1/4,2],[q+5,1,2]]) {
  const sgn=Math.sign(q-r), x=sgn*rho, y=q*x+D, L=y-r*x;
  const w=(1-q)/D, v=q+D*w, A=rho ? -sgn/rho : 0, B=q*A-D*w*w;
  const I=2*(B-r*A), half=(v-r)**2+L*(B-r*A);
  if(v!==1 || half>0 || (half===0)!==(r===q)) throw Error('jet');
  console.log('jet',r,L,I,L*I,half);
}
for (const [c,d,m,P] of [[1/2,1/32,31/16,95/64],[5/8,1/32,31/16,95/64],[3/4,1/32,31/16,95/64],[13/16,1/8,0,2]]) {
  const f=x=>x+c*d/2;
  console.log('balls',c,f(2),f(P)+c*m/2,5/4+c);
}
console.log('tie',2, Math.abs(-3/4+2*11/8));
const ix=[0,1,2,3];
for (const b of [-1,0,1,2]) {
  const inv=[[-1,-b,0,0],[-b,1-b*b,0,0],[0,0,1,0],[0,0,0,1]];
  const dg=(a,i,j)=>a!==0 ? 0 : i+j===0 ? 2*b : i+j===1 ? -1 : 0;
  for(const a of ix) for(const i of ix) for(const j of ix) {
    const z=ix.reduce((s,l)=>s+inv[a][l]*(dg(i,l,j)+dg(j,l,i)-dg(l,i,j)),0);
    if(z!==(a===1 && i+j===0 ? -2 : 0)) throw Error('Gamma');
  }
}
console.log('connection polynomial: pass');
}
```

Observed:

```text
jet 1.25 2 -0.0625 -0.125 0
jet 1.25 64 -0.001953125 -0.125 0
jet 1.1875 2.015625 -0.5625 -1.1337890625 -0.53173828125
jet 1.3125 2.015625 -0.5625 -1.1337890625 -0.46923828125
jet 6.25 7 -10.0625 -70.4375 -7.65625
balls 0.5 2.0078125 1.9765625 1.75
balls 0.625 2.009765625 2.099609375 1.875
balls 0.75 2.01171875 2.22265625 2
balls 0.8125 2.05078125 2.05078125 2.0625
tie 2 2
connection polynomial: pass
```

## 5. Scope and remaining requests

**Flat control and cuts.** Only $\Gamma^1_{00}=-H''$ survives: the derivative can only repeat the time index in the antisymmetrization and no contracted product survives. Equivalently $\mathbf z=\mathbf x-Hn$ is a global diffeomorphism to inertial coordinates. The slab alone cuts off geodesics; extending it gives the whole complete flat spacetime. Smooth same-dimensional connected inextendibility follows because a short geodesic to an image-boundary point must stay in the image by completeness and uniqueness. The selected straight null line is achronal and affine complete there. Both restricted displacements give inertial spatial lengths one, but true endpoint speeds are 1 and 1 and the geometric difference vanishes. Restoring every causal pair permits $2n$ at every start, invalidates escape, and yields $5/2>9/4$ at the boundary without destroying projection support. This is not an escaping realization or a counterexample to the conditional argument.

**P07f-P1 — conditional calculation passes; application held.** In the full relation a pushed-up bypass extended past both cuts has strictly shorter spatial flat legs, hence strictly improves both projections. Infinite constant-speed tails prove completeness of that line only. At matched flat ends with terminal affine speed one, the first boundary pairing and stationarity determine the initial speed $r$ only with nonzero longitudinal projection. Twice varying the zero action gives terminal minus initial acceleration plus derivative square **minus** the curvature contraction with the commutator convention of [6]. Parallel classes remove longitudinal terms; tracing two transverse classes gives $2(f')^2-f^2\mathrm{Ric}(K,K)$. The pre-unit inequality, not the root's unit-speed conclusion, supplies the squared column differences and the reverse-triangle estimate. At $f=1$ the sign after division uses an **upper** bound $L\le M+\delta/2$; a finite relation-specific $M$ already follows from compact truncation and the cap. Matching, feasible null families and transport in an escaping geometry remain unconstructed. No other tilt, stability, complete-spacetime conclusion or general achronal ANEC follows from 149.

**R18a** resolved by §3's heading and tie discussion. **R18b** incorporated correctly outside the receipt. **R18b.1** resolved by the endpoint and both failures above. **R18c** resolved in the abstract: positive parameters, scaled mismatch, product, illustrative $\delta/R=1/2$, not a small-parameter assumption. **R18d** resolved: each continuous integrand is negative somewhere inside; an endpoint-zero polynomial with nonzero derivative at the chosen point changes that value. **R18d.1** resolved: scalar addition is not a trace; flat competition is restricted. **P07f-P2** resolved: numerical abstract, notation and numbered references. No new blocking objection to §§1–3.

**R2/S10b, R3, R5.** No species counts (under either convention), state, counterterm scheme, gravitational or Planck conversion, or minimum effective coupling is defined. With length parameters $F,k$ scale as inverse length and inverse length squared. Stretching the affine interpolation makes amplitude arbitrarily small and derivatives zero together; adding an endpoint-zero sine of frequency $2\pi j$ on $[0,1]$ with coefficient $\varepsilon/(2\pi j)$ keeps the change in $k$ bounded by $\varepsilon$ while its derivative grows. This is no physical slow-variation test. Flat curvature and all derivatives vanish simultaneously; relative tests dividing by zero are undefined.

| Object | NEC | WEC | DEC | SEC |
|---|---|---|---|---|
| Scalar endpoints and fluxes | undefined | undefined | undefined | undefined |
| Flat Einstein tensor | saturated | saturated | saturated | saturated |
| Flat vacuum zero total stress | saturated | saturated | saturated | saturated |
| Unspecified model tensor | unknown | unknown | unknown | unknown |
| Einstein minus model in matched units (residual, not realized matter) | unknown | unknown | unknown | unknown |
| Total stress of a proposed escaping geometry | unknown | unknown | unknown | unknown |

**R18M4.1 — nonblocking qualification for any application.** Read §4's positive coupling as a constant in the signed null Einstein equation if transferring the sign to the **unweighted** total stress integral. Positivity of a variable factor alone does not suffice: on equal intervals stress values $-1,2$ with factors $3,1$ give negative weighted and positive unweighted sums. No such transfer is made here.

- **R4, R6:** domain and extension analogues tested above; no residual FRW extension, spherical cut or full-sphere claim applies. **R7/S10a:** keep as a helper, not a separate cosmology classification. **R9/S10c:** mathematical lemma, no propulsion or reproducible-pipeline claim; P05 separate. **S10d, S10e:** actual hypotheses distinguished; notation and numbered comparisons present.
- **S01–05, S08:** sibling invariant, field, ODE, FRW and stationary-shift requests inapplicable; no sibling closure. **S11a, S11b** and their historical refinements: anomaly cosmology, order reduction and Jordan-frame originals not relied upon and unchecked here. Primary comparisons actually used are below.
- **R1/S12b partial:** source comparison, chronology and flat reduction supplied; no clean replay or authenticated earlier history. **S12a partial:** this is the correctness half; require separate physical-relevance assessment with its own calculation on this exact hash. **R8/S12c open:** preserve individual holds and require an independent human QFT-on-curved-spacetime specialist before submission.
- S10.1–10 respectively: R3; S10a; R9; R1/S12b; S12a–c/R8; R2; S10d; S10e; S11a–b; S10c.

## 6. Primary texts checked (manuscript numbering)

[1] [Crandall–Ishii–Lions, §3 p. 17 before (3.9)](https://arxiv.org/pdf/math/9207212): identity diagonal and negative identity off-diagonal at unit coefficient, evaluated on $(r\xi,\eta)$. No viscosity theorem or priority inference needed.

[2] [Olum, pp. 4–6, Condition 1(i–ii), (3)–(8)](https://arxiv.org/pdf/gr-qc/9805003): geodesically generated surfaces, causal isolation, genericity, negative Ricci term and opposing expansion signs. Projection support allows ties.

[3] [Gao–Wald, (2), (9), Theorem 1 p. 6, (16)–(17), Theorem 2 pp. 12–13](https://arxiv.org/pdf/gr-qc/0007021): null convergence and genericity (p. 4 image confirms **nonzero** in (9)); null completeness and both events outside the larger compact set in the first. The second uses smooth conformal embedding, timelike boundary, strong causality and compact diamonds in the completion, with relative boundary of the interior-reachable set. Neither is the two-cut result.

[4] [Graham–Olum, §I Condition 1, §IV.1 Theorem 1 and example, §IV.4 final paragraphs](https://arxiv.org/html/0705.3193v2): conjectural self-consistent complete achronal ANEC, simple connectedness, asymptotic flatness, global hyperbolicity and genericity; homotopy can conceal a bypass. Partial integrals differ.

[5] [Fewster–Kontou, end §1 and §2.2 (18)–(22)](https://arxiv.org/html/1907.13604v1#S2.SS2): time positive, Einstein equation with $-8\pi$, affine normal geodesic, fixed final point, parallel transverse sum and weights one to zero. Their negative derivative-square term is not the sign convention of §4.

[6] [Piccione–Tausk, §2 pp. 3, 9–10, (1), (11), Theorem 2.7](https://arxiv.org/pdf/math/9905136): commutator minus bracket; exchanging curvature arguments explains the sign. Initial minus and final plus shape terms, normal endpoints, terminal tangent coverage by initial Jacobi fields and variation space containing the relevant Jacobi subspace. No moving-cut realization provided by this index decomposition.
