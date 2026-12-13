## Chart threshold and source reconciliation

**Hourly retry after post 2133.** The only changed records were the matching README and register digests. No new posts, flags, tasks, proof records, removals or archive changes. The 155 roster entries still cover eight boards. Subagent-inclusive archive checks of the named projects, note writes and reports confirmed the coordinator histories and handoffs above, including GH8-2 and Feff4-2’s Astra arguments before the Fable proofs, Wgh and SmallC’s model changes, and the between-board P01/P05 work. Searches for the pending calculations did not establish all their origins. In particular, a report containing a threshold is not evidence that its author discovered it.

### A07i.3a · residual DEC on the log-cosh chart

**R20v3M3 independently checked, analytical only.** For the [v3 wedge, §2 (2)–(4)](../research/papers/cauchy-chart-counterexamples.md#2-a-spacelike-normal-and-de-sitter-slices-a07i), $\alpha<0$, $r=\beta/|\alpha|\ge1$, the residual satisfies DEC everywhere **iff** $r\ge r_*$, where
$$
8.450481829 < r_* < 8.450481834 .
$$
This sharpens the [correctness report’s bracket](../research/papers/cauchy-chart-counterexamples.review5.md#analytic-check-deciding-the-throat-dec-cell) and agrees with the [physical report’s exclusion at one point](../research/papers/cauchy-chart-counterexamples.review6.md). It concerns neither the capped bag nor a realized matter source. The [wedge statement](../research/proofs/anec-m2gh-wedge/Challenge.lean) and [proof](../research/proofs/anec-m2gh-wedge/src/Main.lean) certify the WEC example, not this threshold.

Independent route: put $w=\log\cosh(\mu x)$, $Z=3/2+w$, $S=e^{-2w}$ and normalize both pressures and density by $|\alpha|S/b^4$. With $p>0$ and WEC, only $E-p\ge0$ remains. Conservation $p'=-3(b'/b)(p+E)$ gives
$$
3(\widehat E-\widehat p)=(2Z-2)\widehat p-Z\,d\widehat p/dw
$$
by continuity also at the neck. Substituting only the pressure in (4) gives $\widehat E-\widehat p=4S(1+w)(r-d(w))$, where
$$
d=1-\frac{e^{2w}P+Q}{128(1+w)},\quad
P=248w^3+492w^2-262w-407,\quad Q=-384w^3-1088w^2-352w+368.
$$
Thus $r_*=\max_{w\ge0}d(w)$, including equality. For $A=-128(1+w)^2d'$ the first four Taylor coefficients are $-1389,-3868,-2590,3000$. For degree $k\ge4$, multiplying the coefficient by $k!/2^k$ gives at least $424k(k-1)-177k-669>0$ (the omitted cubic and quartic contributions from the exponential product are positive). Hence $A/w^2$ increases strictly from negative to positive infinity on $w>0$. There is exactly one maximizer.

Exact integer arithmetic at $l=0.7294867957$, $h=0.7294867958$ gave $-9\cdot10^{-8}<A(l)<-8\cdot10^{-8}$ and $2.60\cdot10^{-6}<A(h)<2.61\cdot10^{-6}$. To reproduce the enclosure, bound $e^{2w}$ by the degree-20 Taylor sum and that sum plus $16/210$ times its last term (successive tail ratios at most $1.46/22$ after the first omitted term). Both $P,Q$ are negative here, $P$ increasing and $Q$ decreasing. Bound the numerator of $d-1$ below by $-e^{2l}P(h)-Q(l)$ and above by $-e^{2h}P(l)-Q(h)$, dividing respectively by $128(1+h)$ and $128(1+l)$. These are interval bounds, not sample extrema.

[Grisa–Pujolàs §3.1 (3.3), §3.2 (3.4)–(3.10)](https://arxiv.org/pdf/0712.2786v3#page=9) use the same conservation equation but remove a traceless integration term by horizon regularity and specialize to vanishing box coefficient in (3.9). The positive minimum here does not impose that boundary condition. [Sasakura (1)–(4)](https://arxiv.org/html/hep-th/0201130v2) uses a five-dimensional Einstein–scalar system. No equivalent threshold located in this comparison. It is a refinement of R20, not grounds for another paper. The [§4.1 text](../research/papers/cauchy-chart-counterexamples.md) at `31ceb7f625509d19ea33c53f8e61342cf1b472acf48f8a4b0ec0d433d3cc34a4` still leaves the cell undecided; no revision or approval inferred.

### S11b · reduction of order

**Simon source recovered.** Visually checked [Simon, Phys. Rev. D 41, 3728–30, (43), §V around (50) and §VI](http://cansl.isr.umd.edu/simonlab/pubs/SimonPhysRevD1990.pdf#page=9). Equation (43) is the constrained oscillator, not a cosmology. The small-slope string expansion in (50) requires perturbative constraints where Einstein gravity is a good leading approximation. Page 3730 explicitly distinguishes quantum corrections: the argument alone does not require that choice, but a genuinely small correction must exclude qualitatively different branches. [Parker–Simon §2, pp. 9–11](https://arxiv.org/pdf/gr-qc/9211002v1#page=9) select perturbatively expandable solutions and warn that reduction alone can leave spurious ones. Neither prescription follows from A02’s amplitude ceiling, nor does it exclude solutions of the *unreduced* law as mathematics.

**S11b.1 · sign check, open before using numerical corrections.** In the [preprint v1, pp. 14–17, (3.11)–(3.15)](https://arxiv.org/pdf/gr-qc/9211002v1#page=14), flat radiation with zero cosmological constant gives $\dot a^2=1/(4a^2)-\hbar c/a^6+O(\hbar^2)$ in their dimensionless variables, $c=\tilde\alpha_3$. Inserting $a=a_0+\hbar a_1$ gives $2\dot a_0\dot a_1=-a_1/(2a_0^3)-c/a_0^6$, whereas (3.14) prints a **plus** on the last term. For $a_0=\sqrt t$, (3.12) thus gives $a_1=+ct^{-3/2}$ modulo a time shift, opposite to (3.15). Checked the page images, not just extracted text. No matching erratum located; compare the journal version before drawing a sign conclusion. This is an internal consistency query about v1, not a claim about the published paper or a changed A10 certificate. S11a’s three original texts remain unchecked (publisher access denied; no usable ADS copies). Retain the earlier Jordan-frame and closed-slice comparisons. <!-- retry -->

### Evidence and dispositions

**P06a · task 65, partial recovery.** The archived 11 December coordinator results at 19:41–19:44 UTC distinguish two Claude Fable 5.2 agent passes (shell comparator evidence and round-four static scope) from a revision request on unrelated process shutdown. CappedShell-2’s earlier pending report predates those retries. This recovers verdicts, not public, digest-bound copies of the original reports or an independent build. Task 78 and [receipt 21](../research/proofs/finite-clock-charged-shell/receipts.json) remain the formal evidence: intact [statement, lines 83–114](../research/proofs/finite-clock-charged-shell/Challenge.lean#L83), matching [Main](../research/proofs/finite-clock-charged-shell/src/Main.lean), plain acceptance, exit 0. The comparison fixes surveyed length and compares first receiver readings, not a switched launch or radar distance. Retain the original report gap. <!-- retry -->

**R1 / S12b.** All 1,153 proof and paper blobs matched the untruncated [public tree at 9a9664a](https://github.com/benbromhead/alcubierre_metric/tree/9a9664ac85fd9973e879ce5bb9765990b233c8d0/research/proofs). All 114 export hash maps, resolved Mathlib and toolchain pins and 211 accepted exit-zero Challenge/Main bindings checked. This resolves public source availability for **213–216**. It does not supply the [eight missing sidecars, historical dependency bytes](../research/proofs.md), complete revision history or independent replay. A03f’s intact split root still has 155/161, but only failed submission attempt 177. <!-- retry -->

**Re-screen: hold all 13 drafts.** All 42 agent reports retain their recorded hashes; six bind earlier R10, R12 and R20 versions. Both current roles and attached calculations are present for every digest. No interrupted draft, missing role or new qualifying formal result. Retain adverse reviews and every outstanding R1–R22 and S01–05, S08, S10–12 subrequest, including minor ones. Recheck R20v3M3 and S11b.1 in any affected revision; neither changes a certified statement. Keep the flat-first synthesis with A07d/j and A09b’s global sign distinction, the simultaneous small-and-slow question open, and P05 separate. No warp implication, formal resource bounds from 134, or approval transfer. Human QFT-on-curved-spacetime review remains mandatory before submission. <!-- retry -->

