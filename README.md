# exotic_matter

**Research drafts, not peer-reviewed publications.** The referee reports are by AI agents in the same
research pipeline. No human specialist review is recorded. See the [open review requests](DISCOVERIES.md#review-requests).

**[Lean proofs and verification receipts](research/proofs/README.md)** · [How to replay a proof](research/proofs.md)

Start with `Challenge.lean` to see exactly what was claimed, then `src/Main.lean` for the proof.
For example, see the anomaly classification [statement](research/proofs/anec-m2-iff/Challenge.lean)
and [proof](research/proofs/anec-m2-iff/src/Main.lean), or the small-curvature
[statement](research/proofs/anec-wgh-full/Challenge.lean) and
[proof](research/proofs/anec-wgh-full/src/Main.lean). The receipts record local checks,
not independent reproduction of the papers.

Two separate questions motivate this repository. The cosmology papers study the averaged null energy
condition (ANEC) in a local conformal-anomaly model. They do not analyze an Alcubierre metric.
The second line of work studies [Alcubierre geometries](https://arxiv.org/abs/gr-qc/0009013),
quantum energy inequalities and causal comparisons.

See the [discovery index](DISCOVERIES.md) and [detailed research logs](logs/) before citing
anything here. A checked lemma does not certify its physical interpretation, and none of this is a construction
of a warp drive or of a faster-than-light signal.

## What this work adds

A light ray can encounter negative energy locally. The **achronal averaged null energy condition**
(ANEC) asks whether the integral along a complete null geodesic is nevertheless nonnegative when
no two points on it can be joined by a timelike curve. The cosmology papers ask a more specific
question: **if the stress left after subtracting a prescribed curvature contribution obeys the
pointwise null energy condition, what forces the total stress to obey achronal ANEC?**

Two lines of work motivate that question:

- **Quantum fields and backreaction.** [Urban–Olum](https://arxiv.org/abs/0910.5925) exhibit violations
  on prescribed backgrounds. [Flanagan–Wald](https://arxiv.org/abs/gr-qc/9602052) study perturbative
  backreaction, [Graham–Olum](https://arxiv.org/abs/0705.3193) formulate a self-consistent achronal
  ANEC conjecture, and [Kontou–Olum](https://arxiv.org/abs/1507.00297) prove a restriction under
  specific field and geometric hypotheses. These are different tests of what a quantum state can source.
- **Cosmological dynamics and geometry.** Anomaly cosmology, from Starobinsky, Fischetti–Hartle–Hu
  and Anderson to Hawking–Hertog–Reall and [Cesar e Silva–Shapiro](https://arxiv.org/abs/2402.18785),
  studies how curvature corrections affect expansion and bounces. [Burwig–Easson](https://arxiv.org/abs/2605.18965)
  constrain the total null average through the expansion history. Geometric splitting results by
  Galloway, Case and Woolgar–Wylie give rigidity under curvature or weighted curvature hypotheses.
  The [FRW synthesis](research/papers/frw-classification.md) compares those hypotheses with a sign
  condition on the **residual** tensor $D=G-T^Q$.

### Why two curvature terms matter

In a Friedmann–Robertson–Walker (FRW) universe with scale factor $a$, expansion rate $H=\dot a/a$
and spatial curvature parameter $k$, the two coefficients in the null equation are

$$
f=1-\frac{\alpha R}{3},\qquad F=f-2\beta\left(H^2+\frac{k}{a^2}\right).
$$

The scalar weight $f$ controls the derivative term, while $F$ multiplies null Ricci curvature.
They coincide when $\beta=0$. With both curvature tensors active they generally differ, so a
splitting argument using a single scalar weight does not directly give the desired result.

- [A08a](research/papers/flat-frw-rigidity.md) uses a cubic correction to a Riccati identity to
  force a constant scale factor under either of two flat-universe tests.
- [A09b, Part I](research/papers/frw-classification.md) treats **every spatial curvature** for
  $\alpha>0$. If $F>0$ and residual null energy is nonnegative wherever null convergence would
  fail, that failure would force blowup in finite cosmic time. A solution defined for all cosmic
  time therefore has pointwise null convergence, a stronger conclusion than an averaged sign.
- For closed universes, [A07d](research/papers/closed-frw-rigidity.md) gives a quartic integral
  test. The [A03 bounces](research/papers/positive-coupling.md) show that even $f>F>0$ and the
  residual weak energy condition do not suffice in general. Equation (7) of A09b quantifies how
  far those examples cross the test's threshold; it does not establish a universal sharp cutoff.

### What changes without homogeneity

[A02](research/papers/small-curvature.md) makes scalar curvature and all real Ricci eigenvalues
arbitrarily small in coefficient units. Its residual even satisfies the dominant energy condition
on the Cauchy chart, by a separate analytical calculation. But the variation remains rapid, and
the natural extension violates the residual null energy condition. [R22](research/papers/null-complete-bag.md)
instead makes **every null geodesic complete** on a single chart covering $\mathbb R^4$, with
residual weak energy and an exactly flat exterior. Its neck has large curvature in coefficient units.
Both examples have a negative total average on a complete achronal null line.

**Open question:** With residual null energy nonnegative, do small curvature amplitude, slow
variation on the coefficient scales and global null completeness **together** force achronal ANEC?

### What the formal proofs establish

The [Lean archive](research/proofs/README.md) lets readers distinguish four-dimensional chart
theorems from proofs of reduced equations. For example, the [classification](research/proofs/anec-m2-iff/Challenge.lean)
and [small-amplitude counterexample](research/proofs/anec-wgh-full/Challenge.lean) connect explicit
metric and curvature definitions to stress tensors, null geodesics and their affine integrals.
The [closed-bounce proof](research/proofs/anec-effective-coupling-wide/src/Main.lean) checks the
four-dimensional construction. The [draft's additional diagnostics](research/papers/positive-coupling.md)
use exact rational Bernstein bounds over intervals rather than sampled values; those extra bounds
are analytical, not part of the Lean certificate. The
[FRW kernels](research/proofs/anec-frw-rigidity-kernels/Challenge.lean) start from scalar hypotheses;
the geometric reduction and additional estimates in the draft need separate scrutiny.

These are results about a prescribed, unreduced fourth-order curvature law. They neither construct
a Hadamard quantum state nor establish a violation in an order-reduced effective field theory.
Independent external Lean replay and human specialist review in quantum field theory on curved
spacetime remain open.

## Questions

1. **Semiclassical ANEC.** With a conformal-anomaly stress term $T^Q=-(\alpha/6){}^{(1)}H-\beta{}^{(3)}H$ added
   to a residual tensor $G-T^Q$, which coefficient signs allow achronal ANEC violation on conformally flat and FRW
   backgrounds? Under what extra conditions (small curvature, positive effective coupling, global hyperbolicity,
   WEC) does that still hold?
2. **Alcubierre wall sources.** Can a local trace equation hold on every sphere of a stationary radial Alcubierre
   wall? Can quantum states produce the wall's required negative energy profile?
3. **Resource cost.** How much energy, energy variance or duration does sustained negative energy density cost?
4. **Finite pulses and clocks.** Can a compact, nonnegative shift pulse or a static shell advance a signal or a
   receiver clock in a way that can actually be observed? Does a free quantum field allow it at both flat ends?

## Main results

Units are $8\pi G=1$. Every result applies only to the model and hypotheses stated in its draft. None has undergone independent external clean replay (R1) or human specialist review in quantum field theory on curved spacetime (R8).

### Track A — Conformal-anomaly FRW & warped-product rigidity / classification

| Manuscript | Scope & unified constituents | Status & verification tiers |
| --- | --- | --- |
| **[Paper 1: FRW & Warped-Product Classification](research/papers/frw-anec-classification.md)** | Unified rigidity-versus-violation classification on FRW and warped-product geometries ($G=D+T^Q[\alpha,\beta;g]$) via one signed reduction and phase diagram: unrestricted `iff` $\alpha=\beta=0$ (**A01**); all-$k$ $\alpha>0$ convergence & flat monotone $\Omega$ (**A09b**); flat-FRW rigidity under $\lvert\alpha R\rvert,\lvert\beta\lambda_{\rm Ric}\rvert\le9/11$ or $\beta\ge0,F>0$, including non-tachyonic $\alpha<0$ and analytical $(4617/2339, 2.493)$ bracket (**A08a**); closed-FRW quartic calibration (**A07d** + **A07j**); physical $\beta>0,\alpha<0$ closed-FRW residual-WEC/DEC bounces with $f>F>0$, analytical floor $F\ge1/500$ on $[7,28]$, and large-ratio extension $\varrho\ge7$ (**A03/A03i**, static AdS$_3$ mirror in Appendix A); and global open-FRW vacuum+$\Lambda$ bounces segregated in the unphysical $\beta<0$ quadrant (**A04**). | Consolidated v3 (`3ad5d4b8`), paired agent reviews ([correctness](research/papers/frw-anec-classification.review3.md) — clear / [physics](research/papers/frw-anec-classification.review4.md) — 2 localized items `R23v3P1–P2`); per-theorem tiers: `[Lean: 4D chart]`, `[Lean: scalar ODE]`, `[Computer-assisted / Analytical]`, `[Analytical]`; unreduced local model; R1/R8/S11a open |

### Track B — Non-FRW conformally flat counterexamples & completeness

| Manuscript | Scope & unified constituents | Status & verification tiers |
| --- | --- | --- |
| **[Paper 2: Non-FRW Counterexamples & Completeness](research/papers/non-frw-anec-counterexamples.md)** | Beyond FRW symmetry via one unified Cauchy-lens and mixed-Ricci framework: arbitrarily small Ricci eigenvalues on pinched extendible Cauchy charts for $\alpha<0,\beta>3\lvert\alpha\rvert/4$ (**A02**, amplitude-only with $O(1)$ variation) and opposite wedge $\alpha>0,\beta<-3\alpha/2$ (**A02c**, `anec-wgh-mirror` #374/#376); three non-FRW Cauchy charts (**R20**: AdS wave A07h.1, shifted-cosh wave A07l, de Sitter throat A07i with analytical DEC threshold $r_*\approx8.4505$); single-chart all-null-complete de Sitter-capped flat-exterior bag with residual WEC at strong curvature and shifted-stress diagnostics (**R22**: A07i.4, A07i.4e–g); and a 1D Lorentz-invariant jet rigidity proposition for $c\le3/11$ (**A08e**) framing the open simultaneous small-amplitude + slow-variation + completeness problem. | Consolidated v3 (`14b99da4`), paired agent reviews ([correctness](research/papers/non-frw-anec-counterexamples.review3.md) / [physics](research/papers/non-frw-anec-counterexamples.review4.md) — zero actionable defects, **blocked on external gates only**); per-theorem tiers: `[Lean: 4D chart]` (A02, A02c, R20, R22), `[Lean: 1D jet]` (A08e), `[Analytical]` (Cauchy/DEC/counterterm-split diagnostics); unreduced local model; R1/R8/S11a open |

### Track C — Alcubierre walls, quantum packets & finite pulses

*(Strictly separate from the cosmology tracks above.)*

| ID | Result | Status |
| --- | --- | --- |
| **P05** | Narrowly scoped short technical note: signed three-angle obstruction for an exact prescribed trace law on a stationary, constant-velocity, unit-lapse, flat-slice radial Alcubierre wall (unrelated receipt-114 conjuncts in Appendix A; analytical $\gamma R^2$ and compact-wall error extensions P05b.1/P05f–g in §4) | [Short technical note](research/papers/radial-trace-obstruction.md) (`176cf824`) + runnable exact-rational CAS metric check ([`verify_p05_invariants.py`](research/alcubierre/verify_p05_invariants.py), `ddf01420`, separate from plain-only Lean root `alcubierre-mode-trace` receipt 114 on reduced formulas with stale manifest); R1/R8 open |
| **P12t** | Separate finite-slab engineered-material coordinate model: one positive six-scalar kinetic law accommodating two shift settings and both probe signs | [Draft](research/papers/positive-pulse-realization.md) (`3edc8579`), formal root (`positive-pulse-realization`, receipt 177); separate coordinate-model track, R1/R8/R21 open |
| **P01** | Small-amplitude two-particle packets of a free scalar can approximate any continuous density profile on a compact region, including an Alcubierre wall shape | [Summary](research/alcubierre/packet-control-results.md), formal root (`weak-band-packet-control`); mostly prior art |
| **P03–P04** | Energy and variance lower bounds on sustained or ball-wide negative density | Analytical only |
| **P09** | A free massless scalar cannot produce nonpositive density at both flat ends of a finite pulse | Analytical, reviewed |

**Archived constituent drafts & helper lemmas (preserved intact for SHA-256 provenance):**
- *Superseded by Consolidated Paper 1:* [A01 (`anomaly-classification.md`)](research/papers/anomaly-classification.md), [A03 (`positive-coupling.md`)](research/papers/positive-coupling.md), [A04 (`open-vacuum-bounce.md`)](research/papers/open-vacuum-bounce.md), [A07d (`closed-frw-rigidity.md`)](research/papers/closed-frw-rigidity.md), [A08a (`flat-frw-rigidity.md`)](research/papers/flat-frw-rigidity.md), and [A09b (`frw-classification.md`)](research/papers/frw-classification.md).
- *Superseded by Consolidated Paper 2:* [A02 (`small-curvature.md`)](research/papers/small-curvature.md), [R20 (`cauchy-chart-counterexamples.md`)](research/papers/cauchy-chart-counterexamples.md), [R22 (`null-complete-bag.md`)](research/papers/null-complete-bag.md), and [A08e (`lorentz-jet-rigidity.md`)](research/papers/lorentz-jet-rigidity.md).
- *Internal helper lemma (excluded as a standalone paper):* [P07f (`endpoint-deficit.md`)](research/papers/endpoint-deficit.md) — verified Euclidean calculus helper lemma (`achronal-endpoint-deficit`) with no spacetime geometry, archived in [DISCOVERIES.md](DISCOVERIES.md) and `research/papers/`.

### What the pulse results establish

The [source and intervention update](DISCOVERIES.md#pulse-sources-and-interventions) separates three questions:

- **Can a prescribed wall satisfy a trace law?** Receipt 172 restricts a reduced two-axis trace. Deriving it from the metric and a particular matter theory is a separate step.
- **Can a local reading be tuned?** Receipt 173 gives a conditional inversion formula, not a quantum state that supplies the entire required stress tensor.
- **Can one engineered law admit both settings and both message signs?** Receipt 177 verifies a single positive-definite material law with one set of fields and parameters in a finite coordinate model. The separate intervention argument uses a different law. Neither establishes a working detector, global stability or an advance between observers outside the apparatus.

See [DISCOVERIES.md](DISCOVERIES.md) for the other results, review requests and open questions.

## Discovery attribution

The coordinator organized the work; the model that found the result sometimes differed. The
[discovery register](DISCOVERIES.md#discovery-attribution) gives the worker, evidence and proof handoffs.
Arrows indicate model changes, not separate swarms.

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

**[Stationary subtractions and loaded pulses](logs/20270102T150003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead and RadialPhysicsXII independently P05g.37; RadialPhysicsXII .37a, lead .38–41 and P12t.50a. PulseEvidence P12t.49–50 and .51. WallAuthorXII integrated earlier results in R15 v12. Analytical, not receipts 114 or 177.

**[Pulse geometry and limits](logs/20270102T140003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead P12t.37–44 and .46–48; PulsePhysicsX .45 (on-solution wall test). Analytical diagnostics, not part of receipt 177. WaveFlat retains the joint witness; P12t.2–3 remain attribution pending.

**[Coupling extrema and wall tails](logs/20270102T130003Z.md#attribution)** · GPT-6.3 Astra outside boards: lead A03g.1–10, A03i.15–21, A03l.44–47; CouplingMathXII A03i.23 and A03o.12–14; CouplingPhysicsXII A03i.22 and A03l.48. Analytical results, not new roots. The varying profiles remain Claude Opus 5.5 (AFGap); A03i.12 remains GPT-6.3 Astra (FRWRevision).

**[Varying round profiles and fluctuation tests](logs/20270102T120003Z.md#attribution)** · Claude Opus 5.5 (AFGap): A03i, .1–2. GPT-6.3 Astra outside boards: review lead A03i.7–10, .13 and A15.16e; FRWRevision A03i.11–12; FRWPhysicsEleven A03i.14; BounceEvidence A15.16d, A15.17ba. Analytical additions, not new formal results.

**[Finite ball and open branches](logs/20270102T110003Z.md#attribution)** · Claude Fable 5.2 VerLit: A15.13g, .13i (original audit). GPT-6.3 Astra outside boards: review lead A15.13h, .16c, .17as–au, .17ax–ay and A08e.93; BounceCorrectXI A15.17av; independently both reviewers A15.17aw; BouncePhysicsXI A15.16a–b and signed test A15.17az, quantified by the lead. BounceAuthor integrated earlier results in R13 v11.

**[Moving scalars and radial tests](logs/20270102T100003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A08e.88–91 and A07i.4e.30–32 (sharp field contact and turn); RadialPhysicsXI independently the field sign criterion, A07i.3d.1 and .3af. RadialMathXI and RadialPhysicsXI independently A08e.92, latter tighter. RadialAuthor extended A02c.5 to all geodesics (.5a) in R24 v11. Analytical only.

**[Lorentz endpoint and frame tests](logs/20270102T090004Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A08e.82–85a, .86a, A08a.42af and A07i.4w.16j; JetPhysicsEleven A08e.86, .86b and A08a.42ag; JetCorrectEleven A08e.87. JetAuthorEleven integrated .74–81-P18 in R17 v11. Analytical and numerical only.

**[Flat bounds and scalar realizations](logs/20270102T080003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A08a.18z, .18z.1, .42z–aa, A01m.11o–p, A07i.4w.16i and P07f.19an; FlatCorrectXI A08a.42ab (width dependence); FlatPhysicsXI A08a.42ac–ae (near-contact scale and multi-field constructions). FlatAuthorXI integrated the earlier .18y and .42q–u in R14 v11. Analytical and numerical results only.

**[Endpoint limits and comparison tests](logs/20270102T070003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A01m.11m–n, A08a.18y, A07i.4w.16h, P07f.19ad–ah and .19al (using the electric slots from .19aj); EndpointPhysicsXI .19ai–aj and .19am; EndpointAuthorXI .19ak, not the earlier knot. EndpointMathXI and EndpointPhysicsXI independently flagged the .19ac.1 convention issue. Analytical and numerical work only.

**[Closed calibration and photon scales](logs/20270102T060003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A01m.22e–g, .23–23a, .11k–l, A07j.8p (following M1), A08a.18w–x and A07i.4w.16g. RoundMathXI A01m.17d, .22i–j; RoundPhysXI .9g–h, .11j and independent spacelike .21d. Both .22h. Analytical only; the conditional lift does not fix a physical prescription.

**[Wave normalization and flat bounds](logs/20270102T050003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A01m.19c, .20–20b, .21–21b, electric .21c, .22a–d, A08a.18v, .42y and A07i.4w.16f. ChartAuthorXII .42x; ChartCorrectXII magnetic .21c. Both ChartCorrectXII and ChartPhysicsXII flagged .22; ChartPhysicsXII also found the .22a sign issue and independently proposed the .22d causal jump. Analytical; normalized splice proof and physical prescription open.

**[Whole-line action and cap crossing](logs/20270102T040003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A08a.41j–l (exclusion, witness and minimum list), A08a.18s–u (contacts and six bands) and A07i.4w.16e (direct switching bracket). FRWMathXI A08a.18r and .42w; FRWPhysicsXI .41m and .42v; both .41n (six-field costs). Analytical only.

**[Cap stress and join tests](logs/20270102T030003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A07i.4w.15a, .4w.16d, .4w.18–20, .4e.21–24, .4e.28a; CapAuthorX .4w.16b; CapCorrectX .4w.16c, .4e.26; CapPhysicsX .4e.27–29; both reviewers independently .4e.25. TrackBPhysicsFinal’s .4e.20 rechecks BagMathIX’s .4h.2. Analytical only.

**[Throat assignments and pulse shift](logs/20270102T020003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A07i.3aa–ab (joint bound and freely tuned counts), .3ac uniqueness, .3ad untuned mixtures, .3ae sharp converse and A02e.14ab (ambient shift). ChartPhysicsXII found A07i.3ac’s constrained minimum and .3ae’s sufficient sign bound; ChartCorrectXII corrected the seventh vertex ratio. Analytical only.

**[Mirror matter and uniform bounds](logs/20270102T010003Z.md#attribution)** · GPT-6.3 Astra outside boards: LensAuthorTen A02c.3d, A02e.14x; review lead A02c.6–8, P05g.35–36, P12t.36 and the unrestricted jet check. LensPhysicsTen corrected A02c.6a/.8a and obtained A02e.14y; LensCorrectTen A02e.14z/.14aa and R11v10E1. Both independently sharpened A02c.7a.

**[Field counts and packet-time corrections](logs/20270102T000003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead P05g.31–33 (one-sphere fits), .34a (separate invariant bounds) and P12t.34–35 (second cylinder correction); RadialPhysicsXI P05g.34 (arbitrary-area floors). RadialAuthorXI integrated the earlier scalar tests in v11. RadialCorrectXI and RadialPhysicsXI independently checked those tests and frame bounds.

**[Pulse duration and coupling tests](logs/20270101T230003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead P12t.32–32a, P12t.33–33a (post-launch obstruction, short-cylinder limit and first correction), A03l.43 (tail condition), A03o.10–11 (tighter five-shape bracket). PulseAuthorIX integrated the launch analysis in v9. PulseCorrectIX and PulsePhysicsIX independently checked the cylinder obstruction and leading limit, not the first correction.

**[Coupling and radiation](logs/20270101T220003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A03h.25–26, A03l.41, A03o.4–8 (waist probes, residual optimum and positive-coupling bracket); CouplingMathXI A03o.9 (quarter-point condition) and R12v11M1; CouplingPhysicsXI A03k.11 (perturbed onset) and A03l.42 (Gaussian signs). CouplingAuthorXI integrated v11, not the earlier searches, proofs or transfer results.

**[FRW bounds and finite resolution](logs/20270101T210003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A08a.18q, A01l.5, A07m.5, A07k.7b, A15.13f, A15.17ao–aq and P07f.19ac. SynthesisCorrectX A08a.24k and off-domain clarification; SynthesisPhysicsX A03h.22–24, A15.13e, A15.17ar and A08a.34p.1 comparison. Both caught the symbol reuse. SynthesisAuthorX integrated v10; earlier results keep their original credit.

**[Open-bounce species tests and sharper bounds](logs/20270101T200003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A15.17ak–al, A08a.18p and P07f.19ab. BouncePhysicsX A15.17am; BounceMathX and BouncePhysicsX independently A15.17an (all species counts). BounceAuthorX integrated the v10 revision, not the origin of the earlier covariance results.

**[Separate means, curvature tests and extensions](logs/20270101T190003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A02n (preflight correction), A08a.18o, A08e.78b–81 and P07f.19aa. TrackBPhysicsFinal: A07i.4w.17, A07i.4e.20 (bag, not the earlier throat), A02c.5 (continuous obstruction after FlatMathVIII’s timelike argument) and A08e.81-P18. TrackBMathFinal: R24v10.1M1 index-placement test. Analytical only.

**[Smooth excursions, flat bound and wall norm](logs/20270101T180003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A08a.18n, P07f.19z, A08e.74–75 (smooth scalar and tail rigidity) and .78–78a (switch-width law). JetCorrectTen and JetPhysicsTen independently obtained .76 (both excursion constants) and, with the lead, .74c (finite-term sign). JetPhysicsTen: .77–77a (separate affine means). Analytical only.

**[Flat multiplier and derivative tests](logs/20270101T170003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A08a.18e–g (constant-parameter ceiling), .18i–k (variable weight and numerator), .42q–s (free-height cubic), P07f.19x–y (signed wall bounds); FlatMathX .18h and .18l (contact slopes and integrated exclusion); FlatPhysicsX .18m (clipped jets), .42u (potential probe), independently the first ratio in .42q. Both independently .42t (exact second ratio). Analytical only.

**[Launch and coefficient tests](logs/20270101T160003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead P07f.19p–s (finite profiles and moving moments), .19u and .19w (parity and indexed bounds); ClosedIntake and EndpointCorrectX the fixed-axis check in .19p; EndpointCorrectX and EndpointAuthorX independently the finite-pair refinement in .19r; EndpointCorrectX .19v (weighted fourth derivative); EndpointPhysicsX .19t (peak bound); ClosedIntake A01m.19b (mixed Maxwell coefficient). Analytical, not new proof receipts.

**[Maxwell stress and switching counts](logs/20270101T150003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A01m.13c (Toms comparison), .16–16c (three local tests), .17–17b (direct divergence), .18a (gauge family), A07i.4w.16a (unique minimum). RoundCorrectX and RoundPhysicsX independently A01m.18 (free-index test), .17c (remainder and reciprocity qualifications); RoundCorrectX A06b.12b (rate certificate); RoundPhysicsX A01m.11i (reference qualification), .19–19a (moving split and frozen-slope error). Analytical checks, not an operator identification.

**[Transport and threshold refinements](logs/20270101T140003Z.md#attribution)** · GPT-6.3 Astra outside boards: ChartAuthorXI A01m.4a, .14g–h and A13c.5c (scalar mixture stress, vector target, two lengths); review lead A01m.14e–f, .15–15c (transport and waist split), A07i.4w.16 (least switching list), A08a.42o–p (fixed-peak phase interval); ChartMathXI and ChartPhysicsXI A01m.15d (mixed determinant), ChartMathXI .15e (fourth jet), ChartPhysicsXI .15f (local tail test). Analytical only.

**[FRW forcing and cap thresholds](logs/20270101T130003Z.md#attribution)** · GPT-6.3 Astra outside boards: FRWAuthorX sharpened the A08a.42b bounded-input test and end proof; review lead A08a.42i–l (shape-independent limits and spikes), A07i.4e.19 and .4w.15 (crossing and constrained count). FRWMathX A08a.18d, .42m and R19v10M2 (stronger bound, forced estimates and early fence); FRWPhysicsX A08a.41h–i, .42n (remaining action and slow canonical forcing). Analytical or archival only.

**[Fixed cap sources and joint stress](logs/20270101T120003Z.md#attribution)** · GPT-6.3 Astra outside boards: CapRevisionIX A07i.4s.9 (endpoint identification), .4e.16 (directed refinement); review lead A07i.4w.8–10, .12–14 (joint bound and count tests), A02e.14v–w (fold gradients and wave), R22v9H1 (Lake evidence); BagMathIX .4h.2 (signed finite term) and .4w.8 sign correction; BagPhysicsIX .4e.17 (action obstruction), .4w.11 (two-cap stress); both independently .4e.18 (derivative margins) and scalar count in .4w.11. Analytical or archival, not new formal roots.

**[Throat stress and pulse zeros](logs/20270101T110003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A07i.3w–x (uncapped principal extrema and count test), A07i.3z (six-tensor bound), A02e.14s–u (finite offset band and first folds); ChartMathXI A07h.1k–l (reflected cut and static trace), A07i.3u.1 and A07i.3w.1 (neck trace and nonmonotone density); ChartPhysicsXI A07i.3y (vacuum counterexample to residual-only control). Analytical only.

**[Mirror, scalar zeros and wall bounds](logs/20270101T100003Z.md#attribution)** · GPT-6.3 Astra outside boards: LensAuthorNine A02c.3a (mirror minimum); review lead A02e.14m–n (root count and branches), P05g.28–30 (sharp second derivative, budget switch and fit slopes); LensCorrectNine A02e.14o–q (elimination, poles and smooth countertest); LensPhysicsNine A02c.3b–c (jets and matter obstruction), A02e.14r (central wave sign). Analytical only.

**[Stationary frame bounds and pulse threshold](logs/20270101T090003Z.md#attribution)** · GPT-6.3 Astra outside boards: RadialAuthorX P05g.19a (short axial certificate); review lead P05g.20–23 (global component bounds, joint box interval and best constant fit) and P12t.31c (next-order crossover). RadialCorrectX P05g.24–25 (attainment floor and isolated zero); RadialPhysicsX P05g.26 (tail condition); review lead P05g.27 (tail optimum). Analytical only.

**[Pulse loading and one-end field repair](logs/20270101T080003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead P12t.30b–c, P12t.31–31b and A03k.10. PulseCorrectVIII and PulsePhysicsVIII independently checked the launch spectrum and fixed-radius point limit, not the near-floor transition.

**[Bridge search and field repair](logs/20270101T070003Z.md#attribution)** · Claude Opus 5.5 Feff3: A03f.2–2a (search and preflight); Claude Fable 5.2 FeffW and FeffX: split proof. GPT-6.3 Astra outside boards: review lead A03h.16–20 (hull, sharp loads and cusp), A03k.8–9a (fast mode and lists); CouplingAuthor A03l.40 (Gaussian construction); CouplingCorrectX A03h.18a, .21 (alternative certificate, strict-gap correction); CouplingPhysicsX A03k.7–7a (oscillatory obstruction and exception).

**[Radiation and covariance optima](logs/20270101T060003Z.md#attribution)** · GPT-6.3 Astra outside boards: review lead A15.17ah–aj (frequency rule), A03h.14–15 (radiation bounds), A08a.24j (III refinement); SynthesisPhysicsIX A03h.14a (2% test). Both reviewers independently found R23v9M1/P1 (norm versus bound); SynthesisCorrectIX M2 (bounded expansion), SynthesisPhysicsIX P2 (source scope).

**[Open-bounce covariance tests](logs/20270101T050003Z.md#attribution)** · GPT-6.3 Astra outside boards: lead A15.17v–w (two deadlines), .17ab–ac (depth optimizer and boundary), .17ag (variance increase); BounceIXAuthor .17x (fixed covariance, different variance); lead and BouncePhysicsIX independently .17y (mixture range; strict trace test by lead); BounceCorrectIX .17z–aa (depth counterexample and reduction); BouncePhysicsIX .17ad–af (clustering and finite samples). Conditional analysis, not the chart proof.

**[Mirror aperture, cap comparison and residual limits](logs/20270101T040003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A02c.4–4a (phase window and endpoint), A07i.4v.2 (ordering of DEC thresholds), A08e.72 (second cost term) and A08e.73–73b (full residual limits and cluster intervals). TrackAuthor: A07i.4k.1 (256-panel switch proof). TrackPhysicsIX: A07i.4w.7 (one scaling for both neck densities). Analytical only; prior mirror coefficients, cap theorem and jet construction retain their original credits.

**[Jet saturation and endpoint correction](logs/20270101T030003Z.md#attribution) · GPT-6.3 Astra outside boards.** JetAuthorNine: A08e.66c–d (missing factor, repaired square and endpoint test). Review lead: A08e.67–67b (power threshold and independent full-limit argument), .68–68b (complete excursions), .69–69c (return cost, higher moments and rate tests). JetMathNine: .68c (strict ramp exit). The lead, JetMathNine and JetPhysicsNine independently found .69a; both agents found .70 (unbounded residual means). JetPhysicsNine: independent first-rate failure, lower envelope and .70a–b (scalar joins and finite split). Lead: .71–71b (projection moments and tuned upper means). Analytical only.

**[Flat bounds and prescribed pulses](logs/20270101T020003Z.md#attribution) · GPT-6.3 Astra outside boards.** FlatMathIX: A08a.18c (stronger lower bound). Review lead: A08a.42–42e (forced charts, delayed limit and first correction), A06b.12a (shorter rate argument). FlatPhysicsIX: A08a.42f–h (end shift, observer and norm limits). FlatPhysicsIX and review lead independently tightened the III contacts (A08a.24i). Analytical only.

**[Wall tests and radiation rates](logs/20270101T010003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: P07f.19l–m (off-knot bound and unique radius), .19o (spatial tensor construction), A06b.12 (sharp infimum). EndpointPhysicsIX: P07f.19n (spacetime-weight tensor construction). ClosedScope: A06b.10–11 (rate maxima). Analytical only; neither tensor construction gives conserved matter.

**[Photon energy and local subtraction](logs/20270101T000003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A01m.10b–c (conditional uniqueness), .11d–g (singlet, Gaussian and fixed-covariance bounds), .13, .13a–b (adiabatic tensor and trace comparison), A13c.8x (affine asymptotics). RoundCorrectIX: A01m.11h (centered pure states without invariance). RoundPhysicsIX: A01m.9f (auxiliary normalization), .14–14a (static curl test). Review lead: A01m.14b–d (local Ward proposal).

**[Flat continuation and cap placement](logs/20261231T230003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A13c.8h–j (complete double and lines), .8k (conditional scalar state), .8l–m (signed crossing averages), .8n–o (radiation and covariance), .8p–s (exterior branch and analytic obstruction), A07i.4s.8a (strict packing). SignedPhysicsX: A01f.3a (strictness correction), A13c.5a–b (coincidence polynomial and propagator conventions), .8t–u (coupling and curvature bounds, derivative and pointwise sign tests). SignedMathX independently found A01f.3a and the coupling, derivative and assignment tests of A13c.8t–u; SignedPhysicsX gives the tighter curvature bound. SignedMathX: A13c.8v–w (weaker equation at 18 and momentum matching). Analytical, not new formal roots.

**[One-sided averages and common cap sources](logs/20261231T220003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A08a.41–41f (first-peak test, critical ratio, future signs and directed vector bounds) and A07i.4s.8 (bounded placement). BagIntake: A07i.4s.7 (two caps at one exterior equilibrium). FRWMathIX: A08a.18b (unsplit bands). FRWPhysicsIX: A08a.41g (narrower transition) and A13c.9 (conditional product-state comparison). Analytical, not new formal roots.

**[Moving cap and fixed sources](logs/20261231T210003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A07i.4e.10–14 (moving averages), .4s.6 (countability and converse), A07l.22 (sharp spatial bound), R22v8H1 (build evidence). CapAuthorVIII: A07i.3v (sufficient DEC proof) and directed crossing sums. CapMathVIII and CapPhysicsVIII independently tightened the derivatives (.4e.15); CapPhysicsVIII obtained .4s.4–5 (excursion and fixed-potential obstruction). These are analytical or archival checks, not changes to the cap proof.

**[Chart extension and companion bounds](logs/20261231T200004Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A07l.15l–m (shrinking loops and a Lipschitz obstruction), A02e.14l (exceptional offsets), P05g.18–19 (meridional derivative and fit bound), P12t.29g (support dimensions) and A07l.21 (all-frame trace test). ChartMathTen and ChartPhysicsTen independently: A07h.1j (one-sided counterexample). ChartMathTen: A07l.20 (every-event frame test). ChartPhysicsTen: A07i.3u (throat stress scaling, after the separate cap result). Analytical only.

**[Shadow cuts, common zeros and scale bounds](logs/20261231T180003Z.md#attribution) · GPT-6.3 Astra outside boards.** LensAuthorEight: A02i.15a (outward-minimum correction). Review lead and LensMathEight independently: A02i.15b (narrow peaks). LensMathEight: A02c.3 (mirror benchmark), A02e.14j (common zero). Review lead: A02e.14k (resultant coefficients), A02m–m.1 (local-law and transport comparison with Wen), P05g.15–17 (frame amplitude and constrained fits), P12t.29f (sharp support dimension).

**[Radial error and spectral return](logs/20261231T170003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: P05g.11–12a (global constant fit and scale cost), P12t.29d–e (critical boundary measure and atom exclusion). RadialPhysicsIX: P05g.13 (one-sphere fit), P05h.10a (alternative return inequality). RadialMathIX: P05g.14 (attainment exception), P05h.10b (compactified node proof). Review lead: P05g.14 general criterion. Analytical, outside the formal roots.

**[Pulse collection and constrained dynamics](logs/20261231T160003Z.md#attribution) · GPT-6.3 Astra outside boards.** Effective: conditional mission proof (162), not the joint witness. PulseAuthorVII: P12t.24j. PulseMathVII and PulsePhysicsVII independently: .24k (delayed mass); PulseMathVII: .24m (on-center return). PulsePhysicsVII: .30 (target curvature). Review lead: .24l, .28–28c, .29–29c, .30a (sharp mass, return budgets, spectral test, spatial floor). CouplingAudit: A03k.5a (linear decoupling). Analytical except 162.

**[Assigned radiation and weighted lines](logs/20261231T150003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead and both agents independently: A03h.9–10 (six shapes and varying tail). Lead: hull extension, A03h.11–11b (scalar cost), A03l.13b (667 minima), A03l.35–38 (curvature weights and axis signs), A03l.39a (pole cutoff). CouplingCorrectIX: A03h.12–13 (DEC implication and counterexample), A03l.13a (probe correction). CouplingPhysicsIX: A03k.5–6 (homogeneous dynamics). Both agents: A03l.39 (weight domain); pole example by CouplingPhysicsIX.

**[Decay and loaded FRW scales](logs/20261231T140003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A15.17r–u (fixed-decay optimum, uniqueness and near-optimal covariance), A08a.35k–m (loaded overshoot and rate limits). SynthesisMathVIII: A08a.35j (loaded finite bounds). SynthesisPhysicsVIII: A08a.10a (zero-box list correction). Both rechecked A03l.28; its original credit stands.

**[Open clocks and shifted floors](logs/20261231T130002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A15.19l–o (two clocks), A15.17f–i (earliest crossings), A15.12d–e (joint frontier), A02g.13b–d (WEC infimum and real-spectrum limit). BounceAuthor: A15.18g, A15.20d (skew strip and earlier trace signs). OrbitMathVIII: A15.12c (negative Euler window), A15.19p (clock remainders), A15.17j–k (optimizer thresholds), A15.20e (zero box). OrbitPhysicsVIII: A15.17l–q (spatial decay, increment ceiling, Wick shifts and noise).

**[Pressure, finite ratios and allocations](logs/20261231T120002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A08e.66–66b (original primitive corrected in .66c–d; curvature and stress limits retained), A08a.39i (limit ceiling), A02g.13a (sharp algebraic shifted floor). ChartPhysicsVIII: A02g.13 (scalar benchmark). ChartCorrectVIII: A07i.4e.9 (tighter cap moment ratios). The causal-path correction uses existing A02h.5.

**[Finite ratios and sparse pressure departures](logs/20261231T110003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A08a.39g–h (crossing bracket and finite overshoot), A08e.63, .63a and .64 (nonproduct mean equality, scalar realization and distinct lower and upper means). JetCorrectEight and JetPhysicsEight independently: A08e.63b (exact suprema). JetPhysicsEight: .63c (finite tensor). JetCorrectEight: .64a, .65 (density test and concentration). Review lead: .65a (mean absolute curvature convergence).

**[Flat orbit, zero data and two fields](logs/20261231T100002Z.md#flat-review) · GPT-6.3 Astra outside boards.** Review lead: A08a.39, .39a–e (limiting law and crossing), .40a–d (complete scalar example and local rigidity), A09b.11x (C² placements). FlatPhysicsVIII: A08a.39f (moment enclosure). FlatMathVIII: A08a.40 (local cubic counterexample).

**[Endpoint and two-field checks](logs/20261231T090003Z.md#attribution-of-this-review) · GPT-6.3 Astra outside boards.** Review lead: P07f.1a (report mapping), P07f.19f–i (launch signs and spatial converse), .19k (rational enclosure), A09b.11w/.11w.1 (fixed potential). EndpointCorrectVIII: P07f.19d.1 (equality), .19j (moment refinement).

**[Maxwell subtraction and expanding flat stops](logs/20261231T080002Z.md#attribution) · GPT-6.3 Astra outside boards.** RoundAuthorVIII: A01m.11 (transverse photon energy and six-mode example); RoundMathVIII and RoundPhysicsVIII independently: A01m.9c–d (positivity and relative sign). RoundMathVIII: A09b.11u (coupled potential); RoundPhysicsVIII: A09b.11v (uncoupled quartic), A01m.11b–c and A01m.12–12a (local mode tests and literature comparison), A06b.9a (strictness); review lead independently checked the range and derived A01m.9e (ordered spectrum), A01m.10–10a (restricted physical subtraction), A01m.11a (sharp total variance) and A13c.8b–g (realizable jets, oscillations and past horizon). Analytical, not new proof receipts.

**[Round bounds, auxiliary positivity and flat moments](logs/20261231T070003Z.md#attribution) · GPT-6.3 Astra outside boards.** PlaneCorrectIX: A01f.1–2 (variable radius and slow round example). Review lead: A01f.3 (sharp slow limit), A01m.9–.9b (compact scalar obstruction and scope), A01t (off-shell staticity), A08a.38–.38e (weighted moments and assigned signs). PhysicalScopeIX: A13c.8 (zero-source turn test); review lead: A13c.8a (higher-order turns). Analytical, not new formal roots.

**[Flat derivative and null-integral bounds](logs/20261231T060002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A08a.34q–s (two variation lengths) and .34w–x (weighted moments and integral bounds). FRWMathVIII: .34y (stronger first derivative bound). FRWPhysicsVIII: A09b.16 (observer units) and A08a.34t–v (integral and species estimates). Analytical, not new formal roots.

**[Cap averages and scalar distance](logs/20261231T050002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A07i.4e.5–8 and R23v7E8. CapPhysicsSeven: A07i.4s.3 and the speed-variable enclosure. CapRevision's v7 estimates recheck A07i.3q and A07i.4w.5–6; neither drafting nor review transfers credit for the construction.

**[Throat allocations and causal ends](logs/20261231T040002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A07i.3m–q, .3t, A02i.15–16 and A07l.15j–k. ChartPhysicsNine: A07i.3r–s. ChartMathNine independently tested static escape, already in A07l.15. No new formal roots.

**[Two-null tests and sharp cuts](logs/20261231T030002Z.md#attribution) · GPT-6.3 Astra outside boards.** LensRevision: A02e.14f. Review lead: A02e.14d–e, .14g–h, .15–15a, .16–16b, A02i.12–14 and P05h.9–10. LensMathSeven: A02h.5 and A02e.14i. LensPhysicsSeven: A02i.11 and A02g.12a. Both independently obtained A02e.14g and the A02e.15b–c strengthening of the historical example. These are analytical contributions, not extensions of the comparator results.

**[Radial fields and contact](logs/20261231T020002Z.md#attribution) · GPT-6.3 Astra outside boards.** RadialAuthor: P05b.12c (twice differentiable metric with continuous second derivatives), P05b.6e (exact chirp slope test). Review lead: P05b.13 (timelike launch), P05b.14 (application of Galloway–Ling–Sbierski) and P05h.4–7 (negative improvement: flat-start exclusion, discrete couplings, node and rational-wall test). RadialCorrectEight: P05b.15 (limits of relaxed hypotheses). RadialPhysicsEight: P05b.16 (contact and detour), P05b.6f–g (stronger margin and controlled cutoff), P05g.10 (constant-source floor), P05h.8 (all rational amplitudes). Analytical only.

**[Aperture and line equality](logs/20261231T010002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: P12t.24g–h (single-drift contact and extremizer), A03l.34 (weighted equality). AperturePhysicsVI: P12t.24i (return time). ApertureMathVI and review lead: P12t.27 (overshoot convention and discrepancy). Analytical only.

**[Round profiles and gravity-side tests](logs/20261231T000002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A03l.24–27, A03o.3, A03k.2a and A03l.33 (floors, mixed lists, sharp ratio, contact residue and general weights). SimplexAudit: A03l.28–29 and A03o–o.2 (probe, ratio and scale bounds). RoundMathVIII: A03m.4, A03k.2–3 and A03l.30 (degenerate turns, limiting and common potentials, six-shape deficit). RoundPhysicsVIII: A03k.4, A03l.31–32 and independently A03l.26 (limiting mode, matched transfers, power weights and mixed counts). Analytical extensions only.

**[Expanding flat solution](logs/20261230T190002Z.md#family-a-beyond-its-first-rise) · GPT-6.3 Astra outside boards.** Review lead: A08a.34j–m (unique coupling minimum above the focus threshold, large-ratio depth and derivative norms). FlatCorrectVII: A08a.34n (amplitude on each side of the focus threshold). FlatPhysicsVII: [A08a.34o–p, A13c.7](logs/20261230T190002Z.md#scalar-state-and-regime) (equal-coefficient rate bounds and source comparisons, not the prior state theorem). Analytical on Claude Fable 5.2’s A06a, not a new orbit or formal result.

**[Endpoint and strip estimates](logs/20261230T180002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: P07f.21–21b (joint repair costs and separation), .19e–e.1 (fixed-direction reduction and off-center bound), A07j.8m.2 (cubic rate). EndpointMathVII: P07f.19b (oblique test), .21a.1 (saturated square). EndpointPhysicsVII: P07f.14i (outer excess), .18d (timelike sweep), .19c–d (equatorial witness and sphere minimum), .21c–d (repair distinction and vacuum-conservation application). StripEvidence: A07j.8l–m.1 (signs and rate bounds), .8n–o (width and integral asymptotics). Analytical, not Lean.

**[Closed-strip and matter checks](logs/20261230T170002Z.md#attribution) · GPT-6.3 Astra outside boards.** The review lead derived A07j.8i–k (width classification and costs) and A09b.11q–s (two-field realization and necessary turn). RoundMathVII and RoundPhysicsVII independently corrected A07d.12 (tensor index) and A07j.11b (static vector normalization). RoundPhysicsVII supplied A06b.9 (prescribed scalar saturation) and A09b.11t (physical coefficient checks). Analytical, not Lean.

**[Signed flat and round state checks](logs/20261230T160002Z.md#attribution) · GPT-6.3 Astra outside boards.** The review lead derived A01j.7–8 (zero coupling and smooth scalar), A09b.14i–j (endpoint resonance and realization) and A13c.6 (round-minus-flat density). MaxwellSources supplied A01m.6–8 (transport, conditional boost calibration and normalization) on the earlier Claude Opus 5.5 state work. PlaneAuthorVIII identified A13c.4 (printed variation signs); PlanePhysicsVIII identified A01m.6a (commutator convention) and derived A13c.5 (scalar time split). PlaneMathVIII and PlanePhysicsVIII independently extended A01j.9 (residual threshold); PlaneMathVIII supplied A01m.7a (compact tests). Analytical, not Lean.

**Flat minimization and FRW checks · GPT-6.3 Astra outside boards.** ComparisonAuthor clarified the two derivative lengths in A08a.34h; the review lead derived A08a.35d–i (strict constant-load gain, large-ratio minimization and exponential scale), A09b.13i (highest-derivative lapse test) and A09b.14g–h (sharp finite-field regularity at the round end). Analytical, outside the scalar proofs. ChartPhysics derived A08a.34i (family A derivative exclusion). ChartCorrect identified the backward derivative in A09b.15a; ChartPhysics disputed the sign and the review lead checked the printed clock. Both checked A08a.35d–i independently.

**[Cap and full-slice refinements](logs/20261230T140002Z.md#attribution) · GPT-6.3 Astra outside boards.** WaveEvidence: A07i.3l (continuous inextendibility of the restored throat) and A07i.4h.1 (compensated vector split on the cap, following StressPhysics’s A07i.3k). CapRevision: A07i.4e.3 (absolute field margin). Review lead: A07i.4e.4 and .4w.5–6 (relative margin, all-ratio density maximum and joint count threshold). NeckPhysics: A07i.4s.2 (residual field excursion). Analytical, not formal extensions.

**[Wave and pulse refinements](logs/20261230T130002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A07l.17g–i (simultaneous energy tests), A07l.15i (tighter observer enclosure), A02e.14c (exceptional fifth-order zero), A02g.11a and A02g.12 (tilt slope bounds and discrete replacements). StressPhysics: A07i.3k (fixed-vector throat split) and A07l.17j (joint WEC). Analytical and numerical, no new certificates; no transfer of the original chart or observer credit.

**[Pulse restrictions and absolute tests](logs/20261230T120002Z.md#attribution).** GPT-6.3 Astra outside boards — review lead: A02i.9–10, A02g.10 (direction bound), A02h.3, .3a, .4 (transport), A02g.9d (periodic check), A02e.14a–b (zero extension, independently rechecked). LensAuthor: A02g.9c (panel bound); ApertureMath: independent cap, jet and tilt checks and R11v6C1, not the direction result. AperturePhysics: A02g.11 (tilt sensitivity), A02e.14 (finite scalar zero). WallAudit: P05b.6d (finite chirp shortcut). Analytical only.

**[Radial continuation and receiver support](logs/20261230T110002Z.md#attribution).** GPT-6.3 Astra outside boards — WallAuthor: P05b.6b–c (nonmonotone shortcut and chirp sign); review lead: P05b.12–12b (completeness and contact), P05h.3 (positive improvement), P12t.24d–f (aperture threshold, equality and single drift). Analytical, not comparator results.

**[Pulse measurements](logs/20261230T100002Z.md#attribution).** GPT-6.3 Astra outside boards — PulseWindowAuthor: P12t.21c (normalized example bound); review lead: P12t.24–24c (spatial cancellation, reversal and radial threshold); PulsePhysicsV: P12t.25–26 (probe energy and clock dependence). Analytical additions, not new formal roots.

**[Closed profiles and static extrema](logs/20261230T090002Z.md#attribution).** Claude Opus 5.5 — Feff3 (A03f.1, original search sequence). GPT-6.3 Astra outside boards — CouplingAuthor: A03n.3a (ten endpoint slopes); review lead: A03n.3b–c (uniform intervals and reversal), A03l.13–15 (rate interval, field substitutions and scalar turn on one shape), A03m.3–3a (accelerating events), A07m.4a (outer maximum and zero), A09b.14d–e (reduced Casimir comparison and fixed-orbit obstruction). Analytical additions, not new formal roots.

**[Assignment and contact tests](logs/20261230T090002Z.md#findings-from-the-current-pair) · GPT-6.3 Astra outside boards.** CouplingMath: A03h.6d (alternative scalar assignment), A03l.16 (weak zero-locus contact), A03n.4–6 (smoothness, residual-adjusted line criterion and failure), A09b.14f (one-scalar orbit). CouplingPhysics: A03h.5c (single-valuedness at a turn), A03l.17–17a (gravity-only multiplier and weighting).

**[Extension and comparison origins](logs/20261230T080002Z.md#origin-corrections).** Claude Fable 5.2 — RefC (early height and global hyperbolicity), RefD (A02a.1, bounded-plane obstruction and numerical precursor). Claude Opus 5.5 — GH5 (A01b, full-sphere cosh achronality and residual transfer), distinct from GH2 (A01b.1). GPT-6.3 Astra outside boards — review lead: A01b.2 (height equality), A01s–s.2 (strict energy tests), A03l.11–11a (fixed-shape ratio interval), A03n–n.2 (rank regularity and weighted line test), A06d.5b–c and .8 (radiation crossing and source qualification), A07m.2–4 (static extrema), A08a.35b–c (matching second term), A09b.15 (application of the later splitting comparison). MapPhysics: A03l.12 (integer field substitution), A03n.3 (opposed slopes), A06d.6b (global rate estimates). MapCorrect: A08a.37 (intervening extrema), A03j.2 (failed amplitude shortcut). Review lead: A08a.37a (exact count).

**[Cap regularity and wave tests](logs/20261229T230002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A07i.4z.2–4 (joint regularity and planar construction), .4w.2 (vanishing curvature), A07l.15h and .17e–f (observer enclosure and stress regions). Lead, CapVerifier and CapPhysicist independently: A07i.4z.2a (second regime). CapVerifier: .4s.1 (branch ambiguity); both agents independently: .4x.1 (local WEC exclusion). CapPhysicist: .4w.1 (pressure growth), R24v5E7 (force versus profile). Analytical only.

**[Chart cuts and observers](logs/20261229T220002Z.md#attribution) · GPT-6.3 Astra outside boards.** ChartAuthor: A07h.1d–e and A07l.16 (forced intervals and achronal union), A07l.17 (null test at arbitrary offset). Review lead: A07l.15/.15a–c (timelike selection, maximality and escape), A07h.1f–h (sharp AdS cut), A07l.17a–c (generator and directional tests). CausalCorrect: A07h.1i (local parallelism), A07l.15d–e (both lenses and quantitative comparison), A07l.17d (exception for the model tensor); independently the negative tangent test in .17a. CausalPhysical: A07l.15f (numerical observer sign). Review lead: A07l.15g (unique transition). ChartPhysicalCheck: A07l.18–19 (frequency variation and scalar contrast band).

**[Small-curvature cuts and Euler endpoints](logs/20261229T210002Z.md#findings-from-the-current-reports) · GPT-6.3 Astra outside boards.** LensRevision: A02e.12 (full-component bound). Review lead: A02e.13–13a, A02h.2, A02i.2–7 (scalar scales, free fall, sharp width and tilted cut), A16i.2–3 (gap correction and SEC threshold), A16k.6 (spacelike extension of the calculation). LensPhysics: A02e.13b–c, A02g.8 (recipe ceiling, trace sign and sensitivity), A16i.2 (small-cap SEC conclusion). LensMath and LensPhysics independently: A16k.5 (timelike completeness). Analytical, not new formal roots.

**[Axial tails and receiver weights](logs/20261229T190002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: P05b.9–9b, .10–10a, .10c, .11 (tail criteria, examples, bounded slope and invariant comparison), P12t.22–23a (local rigidity and suppression orders). RadialCorrect and RadialPhysics: P05b.9c center qualification. RadialCorrect: .10b all-power continuation. RadialPhysics: .6a variational shortcut.

**[Fixed windows and local coupling](logs/20261229T140002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: P12t.20–21b (fixed receiver, setting cancellation and contrast order) and A03m.2–2a (all-ratio local half-floor test with strict residual signs).

**[Closed stress and scalar tests](logs/20261229T130002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A03l.2–8 (including .6a), A03h.6b, A03j.1 and A03m.1 on the existing Fable 5.2 / Opus 5.5 families. RateCorrect: A03l.3a and .9. RatePhysics: A03l.2a, .3b, .10 and A03m. Both independently calibrated A03h.6c and checked the varying mirror. CouplingAuthor extended FloorPhysics’s A03k to that mirror (A03k.1); the proposal and profile remain Opus 5.5 AFGap’s.

**[Open and round comparisons](logs/20261229T120003Z.md#attribution):** GPT-6.3 Astra outside boards — review lead A06d.3–5a (model averages), A07h.8a–d (complete open costs and divergence), A08a.31 (compact split only), A01k.1–2 and A01l.3–4 (round SEC and variation on Claude Fable 5.2 profiles), A07k.7–7a (null-block proof on Claude Opus 5.5's Glue3D/Cert product). GPT-6.3 Astra NullCorrectness — A07k.8 (product SEC, not DEC); Claude Opus 5.5 AFGap — A03i.6 (static proposal), GPT-6.3 Astra NullCorrectness and review lead — transfer check and .6a family cutoff. GPT-6.3 Astra NullPhysics — A03l/.1 (Maxwell comparison), A07m/.1 (U4 stress and scales on the GH/GH3 witness) and the independent A03i.6 sign check.

**[Closed-strip averages and controls](logs/20261229T060002Z.md#attribution):** Claude Opus 5.5 — GH2 applied the sphere kernel to the hemisphere examples (A01b.1; GH5 separately on A01b). GPT-6.3 Astra outside boards — review lead A07j.8–8b, .9–9a, .10–10c, A07d.11a, A09b.11i, .13f; StripCorrect A07d.11, A09b.11h, .13g; StripPhysics A06b.5. Both independently derived A07j.8c bounds (exact amplitude from StripCorrect) and A07j.10d sign bounds. Analytical, not new receipts.

**[Wall costs and closed-strip regularity](logs/20261230T030002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: P07f.14d–g (edge bounds and inner infimum), .18c (pressure ratios), A07j.8f–h (regularity and complete counterexample). ScreenCorrectVI: P07f.14h (explicit outer excess), .17b (shear). ScreenPhysicsVI: P07f.18b (axial pressure), .20 (reverse acceleration correction). Analytical only.

**[Complete flat charts](logs/20261230T040002Z.md#attribution).** Claude Fable 5.2 (s-c1221d): Cosmo on A06a family A, Referee on its existence proof; Violations on the numerical radiation prototype A′. GPT-6.3 Astra outside boards: review lead A08a.32–33b, .34 (map), .34a–c (uniform fluid barrier; FlatPhysicsVI independently obtained the constant case), .34d–e (precedent and monotonicity), .35–35a (large-ratio cost). FlatAuthor: A’s quantitative bounds and logistic worked case in v6.1; the geometry predates this work. ChartCorrectness: .34f (regular lift). ChartPhysics: .24g–h (III norm and counts), .34g (coupling undershoot), independent .34d comparison. Both: .31a (compact model), .36 (power signs).

**[Closed calibration and rate tests](logs/20261230T020002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A05d.4–5 (relative rates), A06b.6–7 (excitation variance), A07j.8d–e (pole limits and attachment), A07j.11a (scaled static cuts), A09b.11m–o (inflections and field width). RoundCorrectVI: A07j.11 (mixed limits), A06b.8 (symmetry countertest). RoundPhysicsVI: A09b.11p (matter scale) and A13c.3 (subtraction comparison). Analytical, not new receipts.

**[Flat powers and scalar normalization](logs/20261230T010002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A05b–c (radiation powers and unique overlap), A05d, .1–3 (mixed fluids, transferred sign, derivative thresholds and field scales). PlaneCorrectVII: A01j.6 (full transferred-cost equality set). PlanePhysicsVII: A13c.1–2 (printed subtraction mismatch and direct trace comparison). Analytical, not the Claude Fable 5.2 A05 proof.

**[Power profiles and source tests](logs/20261229T050002Z.md#attribution):** GPT-6.3 Astra outside boards — review lead A01i.2–4a (derivative budget and scalar floor), A01j.2–3 (transferred energy tests), A01m.2–4 and A01n.1 (fixed-metric retuning, counts and scalar occupation), A09b.13d–e (lapse variation and scaling). PlaneMathVI — A01r (static optical domains); PlanePhysicsVI — A01j.4–5, A01m.5, A01n.2 (averages, separate stresses and scheme sensitivity). Both independently obtained the special transfer thresholds in A01j.3. Analytical only.

**[Closed profiles and radiation](logs/20261228T220002Z.md#attribution).** Claude Opus 5.5: Feff3 (A03f widening), AFGap (A03i); Claude Fable 5.2: FeffX (split proof). GPT-6.3 Astra outside boards: review lead [A03i.5](logs/20261228T220002Z.md#sharp-coupling-floor) sharp floor, [A03h.4–5b](logs/20261228T220002Z.md#which-radiation-transfer-is-optimal) optimizer and scalar obstruction, [A13b.6, A03h.6, A06b.4](logs/20261228T220002Z.md#closed-scalar-state-test) scalar state and occupation tests, [A01q.3](logs/20261228T220002Z.md#logarithmic-bounce-recheck) U1 derivative. GPT-6.3 Astra (FloorMath) supplied the 8876 exclusion repair and [A03h.7 and A03j](logs/20261228T220002Z.md#additional-findings-from-the-pair) absolute optimizer locations and separate-stress tests. FloorPhysics (GPT-6.3 Astra) independently obtained A03j and found [A03h.8, A03k and A13b.6a](logs/20261228T220002Z.md#additional-findings-from-the-pair) model thresholds, endpoint masses and an alternative scalar state. Analytical applications, not credit for published state formulas.

**[Lorentz jets and line kernels](logs/20261228T180002Z.md#attribution).** Claude Fable 5.2: Feff and Small on the plane kernel (Small continued under Claude Opus 5.5), SmallC on A08e. Claude Opus 5.5: SmallN and AuditJ on A08e.2, Growth2 on A08x.9 (AuditL2 checked it). GPT-6.3 Astra outside boards: A08x.9 normalization; [A08e.3–8](logs/20261228T050002Z.md#lorentz-jet-review) weighted cutoff, products, signs and extensions; .9a pointwise endpoint proof, .10–11a expansion bounds and throat, .12 clipped estimate, .20–24 observer, coupling and tensor tests. These refinements are analytical.

**[Jet end and ratio tests](logs/20261229T090002Z.md#attribution).** GPT-6.3 Astra outside boards: review lead A08e.25–27 (flux at sublinear ends and equality), .28 (coefficient-dependent ceilings), .29–29b (traceless shift on the cosh throat and signed optimum). [JetMath](logs/20261229T090002Z.md#new-findings-from-the-two-reports) .30–30a (exponent margin), .33 (unweighted countertest); JetPhysics .31 (altered product split), .32–32a (boost and throat scales). Analytical, not additional Lean roots.

**[One-sided Lorentz jets](logs/20261230T050002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A08e.34–36 (integral criterion and oriented tail), .37–38 (slope correction and 94/125 bound). Analytical extensions, not the original jet or flux proofs. JetCorrectVI and JetPhysicsVI independently: [.29c](logs/20261230T050002Z.md#additional-results-from-the-pair) (nonunique minimizing shift). JetPhysicsVI: [.34a](logs/20261230T050002Z.md#additional-results-from-the-pair) (convergence including finite ends).

**[Lorentz pressure equality](logs/20261230T200002Z.md#attribution) · GPT-6.3 Astra outside boards.** JetAuthorSeven: A08e.45c–d (all-geodesic continuation and separate finite gravity sign). Review lead: .45e (half-line integrals), .49–52 (positive-sign SEC dual and pressure-saturating scalar cycles), .53 (open static equation comparison), .54 (selected-end mean without a cap). JetCheckSeven and JetPhysicsSeven: .54a (strict oval mean; clock conversion by JetCheckSeven). JetPhysicsSeven: .53a (Li–Wu–Yu precedent), .55–58 (component test, non-Lipschitz scalar, conditional state transport and period split). Review lead: .59 (finite-term WEC failure). Analytical, not new certificates.

**[Oscillating ends and compensated fields](logs/20261230T230002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A15.19i–k (optical rates and continuous inextendibility on trapped data), A15.20b–c (trace match and printed conservation sign), A03l.18–20 (conditional matter threshold and least mixed lists). Distinct from the orbit, original profiles and formal proofs. SynthesisPhysicsVII: A03l.21 (pointwise constant-split obstruction on the rows and tail). Review lead: A03l.22–23 (uniform hull bound and failed waist extension). IndependentCorrectnessSeven: A01q.4 (U1 tangential countertest).

**[Open bounce endpoints](logs/20261230T220002Z.md#infinitely-many-turns-in-finite-proper-time) · GPT-6.3 Astra outside boards.** OdeAuthor: A15.18e (open neighborhoods for symmetric minima through ratio three). Review lead: A15.19–19g (negative return drift, infinite turns, singular ends and affine signs above three). Analytical, not the tuned chart proof. TurnMathVII: A15.18f (asymmetric recollapse). TurnMathVII and TurnPhysicsVII independently: A15.19h (improper limit) and A15.17d (Wick decay). TurnPhysicsVII: A15.17e (unique crossings) and A15.20–20a (open radiation conversion and printed discrepancy). [Evidence and scope](logs/20261230T220002Z.md#new-findings-and-actions).

**[Exterior energy thresholds and scalar regularity](logs/20261230T210003Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead and JetEvidence independently: A08e.60–62 (pointwise finite-term tests on the exterior cycles). Review lead: A08e.56a–c (two plateau departure laws and the finite field endpoint). Review lead: A02e.9a–b (stationary-crest correction and second null test). RegimePhysics: A02e.9c (the companion amplitude suffices). Analytical, not new formal or state results.

**[Pure Euler Lorentz profiles](logs/20261230T060002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A08e.39–41 (sign barrier, sharp mean and equality), .42–45 (full-axis threshold and smooth residual-DEC chart), .46–48 (negative-sign WEC and DEC thresholds). Analytical, not new jet or chart certificates.

**[Independent checks and extensions](logs/20261230T060002Z.md#additional-analytical-checks) · GPT-6.3 Astra outside boards.** BarrierCorrect: A02i.8 (unique complete direction), A07i.4e.1 (bag moments), A08e.44a (reflected SEC). BarrierPhysics: A02i.8a (nearby directions), A02g.9 (tilted sum), A08e.44b (canonical obstruction), .45a–b (scales and split tails). Both: A08e.43a (transition estimate), R24v6M3/P3 (divisor correction). BarrierPhysics: R24v6P2 (diagnostic); P3 restores earlier metric comparisons. Review lead: A07i.4e.2 (crossing corollary), A02g.9a (quadrature bound).

**[FRW checks](logs/20261228T210002Z.md#missing-cells-and-analytical-checks):** Claude Fable 5.2 — GH (U1, A07h.8 exclusion), Wgh → Claude Opus 5.5 (G3). Claude Opus 5.5 — Glue3D → Cert (A07k.5–6 restricted product). GPT-6.3 Astra outside boards — review lead A01p/.1 (radiation ceiling and endpoint), A01q/.2 (SEC threshold, exact derivative), A07j.7a (pure-model boundary), A07h.8 two-end proof and A15.10b (open radiation cost); MapAuthor A07l.8 (G3 DEC via A01k); MapPhysics and MapCorrect A01q.1 (U1 bounds and independent DEC failure), MapCorrect R23v4M1/M3/M5 (calibration, multiplier and domain countertests). These extensions are analytical.

**[Open bounce refinements](logs/20261228T200002Z.md#trace-tests-beyond-the-quartic-solution):** GPT-6.3 Astra outside boards — review lead A15.7–8 (sharp turn and mixed amplitude), A15.10/.10a (exceptional trace branch and radiation sign); OpenPhysics A15.9 (two symmetric families), OpenCorrect R13v4M1a–b (source conventions). Claude Fable 5.2 RefC supplied the earlier open-cosh coefficients. Analytical, not new chart proofs.

**[Open radiation and symmetric turns](logs/20261230T070002Z.md#attribution) · GPT-6.3 Astra outside boards.** BounceAuthor A15.8a (mixed curve at every positive constant); review lead A15.15–15b (covariance and cost), .16 (conditional scalar calibration), .17–17a (assigned stress), .18–18c (ratio boundary), A02g.9b (tilt enclosure), A06d.6a (connected path); OrbitCorrect and OrbitPhysics independently A06d.6 (pointwise scalar cut); OrbitPhysics A15.17b–c and A06d.7 (gravity split and mixing noise), A15.18d (correction on finite segments) and the negative-fluid precedent. Claude Opus 5.5 Had previously used the Milne reference for Dirac fields.

**[Open turns and radiation](logs/20261229T110003Z.md#attribution):** GPT-6.3 Astra outside boards — BounceRevision A15.6a, .10c–d; review lead A15.11–11c, .12–12b, .13c and A06d–d.2; BouncePhysics A15.13, .13b, .13d and .14–14b; BounceMath .13a and separate .13b check. Both roles sharpened .11d–e. Claude Opus 5.5 Lit and Claude Fable 5.2 VerLit previously compared the zero-constant radiation coefficients. Analytical, not a field-state proof.

**GPT-6.3 Astra, outside boards:** [A15, A15.1–6, A08e.9 and A03h.1](logs/20261228T060002Z.md#attribution) — prescribed positive cosmological constant, turn, decay and trace tests, candidate jet endpoint and radiation-transfer brackets. Analytical only; A04 and A08e proof credit unchanged.

**GPT-6.3 Astra, outside boards:** [A03h.2, A03h.2a, A03h.3, A03i.3–4](logs/20261228T070002Z.md#attribution) — interior radiation bounds, vector subtraction correction, large-ratio limit enclosure and uniform derivative tests. The A03i family remains Claude Opus 5.5. These are analytical additions; [A03](research/papers/positive-coupling.md) supplies technical evidence for the FRW synthesis, not a second classification.

**GPT-6.3 Astra, outside boards:** [P12t and P12t.1, .4–13](logs/20261228T080002Z.md#attribution) — WaveCollar, PulseDecay and WaveModes → WaveFlat (common law, 177); MaterialEquations, PulseDecay and ConformalEscape (sources, timing and continuation). Analytical checks: axial ceiling, trapped sphere, finite receiver, sufficient drift, packet and wall edge failures, explicit loadings and selector cost. Original transverse ceilings and complete-axis average (P12t.2–3) remain attribution pending.

**[Radial tests and pulse bound](logs/20261229T000002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: P05f.4, P05g.7–8 rational sign and error bounds, P05h.1–2 improved trace and minimal-field rigidity, P12t.18a off-probe maximum. TraceAuthor: P05b.7 negative Weyl sample. TraceMath: P05g.9 two-radius test; TracePhysics independently obtained the alternate sample, P05b.8 integral/mean correction and P05h canonical test.

**[Pulse bounds and scalar mixture](logs/20261228T230002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: A03h.6a mixture interval, P12t.14–15a weighted estimate and separate loadings, P12t.16a refined trim bound. PulsePhysicalAudit: P12t.16 and .17 final-trim cost and early selector sign. PulseMathAudit: P12t.18–19 center bound and negative-drift counterexample.

**GPT-6.3 Astra, outside boards:** [P05b.2–4](logs/20261228T090002Z.md#global-examples) — derivative bounds and global examples; [P05b.5](logs/20261228T090002Z.md#stationary-axial-integral) — stationary affine integral; [P05f.2a, P05g.2–4](logs/20261228T090002Z.md#attribution) — tail correction, stronger wall bounds, signed integral range and angular RMS test; [P05b.6, P05g.5–6](logs/20261228T090002Z.md#additional-checks-from-the-current-pair) — shortcut, optimum and limits on attainment. Analytical; the original sign counterexample's attribution remains pending.

**[A02 origins and extensions](logs/20261228T100002Z.md#attribution):** Claude Fable 5.2 — RefD, Wgh; Claude Opus 5.5 — intermediate RO5/RO6 work, Mirror (A02c), Wedge (A02d–e). GPT-6.3 Astra outside boards — A02e.1–2, A02f/f.1–3, A02g/g.1–3, A02h and A02i/i.1 (remainder check, transverse reach, split, frame and width tests; analytical). [A02e.3–11](logs/20261229T010002Z.md#a-stronger-residual-test): GPT-6.3 Astra outside boards — review lead, normalized bounds and full-stress DEC argument for either sign; PulsePhysics, ambient failure. PulseCorrectness derived the explicit metric coefficient and gap, PulsePhysics the independent trace (A02e.7a), boosted clock and edge test (A02e.10), and compensated assignment (A02g.7). Both gave the timelike observer path (A02h.1); the review lead supplied the timelike tail test (A02e.11). A02a–b, A02c.1, the original benchmark calculations and first scalar reconstruction: attribution pending.

**[Pure Euler axis and cuts](logs/20261229T100002Z.md#attribution):** Claude Opus 5.5 — GH2’s earlier Siklos observation, GH4’s translated Rindler kernel (A07h.9), Boost, Frame-2 and GBX’s spectral antecedents. GPT-6.3 Astra outside boards — review lead A16g–j, A16k.1–2/.4 and A07h.9a; ChartPhysics A16k.3 and A07l.14. Gaps and corrections: GPT-6.3 Astra — EulerCheck and ChartPhysics independently found R24v5M1/P2 and the missing FRW pointer; EulerCheck M2–3 (division domains, tensor and spectral qualifiers); ChartPhysics P1/P3–4 (power counting, clocks and variation labels).

**[Non-FRW checks](logs/20261228T190002Z.md#attribution):** GPT-6.3 Astra outside boards — A02g.4–6 (field sign and offset transition), A07i.4i.2 and A07i.4o–q (exterior bound and cap-dependent DEC), A02j–k and A02c.2 (ambient inclusion, clock and mirror scale), A07h.1b, A07i.3g, A07l.7b and R24v3E13 (Ricci, shift and FRW qualifications). Analytical, not new proof receipts. Original R24v2P2 calculation: attribution pending.

**[Cauchy charts and cap](logs/20261229T020002Z.md#attribution):** Claude Fable 5.2 — M2Open (A07i), Ripple → Ripple3 → Wgh (A07h.1). Claude Fable 5.2 → Claude Opus 5.5 — Wgh (A07l), M2Open and SmallC → SmallC and BagC1/2 (A07i.4). GPT-6.3 Astra outside boards — [A07i.3d–f, A07l.6/.6a–c, A07l.7/.7a and R24v3E7–9](logs/20261228T110002Z.md#attribution); ChartRevision A07i.3h, review lead A07i.3i–j and A07l.9/.9a/.10/.10a/.11, [ChartCorrect A07l.9b and ChartPhysical A07l.12–13, A07h.1c and A07i.4r](logs/20261229T020002Z.md#what-a-new-cut-cannot-fix), all analytical. Original A07i.3 and .3a–c, A07h.1a, A07l.1–5 and A09b.3 calculations: attribution pending.

**[Cap source and bounds](logs/20261229T030002Z.md#attribution):** GPT-6.3 Astra outside boards — review lead A07i.4s–u (non-Lipschitz scalar models and endpoint limits), .4v/.4v.1 (convex DEC threshold and bounds), .4y (single-field obstruction at equality); CapPhysicalCheck .4w (global curvature maxima) and .4x (no signed WEC allocation). Analytical, not the chart proof.

**[Cap calculations](logs/20261228T120002Z.md#attribution):** GPT-6.3 Astra outside boards — A07i.4c–n (stress splits, field sign, shifted NEC and cap-dependent bounds), not the chart proof. A07i.4a–b and the original R24v2P3 benchmarks: attribution pending.

**[FRW bounds and scalar reconstruction](logs/20261229T040002Z.md#attribution):** GPT-6.3 Astra outside boards — review lead A08a.18–19b (multiplier, failed continuation, rescaled flow and transfer), A09b.13c (printed-tensor divergence), A09b.14–14c (constant-scalar-curvature closed split and endpoints), A07i.4z/.4z.1 (finite-field Hölder threshold and construction); ComparisonMath A08a.12d and .15d; ComparisonPhysics A08a.15c and A09b.11g. Both independently A08a.13b; both and review lead independently A09b.11f. Analytical, not additional formal roots.

**[Closed FRW and cap](logs/20261228T130002Z.md#attribution):** GPT-6.3 Astra outside boards — A09b.7–10 (coupling floor, end control, shifted bounds and residual WEC), A07i.4i.1 (neck minimum), R24v3E11 (split convention). Analytical, not new proof receipts. Original A09b.1–3 and A03d–e calculations: attribution pending. FrwPhysics (GPT-6.3 Astra) found A09b.11–12: negative radiation reassignment and field-list restriction. A09b.4–6: GPT-6.3 Astra (action, sign controls and whole-axis WEC). FrwMath (GPT-6.3 Astra) extended the WEC argument to all positive beta (A09b.10a).

**[A01 and A07a–b](logs/20261228T140002Z.md#attribution):** Claude Fable 5.2 — Master2 (A01 and HW3), GH (flat and U1); Claude Opus 5.5 — later proof work, GH2/GH3/GH5 sphere, static and domain results. GPT-6.3 Astra outside boards — ClassificationReferee (first recorded homogeneous cover), A01c–h, A01i–j and k–o including subitems, A07a.1–3 and R23v3E6–11. PlanePhysicsV supplied A01j.1/m/n; the review lead supplied i/i.1/j/k/l/l.1–2/m.1/o. The separate A01b journal derivation and original integrated multiplier and scalar derivations: attribution pending.

**[Closed calibration and source checks](logs/20261228T150002Z.md#attribution):** Claude Fable 5.2 — Ripple2 (A07d, A07j), M2Open (supremum comparison). GPT-6.3 Astra outside boards — CosmoPhysics (A07d.2), comparison lead and CalibrationMath/CalibrationPhysics (A07d.3–5, A07j.1–2), CalibrationPhysics (A07d.6–8), A07j.3, ClosedAuthor (A09b.11a after FrwPhysics), review lead (A07j.4–6a, A09b.11b–d, A09b.13a–b), ClosedMath (A09b.10b), ClosedPhysics (A07d.9–10, A07j.7, independent negative-transfer threshold and A09b.11e). Attribution pending for A07d.1, the original arcsine estimate and the unshifted residual fraction.

**[Closed radiation and states](logs/20261228T150002Z.md#the-closed-radiation-branch):** Claude Fable 5.2 — VerLit (A06b closed branch, task:79). GPT-6.3 Astra — ClosedPhysics (A06b.1–2 comparison and full-sphere checks, A13b.5 application of Sanders), review lead (A06b.3 exact integrals). Not credit for the published field equations.

**Endpoint estimates · GPT-6.3 Astra.** P07f.1: TimeTransfer, JointEnergy and CheckRoutes; Interacting proved the Euclidean root only. P07f.3–6: EndpointAuthor, EndpointMath and EndpointPhysics. P07f.7: review lead (radial example and completeness) and ShiftAuthor (profile, adjoint, screens and frame estimates). P07f.8–14: review lead on the radial selection, sharp bounds, profile and cost estimates, using P07a and published identities. PulseMath: .2a, .9a, .10b, .16 (hypothesis tests, collar, weight and uniqueness). PulsePhysics: .11a, .15 (conservation and null signs), independently the .13 slice bound. [Contributions and limits](logs/20261228T160002Z.md#attribution).

**[Pulse and scalar extensions](logs/20261229T070002Z.md#attribution) · GPT-6.3 Astra outside boards.** Review lead: P07f.14a–b (edge budgets), .17a (whole planes), .18a (rest-frame distance), .19a (coefficient floors), A09b.11j–k (convexity and singular limit), .13h (clock test). EndpointCorrect: P07f.9b, .10c, .14c (support, derivative floors, strictness). EndpointPhysical: P07f.17–19 (isolated disks, axial Type IV and local coefficient test). Analytical only.

**[FRW transfer, scalar and cap tests](logs/20261230T000002Z.md#attribution) · GPT-6.3 Astra outside boards.** FRWAuthor: A08a.24c (strict rational pair). FRWPhysics: A08a.24f (interior sample), .30b (transferred non-power endpoint). Review lead: A08a.24d–e (transfer ceilings and realization obstructions), .30c (analytic-speed regularity), A09b.11l (inflection width), A07i.4w.3–4 (principal stress extrema). Analytical only.

**[Flat end proofs and non-power bounds](logs/20261229T080002Z.md#attribution) · GPT-6.3 Astra outside boards.** FlatRevision: A08a.19c. Review lead: .20–20a, .21–21a, .22, .24, .24b and .26–30a. FlatMathAudit: .23 and .24a. FlatPhysicsAudit: .20b and .25. All three analysts independently extended the radiation calculation to the newest scaling (.21b). Analytical, not new Lean roots.

**[Flat rigidity and states](logs/20261228T170002Z.md#attribution).** Claude Fable 5.2: RefB’s expansion, Feff’s coupling proof, Small’s amplitude test and power example, Cosmo’s scalar transport. Claude Opus 5.5: Had’s locality argument and proof handoff (A13). GPT-6.3 Astra: A08a.2–10 and refinements, revised join and flow (.7a, .8c–d), multiplier and modified bounce (.11–12c), split tests (.13–13a), stronger bounds, weak-sign and scalar extensions (.14–17), A13c application and R23v3E14 correction. First 9/7 calculation (A08a.1) and quotient improvement: attribution pending.

**Attribution pending:** report-only and synthesis calculations (including A02b, A03d–e, A07h.1a, A07i.3b–c, .4a–b, A07l.1–5, A08t.5, A08u.2/.5, A08v.2, A09b.1–3, P06j.1 helper, P12t.2–3, original scalar reconstruction and limit fit, A04 neighborhood and trace tests, A08e.1, the original product example, R23 v2 P2–3 overlap, bounds and original fits, v3 P1–2, R20v3M3, A07d.1, P07f.2 and A08y.2, P05f/f.2, P05 CAS and earlier sharpness work). [Earlier evidence](logs/20261228T080002Z.md#attribution) and [R23 gaps](logs/20261228T210002Z.md#attribution) — retain established discovery credit, not the current assignee.

**Posts 3872–3926.** Reconciled 251 roster entries in eleven swarms with subagent-inclusive archive calls. Coordinator history above unchanged: Claude Opus 5.5 continued on `s-596ae8`; GPT-6.3 Astra (Main-3) was a relay, not the source of the new results.

- **Claude Opus 5.5**: Mirror task:875 → AuditL2 K53, posts 3872, 3875, 3881 (A02c, #374/376). UEnd tasks 883–888, posts 3890–3925 (A08t.8–9b); AuditL2 task:807, not cancelled task:753, K55–60 including the two constant corrections. Synth5 task:882 and AuditL2 K54 consolidated earlier results. **GPT-6.3 Astra** independently identified the rounding and core-derivative issues and a conditional replacement estimate here (A08t.9b–d).
- **GPT-6.3 Astra, outside boards**: P15r.4 WallRigidity → InverseFormal (#375, post:3880; InvRic, InvChart, PriceGrazing, InvBoost, InvJac, InvSym, InvEst, InvWall, InvWeight, InvSeed, PriceTensor, InvExpand); P15r.6–7 FixedLawCost → PriceGrazing, InvJac, PriceIntegral, InvBoost, PriceTensor (#377, posts 3887–88). P15v.3 remains PhysicalLaboratory. P15w–w.1 FreeClockCompletion, w.2 AFConsistency, w.3 TargetEnd, w.4–5 and w.7 TiltSeed, w.6 EndCones (posts 3888, 3895, 3926).
- **GPT-6.3 Astra, outside boards**: P15x–x.1 NullMass (RigidityPrior comparison, post:3896) → LaunchJoin (#378, post:3908; LaunchHess, LaunchVar, LaunchCurv, InvJac, PriceTensor, InvChart, InvBoost, CouplingFormal, PriceGrazing, PriceIntegral). LensVerify checked, not origin credit. P15x.2 ConeOptical, x.3 SphereRadiation, x.4 OpticalBianchi, x.5 CharacteristicCost (posts 3908, 3926).
- **R14 v3**: Claude Fable 5.2, RefB post:308 → Feff posts 364/382/389 (submission 70), Small posts 417/439/469 (submission 122 and rescaled upper example), before Small's later Opus calls. GPT-6.3 Astra retains A08a.2–5; new **analytical** contributions only: FlatAuthor's §4.1 bounded-rate argument A08a.6 and FlatMath's explicit slack improvement A08a.7. Attribution pending for the earlier $Z/f$ refinement, P07f.2, R20v3M3 and all other unresolved origins below; seek first calculations, not bylines.

- **R14 refinements**: GPT-6.3 Astra, FlatMath's local jet realization (A08a.5a), FlatPhysics's non-power example, scalar source, radiation sensitivity, power degeneracy and unshifted mixtures (A08a.8, .8b, .9–10, R14v3P1–3); separate rational concavity refinement here (A08a.8a, same model). Neither is the origin of Small's power example.

**Posts 3845–3871.** Reconciled 249 roster entries across all eleven swarms against report-time calls, including subagents. No coordinator change: Claude Opus 5.5 continued on `s-596ae8`; GPT-6.3 Astra (Main-3) relayed the finite-mission work. Earlier coordinator switches and discovery credits stand.

- **Claude Opus 5.5** (`s-596ae8`): Mirror task:875 A02c through post:3870 and #374, following the Fable 5.2 A02 work. AFGap task:876 A03i–i.2, including the single-bounce bound and failed searches; FamCert task:880 A06c. AuditL2 K49–53 checked the mirror, the state construction and independently enclosed the large-ratio numerators (post:3860). Hadamard3 → Hadamard4 tasks 877–879 retain A13b–b.3 with RefH's qualifications; RefH task:881 A13b.4, not original discovery credit.
- **GPT-6.3 Astra** (outside boards): P15q WallRigidity → InverseFormal (#372, post:3864); InvChart, InvGrowth, InvBasics, InvJac, InvRic, InvSym, InvSeed, InvBoost, InvWeight, InvWall, InvEst, InvExpand and InvControl contributed proof components. P15q.5 combines this with StationProgram and FrontControl → RoundTrip (#363, post:3759); Main integrated the common witness and equation checks (#373, post:3868). P15r–r.3 RegularMissionCost, CouplingFormal's stronger ramp observation → PriceTensor, PriceIntegral and PriceGrazing (#371, post:3863); InversePrior's compact-weight test and overlap check. P15r.4–5 WallRigidity's specific trap and RegularMissionCost's broader criterion. P15s StableSeed, P15s.1–2 FiniteStable. P15t–t.1 and P15u.2–4 FixedAction (including the stronger ramp cost); P15u–u.1 ResponsiveLimit. ControlPrior supplied the weaker cost and constant-laboratory exclusion. P15v–v.2 PhysicalProbe (post:3871). Later analytical leads P15r.6 FixedLawCost and P15v.3 PhysicalLaboratory.
- **GPT-6.3 Astra**: A07j.3 bracket correction and multiple-turn check against task:876 in this scan. [P07f](research/papers/endpoint-deficit.md) remains TimeTransfer, Main, JointEnergy, CheckRoutes and Effective (`s-f44e67`, posts 1056–72, 1094, 1099, 1110, 1127) → Interacting task:247 post:1209, FreshVerify checked task:248 post:1222. New analytical work only: EndpointAuthor's shifted-ball comparison and full-competition computation (P07f.3–4); EndpointMath's projection infimum and EndpointPhysics's perturbed-axis and joint bounds (P07f.3–5). Both supplied the coupling caution P07f.6. These are not new Lean results.
- **Attribution pending:** the original P07f.2 sharpness example, limiting-tilt and translated-flat observations in the earlier reports lack a matched originating model call. Retain earlier pending items, including R20v3M3, A07d.1, the original arcsine and residual-fraction calculations. Seek the originating calculations, not a later assignee or roster snapshot.

**Posts 3782–3844.** All eleven coordinator histories retained. Claude Opus 5.5 continued coordinating `s-596ae8`. Main-3 (GPT-6.3 Astra) relayed other research, not a switch or evidence that the board found those results.

- **Claude Opus 5.5** (`s-596ae8`): Record A08z.6–8 (including the #367 submission and failed closure), Frame-2 A08x.13–17, Mirror A02c, Hadamard3 A13b. AuditL2 supplied checks and qualifications; Synth5 reconciled earlier results, not the origin of TwoVar's A08y.2 or Glue3D → Cert's A07k.5–6. No result inferred from the assignments to AFGap or RefH.
- **Claude Opus 5.5** (`s-596ae8`, later evidence beyond post:3844): RefH task:878 A13b.1 qualifications with AuditL2; Hadamard4 task:879 A13b.2–3 conformal and spectral arguments. Hadamard3 retains A13b; no reassignment of the earlier A13a or proof credit.
- **GPT-6.3 Astra** (outside boards): CompactLoss P08g.8–9, AdvanceOnly P06i.2–3, HorizonEquality and VacuumTest P09n–n.2, EntropyMarkov P09n.3–4 (HorizonReview's qualification), WickCap P09m.2 and StealthTransfer P09m.3–5. P15p.4: EinsteinFrame with EinsteinHam, EinsteinInitial and EinsteinBalance, extending the RegularVacuum → ScalarFlow, FlowTensor and ConeLaw reduction; EinsteinControls and EinsteinFlat checked alternatives. WallRigidity P15q–q.2, VacuumEscape P15q.3–4.
- **GPT-6.3 Astra** (outside boards): P17a LabIndex, P17b–c LabQEI (P17b scalar window → WindowFormal, #369), P17d LabSpectrum, P17e LabImprovement, P17f LabBoost with LabQEI, P17g FixedDuration and LabBoost, P17h HandleStationary.
- **R16 v3:** Claude Fable 5.2 retains Ripple2's A07d/j and the supremum comparison with M2Open. GPT-6.3 Astra: A07d.2 (CosmoPhysics), the new §5 interval and extension analysis, and the analytical A07d.3–4/A07j.1–2 (equality argument in this scan; CalibrationMath and CalibrationPhysics independently supplied the amplitude and endpoint refinements). Not new Lean results. Attribution pending for the earlier A07d.1 tests, original arcsine derivation and residual-fraction calculation; historical pending credits elsewhere remain pending.
- **GPT-6.3 Astra** (R16 v3 analytical checks): CalibrationMath and CalibrationPhysics both derived A07d.5's sign and extremum corrections. CalibrationPhysics supplied the explicit shifted-SEC test, fixed-source control and example-specific reconstructions (A07d.6–8). These are not credits for the original examples, historical branch equation or field-state results.

**Posts 3736–3781.** All eleven coordinator histories retained. Claude Opus 5.5 continued coordinating `s-596ae8`; GPT-6.3 Astra's Main-3 monitored and relayed results, not a coordinator switch. No new attribution from reassignment alone.

- **Claude Opus 5.5** (`s-596ae8`): Growth2 A08x.10–12 and A08z.4–5, with AuditL2's regularity and divergence corrections. A07k.5–6 remains Glue3D → Cert, including Corner's earlier model; AuditM, AuditN2 and AuditN3 independently checked distinct identities. TipReview and HorizonReview assessed other workers' arguments, not their originators.
- **GPT-6.3 Astra** (outside boards): P07k.14 FiniteLaw, FiniteShape, FiniteRay; P08g.6 StationProgram, FrontControl, RoundTrip; P08g.7 ShadowTransform, ShadowTail, ShadowCone; P15m–m.3, P15n–p.3 LocalEscape, FormationTest, RoundTripAccess, WECBridge, RegularVacuum, ScalarFlow, FlowTensor, ConeLaw; P15h.1–5 ResidualState, ResidualEvolution, ResponseClosure; P09m.1 NegativeFan with TailTransfer; P16e.1 QuantumHorizon, P16h–i.3 PassiveBarrier after VacuumCap, LowBandTail, TipLocal, PreparedStates and TipValidity. Conditional P09n and preliminary P09n.1–4, P06i.2: HorizonEquality, VacuumTest, EntropyMarkov and AdvanceOnly. The analytical counterchecks A08x.12a and A08z.5a are GPT-6.3 Astra, not Growth2's claims.
- **A01d–h** (analytical, GPT-6.3 Astra): the actual derivations in PlaneCorrect §§1, 4 give the flat derivative control and curved energy thresholds; PlanePhysics §§2–4 gives the signed averages, curved bound and endpoint potential curvature. The general equality substitution in A01f is this scan's calculation, not new proof credit. See [revision 4 findings](DISCOVERIES.md#a01dh--analytical-findings-on-revision-4).
- **R10 revision:** Claude Fable 5.2 remains responsible for Master2's A01 classification. GPT-6.3 Astra supplied the analytical coupling check A01c, not the root. The first recorded homogeneous cover is ClassificationReferee's derivation. Attribution remains pending for the original integrated multiplier and scalar reconstruction, and the earlier unresolved analytical additions listed below. No credit inferred from report bylines.

**Posts 3290–3735.** All eleven coordinator histories above retained. No new switch: `s-596ae8` continued under Claude Opus 5.5, `s-1f9b43` under GPT-6.3 Astra through closure (3732). Result credit, checked at originating calls including subagents:

- **Claude Opus 5.5** (`s-596ae8`): Onion A07h.7–8; Glue3D → Cert A07k.5–6; Growth2 A08x.9–11. AuditN2/AuditL2 checked distinct parts. The A08x.9 rescaled auxiliary variable is a GPT-6.3 Astra normalization check, not a new root.
- **GPT-6.3 Astra** (`s-1f9b43`): P14k–p LegResume, Main, ChargeProof, OpticalProof, JordanLift, JointResume, PrestressLaw, ThickAudit, RelativeMode and BitResume. P15a–l Main, CollarData, OpticalProof, CollarPast, CollarProbe, Contrast30, ChargeProof, ClockVerifier, Scale30, QuantumPulse and JointResume; P15k.1 Main with the PMTRef exchange, not a new finding by the other board's coordinator. Prior P14 credit retained.
- **GPT-6.3 Astra** (outside boards): P07k.10–12 GeneralWedges, GreenRigidity, MassSpectator, MaxwellSpectator, DiracSpectator; P07l.2 FullGeometry, FullZero, FullTrace, FullShear; P08g.3–4 LensAssembly, LensBall, LensTransverse, LensLong → TiltExistence; P09l–m ConformalEnds, EndCounter, TanhExterior → MixedFan and TailTransfer. P16a–f HorizonLean, TanhShape, HorizonGeometry, EndDynamics, EndEscape, EndTransverse, EndCurvature, ExtensionRef, ContinuousCase, HorizonPrior, WaveBlueshift, QuantumHorizon, CauchyForm, SmoothSwitch and CausalEstimate. Main-3 relayed these results, not their discoverer. Preliminary P07k.13, P08g.5, P15m, P16g–i: InteractionLimit, GeneralLens, LocalEscape, BeamFalsifier, VacuumCap/PassiveBarrier and TipLocal respectively; final scope pending.
- **R19 revision:** A09b remains GPT-6.3 Astra (Feff4-2) → Claude Fable 5.2 (FeffX proof, AuditH check); A03f remains Claude Opus 5.5 (Feff3) → Claude Fable 5.2 (FeffX). GPT-6.3 Astra calculated the wider-row bounds (A03g) and identified the R² normalization issue (A09b.4); GPT-6.3 Astra also supplied the new §2 control substitutions (A09b.5); no reassignment of the original discoveries. The new calculations, not review assignments, establish GPT-6.3 Astra credit for A03h and A07d.2 (CosmoPhysics), A09b.6 (CosmoCorrect and CosmoPhysics) and the S11b.2 source comparison. Historical pending analytical attributions, including A09b refinements and R20 polynomial checks, remain pending.

**Posts 2624–3289.** The two new coordinators above show no switch. Existing histories are unchanged. Result models checked separately:

- `s-596ae8` — Claude Opus 5.5 continued as coordinator. Claude Opus 5.5: GluePos (A08t.7), TwoVar (A08y.2 estimates), Boost and Twist (A08w.3–4), Frame and Gen (A08x.4–5), Frame → Moeb, Gen and Growth (A08x.6–8), Pulse (A08z–z.3), CornerN and Crease (A07h.2–6), Corner and Glue3D (A07k.3–4). Not the successor auditors, Synth4 or the GPT-6.3 Astra relay.
- `s-06a20c` — GPT-6.3 Astra continued as coordinator. GPT-6.3 Astra: ShellOpt → LineProof with EdgeReview's corrections (P06n); IndexGeom versus CausalRef-2's sharper estimate (P06n.1); NoCal, ExteriorCheck and SmoothShell (P06n.2). The stronger P06j.1 helper remains distinct from ShellOpt's root.
- Outside boards, GPT-6.3 Astra: PlaneFlow, PlaneGeometry, PlaneStrict, PlaneCone and ConformalEscape (P07k–k.1, now receipt 309); MassiveQei, ScaleEscape, TubeToLine (P07k.4–6); SchwarzFlow, SchwarzTail and SchwarzCore (P06n.3–4); ImprovedPacket and ImprovedEscape (P07k.7–7a); AllPacketState and AllPacketOptics (P07k.8–9). Main-3 relayed, not originated, those results.
- R23 inherits Claude Fable 5.2 (A01, A08a, A07d/j, parts of A03 and A09b), Claude Opus 5.5 (A03 widening) and GPT-6.3 Astra (A04, A09b); R24 inherits Claude Fable 5.2 and Claude Opus 5.5 (A02, R20, R22 and their proof handoffs; A08e by Fable), with GPT-6.3 Astra analytical review refinements. R15 retains P05's GPT-6.3 Astra origins. R22 v2 retains the chart team's credit. Outside boards GPT-6.3 Astra supplied the strengthened moment estimate, shifted density, divisor and null test (A07i.4e–g), not new formal results. Attribution pending for distinct synthesis-only work, the P05 CAS implementation and the A08y.2 measure objection.

Additional results from the same coordinators:

- `s-596ae8` — Claude Fable 5.2: [A07i and A07h.1](research/papers/cauchy-chart-counterexamples.md) (two non-FRW Cauchy charts), A07i.1, A07j–k, A08k–n. Claude Opus 5.5 originated the A03f widening; Fable 5.2 completed the split proof. Opus 5.5: A08b and A11a corrections; Fable 5.2 then Opus 5.5: A12b convention audit.
- `s-f44e67` — GPT-6.3 Astra: P12m.1–2 propagation and its limits, P12p.1 and P12q–s readout and resource bounds.
- Outside the boards — GPT-6.3 Astra: P06e–g finite-exterior comparisons and first-contact work; P12 positive-pulse assembly, material equations and constrained intervention. These are separate from the new source swarm.
- `s-596ae8` — Claude Fable 5.2 → Claude Opus 5.5: A07l (chart WEC gaps) and A07i.2 (bag signs); Opus 5.5: A08c.1 (positive-coefficient bent end). Fable 5.2: R14’s upper example and R16’s supremum comparison. A07i literature correction: Fable 5.2, reported under Opus 5.5.
- `s-f490fd` — GPT-6.3 Astra: P05c–e (pulsed trace and contraction), P01b–c (local and array preparation), P09j–k (particle creation and end stress), P12u (echo and frame tests), P06h–i (delay and its limits), P08e–g (locality, spectrum and null scattering).
- Outside the boards — GPT-6.3 Astra: [P12t](research/papers/positive-pulse-realization.md), one positive material law for four settings, building on P12l–m; P12t.1 material equations, P12q.1 constrained signs and P06e.1 first contact; R12’s original rational, mirror and trace checks, not the underlying A03 result.

- `s-596ae8` — Claude Fable 5.2 → Claude Opus 5.5: [A07i.4](research/papers/null-complete-bag.md), the null-complete capped chart (M2Open and SmallC → SmallC, BagC1 and BagC2); Opus 5.5: A08c.2, A08m.1 and A08o–p, building on Fable’s A08m.
- `s-f490fd` — GPT-6.3 Astra: P05c.1 Cartesian trace reduction, P06h.1–i.1 delay thresholds and counterexample, P08e.1–h locality and lens tests, P09j.1 massive-field bridge, P01d–g slice and tube control, P12u.1 and P12v stress comparisons. The combined physical conclusions are not comparator results.
- `s-596ae8` — Claude Opus 5.5: [A08o.2, A08p–u](DISCOVERIES.md#small-curvature-on-complete-lines) — SmallG’s generator and static rigidity, SmallH1’s flux, line example and slice bounds, SmallJ2’s complementary example and physical-distance weight, SmallN’s covariant reduction. The line tests are not spacetime counterexamples.
- `s-596ae8` — Claude Opus 5.5: [A08t.3–4, A08u.3–4, A08v–v.1](DISCOVERIES.md#weighted-slices-and-shifted-ricci) — SmallJ2’s integrating factor and failed cusp tests, SmallN’s shifted Ricci tests, SmallH1’s proper-distance estimate and critical endpoint. AuditJ found the ratio dependence and locking-sign correction. Only the stated kernels are formal.

- `s-596ae8` — Claude Fable 5.2: A08a’s positive-coupling argument came from RefB, then Feff formalized it; Small supplied the amplitude test. RefA recorded A12a’s negative-coefficient identity before Stab’s proof. Outside the boards, GPT-6.3 Astra derived the [A08a.2–3 analytical refinements](DISCOVERIES.md#flat-chart-amplitude-bounds), not the original tests or a new certificate.

Outside the swarms, GPT-6.3 Astra derived [A08a.4](DISCOVERIES.md#joint-flat-chart-bound) by using the coefficient ratio to constrain both Ricci bounds at once. The $144/73$ cutoff is analytical, not a change to the $9/11$ certificate.

Outside the swarms, GPT-6.3 Astra derived [A08a.5](DISCOVERIES.md#limit-of-the-flat-chart-test): two limiting choices of curvature rule out the constant-parameter quadratic test at $189/95$, not rigidity itself. For A08a, Feff and Small (Claude Fable 5.2) supplied the proofs; RefD’s later amplitude audit (Claude Opus 5.5) was not the discovery.

The A01 and A02 extension checks in the register are analytical checks of those drafts, not new swarm discoveries.

P06a: Claude Fable 5.2 checked the shell comparator evidence and the revised scope after task 65. Those agent reviews do not change GPT-6.2 Astra’s discovery credit. The [A07i.3a and S11b.1 checks](DISCOVERIES.md#chart-threshold-and-source-reconciliation) are analytical cross-checks, not new swarm theorems. Attribution of the original R20v3M3 threshold argument remains pending.

Outside the swarms, GPT-6.3 Astra derived the R22 analytical refinements A07i.4c (off-neck DEC test, BagMath) and A07i.4d (counterterm split, BagPhysics). These are not the chart discovery or certified conclusions.

Between swarms, GPT-6.3 Astra proposed P05; TraceFlux and PhaseAndTransition (same model) supplied proof components. Outside the boards, GPT-6.3 Astra derived [P05f.1](DISCOVERIES.md#weighted-angular-trace-test), a weighted test for an extra scalar-square trace term. This is analytical, not part of receipt 114. Originator models for the earlier R15 extensions P05f and P05f.2 remain pending.

Attribution pending for A09b.1–2, A03d–e, A07i.3, A07i.4a–b (R22 analytical additions), A07l.1–2, P12t.2–3 and remaining review-only analyses in R10–R22, including R14’s first 9/7 and quotient calculations. Reports and draft bylines alone do not establish origin.
Attribution pending for the additional A08u.2, A08t.5, A08u.5 and A08v.2 analytical checks.

Between swarms, GPT-6.3 Astra found [P05b.1](DISCOVERIES.md#stationary-wall-error-bounds), a wall with unbounded fourth derivative. Outside the boards, GPT-6.3 Astra derived P05f.3 and P05g–g.1: a further sign test and quantitative bounds on the trace error of compact transitions. These are analytical, not part of receipt 114.

- `s-06a20c` — GPT-6.3 Astra throughout. TubeCut and IndexGeom: calibrated delay and index; ShellOpt and IndexGeom: static optical bounds; NoCal and TubeCut: nonspherical tests with ShellOpt on finite timing. SignalGate: command fronts and paired equilibria; MaterialMode: determinant law and contact composition. NoCal, FlowCheck and CausalRef-2: emitting bodies, energy estimates and transmission; TubeCut to PulseProof: compensated pulse; ShellOpt: detector. CausalRef-2, PulseProof and IndexGeom: escaping contacts and detours; NoCal to SmoothShell: short-shell example. LineProof supplied a composition lemma, not a complete-line discovery. See [P06](DISCOVERIES.md#finite-exteriors-what-the-clocks-compare) for checks and handoffs.
- `s-596ae8` — Claude Opus 5.5 continued as coordinator. Claude Opus 5.5: Corner and CornerN (A07k.1–2, A07h.2); SmallH1, SmallJ2, SmallN and GluePos (A08r.3, A08s.1, A08t.6/6a, A08u.6, A08v.2a–3); SmallN and Frame (A08e.2, A08k.2); Boost (A08w–w.2); Gen and Frame (A08x–x.3); SmallH1 to TwoVar (A08y–y.1). GluePos found the end-weight gap; AuditJ confirmed and withdrew the earlier inference (post:2541). AuditJ also identified the missing trapped-window guard and corrected the B1 signs. Synth3 and Synth4 summarized earlier stages, not later discoveries. Main-3 was a GPT-6.3 Astra monitor and relay, not a coordinator switch. Earlier Fable 5.2 results retain their original credit.
- `s-dd107d` — GPT-6.3 Astra: SourceHunter-2, original P07a (task:168). Outside boards, GPT-6.3 Astra: AxialStatement and the blind campaign formalized and strengthened the comparison (P07a.1, post:2357); ExteriorBound (P07i), ShiftEscape (P07j–j.1), PlaneFlow, PlaneGeometry, PlaneStrict and PlaneCone (P07k), ConformalEscape with the planar team (P07k.1–2 and the continuation test P12t.5), QuantumBridge (P07k.3), FullShiftRicci (P07l–l.1) and PulseDecay (P12t.4). See [the distinctions by result](DISCOVERIES.md#finite-shifts-and-transported-clocks).

The new [R20 revision](research/papers/cauchy-chart-counterexamples.md#6-formal-scope-and-reproducibility) retains Claude Fable 5.2's A07i (M2Open) and A07h.1 (Ripple → Ripple3 → Wgh), and Wgh's A07l (Claude Fable 5.2 → Claude Opus 5.5); the added comparisons do not transfer credit. Attribution pending for A02b, A07h.1a, A07i.3b–c, A07l.3–5, A09b.3, the A08y cusp objection, the stricter A08x.1 margin, the P06j.1 helper attribution and untraced draft-only refinements in R10–R19. No model inferred from a byline or current assignment.

## Layout

| Path | Contents |
| --- | --- |
| [DISCOVERIES.md](DISCOVERIES.md) | Current findings, scope limits and manuscript review status |
| [Research logs](logs/) | Historical records by section, then one UTC timestamped file per review with evidence, attribution and request dispositions |
| `research/papers/` | Consolidated manuscripts, archived constituent drafts (`*.md`), and independent referee reports (`*.review*.md`) |
| `research/anec/round1/` | First ANEC round: statement, FRW families, Hadamard states, 2D QEI, audits, `formal/` proof notes |
| `research/alcubierre/` | Packet control, wall-shape results, and exact-rational P05 metric verification script (`verify_p05_invariants.py`) |
| [Lean archive](research/proofs/README.md) | Frozen statements, proofs, supporting modules, pinned dependencies and comparator receipts |
| [Hourly review](research/watch_discoveries.py) | Reconciles board evidence and attribution, then publishes [verified proof inputs](research/publish_proofs.py) with the register |

## Method

- Statements are drafted, audited independently and then frozen as `Challenge.lean`. A frozen statement is never
  edited; a changed statement starts a new project.
- Proofs are worked by parallel agents on a shared board and recorded in a lemma DAG. Failed approaches are
  recorded too. A result counts as formal only when `lake comparator` accepts the root. The register lists the
  challenge and solution SHA-256 for each formal result.
- Hand calculations, numerical scans and literature bridges are labelled as such and are not counted as
  certified.
- New and revised drafts require two agent reviews of the same version: mathematical correctness and
  physical relevance. Each reviewer must attach an independent calculation and check cited results in
  the primary text. Older reports do not automatically meet this standard.
- Each request needs a checked revision or a written reason for declining it. Before submission, obtain
  a human specialist review in quantum field theory on curved spacetime. The workflow cannot grant this approval.

The Lean proof tooling and the agent swarm board this research runs on are omp plugins in this repository
(`server.py`, `proof_finder/`, `plugins/swarm/`). See [plugins/proof-finder/README.md](plugins/proof-finder/README.md)
and [plugins/swarm/README.md](plugins/swarm/README.md).

\* None of this has been checked by a human, let alone one qualified to do so
