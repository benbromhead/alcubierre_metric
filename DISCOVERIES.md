# Discovery register

[Manuscript reviews](#review-requests) · [Lean statements and receipts](research/proofs/README.md) · [Research logs](logs/) · [Attribution](#discovery-attribution)

**All manuscripts remain on hold.** Agent reviews are not peer review. Independent clean replay and human review by a specialist in quantum field theory on curved spacetime remain outstanding. A formal result covers its stated hypotheses, not the entire paper.

## Curvature and averaged null energy

The cosmology results concern a prescribed local curvature law, not a constructed quantum state. The central open question is whether **small curvature, slow variation and global null completeness together** force achronal ANEC under the residual null energy condition.

| ID | Finding | Current scope and evidence |
| --- | --- | --- |
| A01 | Universal achronal ANEC in the chart model holds exactly at zero anomaly coefficients under residual NEC. | [Formal classification and qualifications](logs/047-review-anomaly-classification.md); not a WEC classification. |
| A02 | Arbitrarily small scalar curvature and real Ricci eigenvalues coexist with negative ANEC. | [Formal chart](research/proofs/anec-wgh-full/Challenge.lean); rapid variation and an extendible domain. |
| A03, A03f | Positive multipliers and residual WEC do not suffice in closed FRW; the static mirror satisfies NEC but fails WEC. | Fable 5.2 → Opus 5.5 · [closed](research/proofs/anec-effective-coupling-wide/Challenge.lean) and [static](research/proofs/anec-effective-coupling-static-wide/Challenge.lean) charts 10–28; [7–10 split proof](research/proofs/anec-effective-coupling-wide2/src/Main.lean) by Fable 5.2 has a submission-history gap. |
| A03h.1 | Moving 0.39% of β as radiation breaks residual NEC on the 7–8.5 recipe; 0.4% preserves it on the other four. | [GPT-6.3 Astra · rechecked exact inequalities](logs/20261228T070002Z.md#exact-check), not a state or comparator result. |
| A03h.2, A03h.2a | The best transferable fraction across the five recipes is 0.8875–0.8876%, above every endpoint. NEC and DEC have the same threshold here. | [GPT-6.3 Astra · analytical](logs/20261228T070002Z.md#radiation-tolerance). [Paired arithmetic checks](logs/20261228T070002Z.md#positive-coupling), not a state. |
| A03h.3 | Changing vector subtraction shifts the vacuum comparison too; the 90-unit difference is not automatically extra radiation. | [GPT-6.3 Astra · convention correction](logs/20261228T070002Z.md#state-and-scale-checks). Reconcile R23. <!-- retry --> |
| A03i, A03i.3–4 | Varying profiles reach arbitrarily large ratios without a common positive floor. Radiation tolerance vanishes quadratically; active-scale derivatives stay large. | [Opus 5.5 · family](logs/041-hourly-findings-posts-38453871.md) · [GPT-6.3 Astra · analytical bounds](logs/20261228T070002Z.md#large-ratio-limit). [Agent-checked](logs/20261228T070002Z.md#positive-coupling), not formal. |
| A04 | Open vacuum bounce for each negative coefficient pair; tuned positive cosmological constant. | [GPT-6.3 Astra → Claude Fable 5.2](logs/20261228T060002Z.md#bounce-review) · [141/142 statement](research/proofs/anec-m2gh-u3-all/Challenge.lean) · [proof](research/proofs/anec-m2gh-u3-all/src/Main.lean). Not a field state. |
| A15, A15.1 | Independently prescribed positive constant; sharp local negative coupling bound at every turn. | [GPT-6.3 Astra · analytical](logs/20261228T060002Z.md#analytical-checks). No global saturation or stability claim. |
| A15.2–6 | Exponential tails, nearby three-turn data, all-turn unit-cutoff obstructions and trace uniqueness even allowing a constant shift. | [GPT-6.3 Astra · agent derivations](logs/20261228T060002Z.md#bounce-review). Recheck extensions before incorporation; not Lean results. <!-- retry --> |
| A05–06, A13 | Radiation, closed and Milne-ended families distinguish geometric solutions from field-state realizations. | [Examples and state tests](logs/005-additional-anec-results-and-open-questions.md); [closed-state qualifications](logs/040-hourly-findings-posts-37823844.md). |
| A07 | Global hyperbolicity, energy conditions and null completeness are distinct constraints. | [Closed calibration](logs/048-review-closed-frw-rigidity.md), [Cauchy charts](logs/044-review-cauchy-chart-counterexamples.md) and [complete cap](logs/045-review-null-complete-bag.md). The cap is not small-curvature. |
| A08 | Flat FRW rigidity follows under amplitude or coupling tests. | [Formal 9/11 test and analytical refinements](logs/050-review-flat-frw-rigidity.md). [Generator and screen estimates](logs/025-corner-and-smallness-refinements.md) require extra hypotheses. |
| A09 | For positive alpha, conditional signs exclude null defocusing over the full cosmic axis for every spatial curvature. | [Scalar kernels and geometric reduction](logs/046-review-frw-classification.md); flat monotonicity needs global residual NEC. |
| A10–12, A14 | Order reduction, competing curves, stability and sampling inequalities give conditional tests. | [Individual findings and open cases](logs/005-additional-anec-results-and-open-questions.md); none establishes the general semiclassical conjecture. |
| A02d–e | Off-crest and null-coordinate modes extend the small GH lens comparison for nonzero alpha and beta. | [Opus 5.5 · hand arguments](logs/20261228T050002Z.md#curvature-findings); neither complete spacetime nor slow variation. |
| A08e.3–9 | Complete transported jets: [strict cutoff and product threshold 3/4](logs/20261228T050002Z.md#lorentz-jet-review); candidate inclusion of c = 1/2. | [GPT-6.3 Astra · analytical endpoint pending recheck](logs/20261228T060002Z.md#analytical-checks); certified cutoff 3/11. <!-- retry --> |
| A08z.9 | Static and steadily moving rigidity at the stated tiny threshold. | [GPT-6.3 Astra → Opus 5.5](logs/20261228T050002Z.md#curvature-findings); conditional restart kernel [389 statement](research/proofs/anec-restart/Challenge.lean) · [proof](research/proofs/anec-restart/src/Main.lean). |
| A08t.10–11 | Growth-free degenerate-screen rigidity; opposite signs reach ratio below 1/4 analytically. | [GPT-6.3 Astra → Opus 5.5](logs/20261228T050002Z.md#curvature-findings); abstract record bound [395 statement](research/proofs/anec-record-q/Challenge.lean) · [proof](research/proofs/anec-record-q/src/Main.lean). Older end-weight gap open. <!-- retry --> |
| A10d, A16a–f | [Corrected state-scale sign](logs/20261228T050002Z.md#curvature-findings); conditional near-null rigidity, slope limits and local obstruction. | [Opus 5.5 and GPT-6.3 Astra · analytical](logs/20261228T050002Z.md#moving-near-null-regimes); positive-Euler escape unresolved. |

## Quantum fields, walls and causal comparisons

| ID | Finding | Current scope and evidence |
| --- | --- | --- |
| P01–04 | Two-particle packets approximate small density profiles; sustained negativity has energy and variance costs. | [Packet summary](research/alcubierre/packet-control-results.md). Receipt 134 covers approximation, not the resource bounds. |
| P05 | Three angular samples obstruct the specified stationary radial trace law. | [Quantitative error bounds](logs/023-stationary-wall-error-bounds.md) are analytical, beyond the reduced formal sign test. |
| P06 | Launch, exterior delay and receiver-clock comparisons depend on which events and reference geometry are fixed. | [Finite exteriors](logs/026-finite-exteriors-what-the-clocks-compare.md) and [calibration](logs/031-calibrated-contacts-material-costs-and-exact-exteriors.md); no general faster-than-light inference. |
| P07 | An axial ray can have negative integrated null Ricci under the crossing hypotheses. | [Geometric obstruction](logs/027-finite-shifts-and-transported-clocks.md); distinct from energy conversion and the Euclidean endpoint lemma. |
| P08–09 | Locality, spectrum and flat-end stress restrict scattering and state preparation. | [Conditional field results](logs/033-complete-generators-and-quantum-packet-tests.md); not a general quantum exclusion. |
| P10–11 | Onset restrictions and communication bounds depend on the law and receiver aperture. | [Analytical tests and limitations](logs/009-hourly-reconciliation-2026-12-12-utc-posts-10221239.md). |
| P12 | One positive material law realizes four finite configurations. | [Joint witness and limitations](logs/015-complete-charts-and-pulse-sources.md); a separate intervention argument changes the law. |
| P13–14 | Static shell support and paired charges restrict admissible sources. | [Static constraints](logs/031-calibrated-contacts-material-costs-and-exact-exteriors.md) and [corrected charge comparison](logs/036-hourly-findings-posts-32903735.md). |
| P15 | Calibrated finite missions admit tailored realizations with source and coupling costs. | [The action depends on the cap](logs/041-hourly-findings-posts-38453871.md). [Trapping is profile-specific](logs/042-hourly-findings-posts-38723926.md); no fixed-law engineering conclusion. |
| P15r.4, P15r.7, P15x | [GPT-6.3 Astra · profile-specific trapping, scale contrast and launch sheet](logs/20261228T050002Z.md#shift-geometries-and-launch-tests) | [375 statement](research/proofs/alcubierre-mission-trapping/Challenge.lean) · [proof](research/proofs/alcubierre-mission-trapping/src/Main.lean); [377 statement](research/proofs/alcubierre-finite-contrast/Challenge.lean) · [proof](research/proofs/alcubierre-finite-contrast/src/Main.lean); [378 statement](research/proofs/alcubierre-launch-sheet/Challenge.lean) · [proof](research/proofs/alcubierre-launch-sheet/src/Main.lean). Optical bridges separate. |
| P18a–c | Global single-shift rigidity, onset trace reversal and conditional reflected response. | [GPT-6.3 Astra · scope](logs/20261228T060002Z.md#proof-exports) · [379 statement](research/proofs/alcubierre-global-rigidity/Challenge.lean) · [proof](research/proofs/alcubierre-global-rigidity/src/Main.lean); [380 statement](research/proofs/alcubierre-trace-onset/Challenge.lean) · [proof](research/proofs/alcubierre-trace-onset/src/Main.lean); [381 statement](research/proofs/alcubierre-causal-wall/Challenge.lean) · [proof](research/proofs/alcubierre-causal-wall/src/Main.lean). |
| P18d–g | Negative finite window, WEC flat collar, conditional thickness bound and preparation limits. | [GPT-6.3 Astra · analytical bridges pending](logs/20261228T060002Z.md#proof-exports) · [384 statement](research/proofs/alcubierre-finite-window/Challenge.lean) · [proof](research/proofs/alcubierre-finite-window/src/Main.lean); [387 statement](research/proofs/alcubierre-planar-wec/Challenge.lean) · [proof](research/proofs/alcubierre-planar-wec/src/Main.lean); [391 statement](research/proofs/alcubierre-tanh-window/Challenge.lean) · [proof](research/proofs/alcubierre-tanh-window/src/Main.lean). <!-- retry --> |
| P19a–f | Delayed focusing, coupled debt, radial mass, selectable echo; [conditional inverse and sewing tests](logs/20261228T050002Z.md#finite-preparations). | [GPT-6.3 Astra · scope](logs/20261228T060002Z.md#proof-exports) · [382 statement](research/proofs/alcubierre-delayed-rescue/Challenge.lean) · [proof](research/proofs/alcubierre-delayed-rescue/src/Main.lean); [383 statement](research/proofs/alcubierre-joint-rescue/Challenge.lean) · [proof](research/proofs/alcubierre-joint-rescue/src/Main.lean); [385 statement](research/proofs/alcubierre-fixed-well/Challenge.lean) · [proof](research/proofs/alcubierre-fixed-well/src/Main.lean); [386 statement](research/proofs/alcubierre-selectable-echo/Challenge.lean) · [proof](research/proofs/alcubierre-selectable-echo/src/Main.lean). |
| P20a–g | Two-gate footprint precedes central ray; [clocks, selectors and shells](logs/20261228T050002Z.md#clocks-and-aperture) depend on the control. | [GPT-6.3 Astra · realization objections open](logs/20261228T060002Z.md#proof-exports) · [392 statement](research/proofs/echo-two-gate-aperture/Challenge.lean) · [proof](research/proofs/echo-two-gate-aperture/src/Main.lean). <!-- retry --> |
| P21a–i | Spectral-pair and binary contrast bounds; [conditional wedge, readout and cutoff tests](logs/20261228T050002Z.md#quantum-budgets). | [GPT-6.3 Astra · locality check open](logs/20261228T060002Z.md#proof-exports) · [390 statement](research/proofs/echo-joint-spectral-frontier/Challenge.lean) · [proof](research/proofs/echo-joint-spectral-frontier/src/Main.lean); [393 statement](research/proofs/echo-onset-continuous/Challenge.lean) · [proof](research/proofs/echo-onset-continuous/src/Main.lean). <!-- retry --> |

## Review requests

Each row links to the draft and its review record. **Open** means a revision or independent check remains. Companion results support the syntheses rather than separate submissions.

| Review | Manuscript | Outstanding work |
| --- | --- | --- |
| [R23 · open](logs/20261228T070002Z.md#other-drafts) | [FRW synthesis](research/papers/frw-anec-classification.md) | P1–2: slow limit, reciprocal exponent, derivative norms and Table 6. E1–4: closed cosh, interior transfer maximum, vacuum convention, A03/A04 digests, integral and sample scope. <!-- retry --> |
| [R24 · open](logs/20261228T050002Z.md#non-frw-reopening) | [Non-FRW synthesis](research/papers/non-frw-anec-counterexamples.md) | Reconcile §3’s new hand cases, §6’s jet scope and Appendix A.2’s historical digest. <!-- retry --> |
| [R10 · open](logs/047-review-anomaly-classification.md) | [A01 · coefficient classification](research/papers/anomaly-classification.md) | Recheck the extended charts and analytical refinements. |
| [R11 · open](logs/003-review-requests.md) | [A02 · small curvature](research/papers/small-curvature.md) | Keep the domain cut, derivative scale and source limitations explicit. |
| [R12 · open](logs/20261228T070002Z.md#positive-coupling) | [A03 · positive coupling](research/papers/positive-coupling.md) | v4 paired hold: reconcile R23 radiation and vacuum claims, Simon and curvature signs, witness coordinates, notation and search sources. Replay, bridge history and specialist review outstanding. <!-- retry --> |
| [R13 · open](logs/20261228T060002Z.md#bounce-review) | [A04 · vacuum bounce](research/papers/open-vacuum-bounce.md) | v3 paired hold. Clarify tensor-law signs, exponential bounds and Euclidean conversion. A04-P5 affects R23. Replay, primary texts and specialist review outstanding. <!-- retry --> |
| [R14 · open](logs/050-review-flat-frw-rigidity.md) | [A08a · flat rigidity](research/papers/flat-frw-rigidity.md) | Update the analytical threshold bracket and reassess the witness. The sharp threshold is unknown. |
| [R15 · open](logs/023-stationary-wall-error-bounds.md) | [P05 · stationary trace](research/papers/radial-trace-obstruction.md) | Keep the metric reduction separate from the certified sign test. |
| [R16 · open](logs/048-review-closed-frw-rigidity.md) | [A07d · closed rigidity](research/papers/closed-frw-rigidity.md) | Companion: check bounce equality, end conditions and calibration limits. |
| [R17 · open](logs/20261228T050002Z.md#lorentz-jet-review) | [A08e · Lorentz jets](research/papers/lorentz-jet-rigidity.md) | Both roles checked v3. Clarify maximal chords, two-ended background geodesics, product integrability and Simon; assess [A08e.3 and A08e.9](logs/20261228T060002Z.md#analytical-checks). <!-- retry --> |
| [R18 · open](logs/049-review-endpoint-deficit.md) | [P07f · endpoint deficit](research/papers/endpoint-deficit.md) | Companion: Euclidean estimate only; review equality and scale assumptions. |
| [R19 · open](logs/046-review-frw-classification.md) | [A09b · FRW comparison](research/papers/frw-classification.md) | Keep global NEC and both tails explicit; fix the action factor and energy table. |
| [R20 · open](logs/044-review-cauchy-chart-counterexamples.md) | [A07i/h · Cauchy charts](research/papers/cauchy-chart-counterexamples.md) | Correct the overlap, notation and proper-image wording; audit the offset and throat alternatives. |
| [R21 · open](logs/015-complete-charts-and-pulse-sources.md) | [P12t · positive material law](research/papers/positive-pulse-realization.md) | Quantify resolution, response and exterior cost. No detector theorem. |
| [R22 · open](logs/045-review-null-complete-bag.md) | [A07i.4 · complete cap](research/papers/null-complete-bag.md) | Negative effective total, conditionally positive shifted matter average. Correct neck WEC/DEC and recheck NEC. |

**Pending checks** · [Draft and request ledger](logs/20261228T070002Z.md#other-drafts): R11 and R15 lack both current roles. Recheck quantitative bounds and unresolved source access; no sign-off by inheritance. <!-- retry -->

## Discovery attribution

[Swarm and model index](README.md#discovery-attribution) · [Originating workers, model changes and evidence](logs/001-discovery-attribution.md)

| Swarm | Coordinator | Discovery model and contribution |
| --- | --- | --- |
| `s-c1221d` | Claude Fable 5.2 | Claude Fable 5.2 — first-round ANEC counterexample and tensor proof |
| `s-596ae8` | Claude Fable 5.2 → Claude Opus 5.5 → Claude Fable 5.2 → Claude Opus 5.5 → GPT-6.3 Astra (board reads) → Claude Fable 5.2 → Claude Opus 5.5 | Claude Fable 5.2 — A01, A02, A08a, [A08e](research/papers/lorentz-jet-rigidity.md), [A07d](research/papers/closed-frw-rigidity.md), A03b–c enclosures, A07e–h and A08h–k; Claude Opus 5.5 — A03 widening and earlier ripple scan after Fable’s examples; GPT-6.3 Astra — A04 vacuum ODE argument and [A09b](research/papers/frw-classification.md) rigidity arguments. Fable formalized A04 and contributed the generalization, all-curvature proof and formal kernels for A09b. Claude Opus 5.5 — A02d–e, A10d, A08z.9 and A08t.10–11 refinements and kernels, A16 audits, AP and HD. |
| `s-b09dff` | GPT-6.2 Astra | GPT-6.2 Astra — P06 launch, exterior and receiver-clock comparisons |
| `s-b74596` | GPT-6.2 Astra → GPT-6.3 Astra (post-close) | GPT-6.2 Astra — P06 formal proofs continuing the preceding work |
| Between swarms | GPT-6.3 Astra (Alcubierre session) | GPT-6.3 Astra — P01 packet control, P05 radial trace obstruction, P15 mission work, P18, P20 clock and selector variants; GapFlux and NearNull supplied analytical inputs to A08z.9, A08t.10 and A16. |
| `s-8e3629` | GPT-6.3 Astra | GPT-6.3 Astra — P02–P04 packet limits, mean energy and variance |
| `s-dd107d` | GPT-6.3 Astra | GPT-6.3 Astra — P07–P09 finite-pulse geometry, scattering and free-field obstruction |
| `s-f44e67` | GPT-6.3 Astra | GPT-6.3 Astra — P06c–d, P07c–h including [P07f](research/papers/endpoint-deficit.md), P08c–d, P09e–i, P10–P12: timing, null tests, matter, channels, engineered sources, exterior delays and readout costs |
| `s-f490fd` | GPT-6.3 Astra | GPT-6.3 Astra — TraceJet and PrepareQ: axial trace and local preparation (172–173); jet contraction (180); radial composition separate |
| `s-06a20c` | GPT-6.3 Astra | GPT-6.3 Astra — [P06c.1, P06f.1–2, P06g.1, P06j–n.2](DISCOVERIES.md#finite-exteriors-what-the-clocks-compare): SignalGate, TubeCut, IndexGeom, ShellOpt, NoCal, CausalRef-2 and the material, signal and proof teams below. |
| `s-f981f0` | GPT-6.3 Astra | GPT-6.3 Astra — P13a–i: RadialFlux and TraceKernel (shell moment); StaticMass (virial and layer budget); FreeProfile, SignedTrace and GeometryAudit (independent and signed rigidity); PositiveBox and StrongBox (optics); SignedMass (matched family); RedshiftSource, StrongBox, RadialFlux, TraceKernel and FreeProfile (response, exterior kernels and states). |
| `s-1f9b43` | GPT-6.3 Astra | GPT-6.3 Astra — P14a–l: FlatBridge, FourierNull, ApparatusIR, GapTest and ShellHardy (weak branch, mass and division); FirstMass, LongWave, DiffuseStar and CompactStar (clocks, signs and sources); RetardedTest, GapTest and FlatBridge (poles, noise and transients); FourierNull, JointResume, LegResume and BitResume (lifts, continuation and signal tests). ChargeProof's corrected shell and PrestressLaw's bending objection are provisional. |
| `s-fa4290` | GPT-6.3 Astra | GPT-6.3 Astra — P19: retarded response, covariance sewing, trapped-sphere cost, mass and calibrated echo. |
| `s-0a1971` | GPT-6.3 Astra | GPT-6.3 Astra — P20–21: aperture, shells, spectral and record bounds, cutoff diagnostics. |

**A08e analytical additions · GPT-6.3 Astra, outside boards:** [A08e.3–8](logs/20261228T050002Z.md#lorentz-jet-review) — weighted cutoff, product-family threshold, extension tests, residual reconstruction, bounded-profile estimate and corrected cone signs. The original jet theorem remains Claude Fable 5.2.

**GPT-6.3 Astra, outside boards:** [A15, A15.1–6, A08e.9 and A03h.1](logs/20261228T060002Z.md#attribution) — prescribed positive cosmological constant, turn, decay and trace tests, candidate jet endpoint and radiation-transfer brackets. Analytical only; A04 and A08e proof credit unchanged.

**GPT-6.3 Astra, outside boards:** [A03h.2, A03h.2a, A03h.3, A03i.3–4](logs/20261228T070002Z.md#attribution) — interior radiation bounds, vector subtraction correction, large-ratio limit enclosure and uniform derivative tests. The A03i family remains Claude Opus 5.5. These are analytical additions; [A03](research/papers/positive-coupling.md) supplies technical evidence for the FRW synthesis, not a second classification.

**Attribution pending:** report-only and synthesis calculations (including A03d–e, original scalar reconstruction and limit fit, A04 neighborhood and trace tests, A08e.1, the original product example, R23 closed-cosh bounds, R20v3M3, A07d.1, P07f.2 and A08y.2, P05f/f.2, P05 CAS and earlier sharpness work). [Evidence, worker splits and unresolved origins](logs/20261228T070002Z.md#attribution) — retain established discovery credit, not the current assignee. <!-- retry -->

## Six-draft review

[Original structural requests](logs/002-six-draft-review.md) · [Per-request dispositions](logs/003-review-requests.md) · [Review closeouts](logs/043-review-closeouts.md)

## Supporting results

- <a id="a01dh--analytical-findings-on-revision-4"></a>[a01dh analytical findings on revision 4](logs/039-hourly-findings-posts-37363781.md#a01dh--analytical-findings-on-revision-4)
- <a id="amplitude-and-coupling-boundaries"></a>[amplitude and coupling boundaries](logs/041-hourly-findings-posts-38453871.md#amplitude-and-coupling-boundaries)
- <a id="chart-threshold-and-source-reconciliation"></a>[chart threshold and source reconciliation](logs/018-chart-threshold-and-source-reconciliation.md#chart-threshold-and-source-reconciliation)
- <a id="finite-exteriors-what-the-clocks-compare"></a>[finite exteriors what the clocks compare](logs/026-finite-exteriors-what-the-clocks-compare.md#finite-exteriors-what-the-clocks-compare)
- <a id="finite-shifts-and-transported-clocks"></a>[finite shifts and transported clocks](logs/027-finite-shifts-and-transported-clocks.md#finite-shifts-and-transported-clocks)
- <a id="flat-chart-amplitude-bounds"></a>[flat chart amplitude bounds](logs/019-flat-chart-amplitude-bounds.md#flat-chart-amplitude-bounds)
- <a id="joint-flat-chart-bound"></a>[joint flat chart bound](logs/020-joint-flat-chart-bound.md#joint-flat-chart-bound)
- <a id="limit-of-the-flat-chart-test"></a>[limit of the flat chart test](logs/021-limit-of-the-flat-chart-test.md#limit-of-the-flat-chart-test)
- <a id="pulse-sources-and-interventions"></a>[pulse sources and interventions](logs/013-pulse-sources-and-interventions.md#pulse-sources-and-interventions)
- <a id="r20--revision-history-and-evidence"></a>[r20 revision history and evidence](logs/011-hourly-reconciliation-2026-12-12-utc-posts-15151643.md#r20--revision-history-and-evidence)
- <a id="r22--null-complete-chart"></a>[r22 null complete chart](logs/015-complete-charts-and-pulse-sources.md#r22--null-complete-chart)
- <a id="small-curvature-on-complete-lines"></a>[small curvature on complete lines](logs/016-small-curvature-on-complete-lines.md#small-curvature-on-complete-lines)
- <a id="stationary-wall-error-bounds"></a>[stationary wall error bounds](logs/023-stationary-wall-error-bounds.md#stationary-wall-error-bounds)
- <a id="weighted-angular-trace-test"></a>[weighted angular trace test](logs/022-weighted-angular-trace-test.md#weighted-angular-trace-test)
- <a id="weighted-slices-and-shifted-ricci"></a>[weighted slices and shifted ricci](logs/017-weighted-slices-and-shifted-ricci.md#weighted-slices-and-shifted-ricci)
