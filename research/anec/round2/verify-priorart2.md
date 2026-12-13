# verify-priorart2.md — task #350 (VerLit2): independent check of priorart2.md

Method: every arXiv source was downloaded by me as PDF and read with pdftotext (24 papers + 8 leads; copies in /tmp/v350); INSPIRE via its REST API. Line numbers below are pdftotext lines of those copies. I did not use Lit2's notes. Verdicts: CONFIRMED / WRONG (correction given) / NOT CHECKABLE. Physics comparisons I make are tagged INFERENCE.

## 0. Outcome
- 1 wrong location: Kontou–Olum 1507.00297 "§VI (Discussion)" is **§VIII Conclusions** (§VI is "The inequality"). The quotes themselves are correct.
- 1 classification must change: the dS₃-sliced wormhole is listed as NO PRIOR ART FOUND for "the metric class dx² + b(x)² g_dS₃". The **geometry is published**: the Lorentzian Hawking wormhole (Culetu 1990–2010; Bachelot 1601.03682) is a conformally flat, globally hyperbolic wormhole with a dS₃ throat. Downgrade to PARTIAL (details §2). Not found: that class as a solution of the anomaly / R + R² equations, or any ANEC integral on it.
- 3 imprecise locations (content right): see rows 9, 13, 17.
- Everything else checked: CONFIRMED. No attribution was found to misstate what a source contains.
- Other four NO PRIOR ART FOUND items: my own queries (§3) found nothing.

## 1. Attribution table
| # | attribution in priorart2.md | verdict | evidence / correction |
|---|---|---|---|
| 1 | GO 0705.3193 §I, Condition 1 and "We conjecture that all semiclassical systems obey…" | CONFIRMED | lines 63–65, inside §I (38–115) |
| 2 | GO §II quote (chronal at second order; "Almost all first-order perturbations obey the generic condition"; mixed states "cannot be sure") | CONFIRMED | lines 139–148, §II starts 116 |
| 3 | GO §III: Visser violation needs Ω ~ exp(2880π²), "cannot contribute to a self-consistent spacetime" | CONFIRMED | lines 182–192 |
| 4 | Urban–Olum 0910.5925 §III eq. (37) ω, "a and b both much less than one" | CONFIRMED | lines 421–424 |
| 5 | 0910.5925 anomalous terms 2β(R̄_ac R̄^c_b − R̄R̄_ab), β = −1/5760π² the ⁽³⁾H-type coefficient | CONFIRMED | eq. (28)–(33): T̄ = Ω⁻⁴T − 2βH̄ − (γ/6)Ī, β eq. (29), γ = −2β |
| 6 | 0910.5925 eq. (42): ∫T̄_vv dv = 16β√(2π) a(b − 2a)/r³, negative for b > 2a | CONFIRMED | line 450 reads (16β√(2π)/r³)(ab − 2a²); "The constant β < 0. We can choose 1 ≫ b > 2a" |
| 7 | 0910.5925 abstract ("all geodesics in conformally flat spacetimes are achronal…") and §V quotes | CONFIRMED | lines 16–17; 559, 566–570 (§V Conclusion) |
| 8 | Urban–Olum 1002.4689 §IV eq. (22) and the sentence on T^classical / T^quantum; "no violations of 'self-consistent achronal ANEC' are known" | CONFIRMED | lines 306–313, §IV Discussion starts 294; same construction in §III "Curvature anomaly" (198) |
| 9 | Kontou 2405.05963 §3.4 on Visser's violation | CONFIRMED, wording | §3.4 (709–864) says "an enormous dilation or an enormous contraction that is not compatible with self-consistent semiclassical gravity"; exp(±2880π²) and "cannot contribute…" are GO's words, not Kontou's |
| 10 | Kontou §3.4 and §7: no violation known; §5.2 on the HPS wormhole ("doubtful…") | CONFIRMED | line 861 "free of violations"; §7 line 1531 "No counterexamples to the self-consistent achronal ANEC"; lines 1190–1195, ref. [90] = Hochberg–Popov–Sushkov PRL 78, 2050 |
| 11 | Dorau–Much 2509.10137 §1 "no violations of this condition are currently known" | CONFIRMED | lines 113–114 (v2, 27 May 2026), Introduction. Journal reference not checked |
| 12 | Kontou–Olum 1212.2290 §VI eqs. (67)–(69) | CONFIRMED | lines 761–777: G_exotic = 8π l_P² T_exotic; \|T_exotic\| ≲ l⁻²\|G_exotic\|; \|T_exotic\| ≲ (l_P/l)²\|T_exotic\| "which is impossible since l ≫ l_Planck". The paper calls (68) "a reasonable conjecture" and "just schematic" |
| 13 | Kontou–Olum 1507.00297 "§VI (Discussion)": "no spacetime that obeys NEC can be perturbed…", "…remains an open question" | **WRONG location** | quotes at lines 1481–1482 and 1500–1501 are in **§VIII Conclusions** (starts 1464). Theorem and tube hypothesis: §II, lines 82–117 |
| 14 | Ishibashi–Maeda–Okamura 2512.00503 §4 eqs. (4.12)–(4.14), abstract | CONFIRMED | the stress tensor is eq. **(4.13)** alone: δ⟨T_μ^ν⟩ = −(εL³m̂²/64πG₅ℓ⁴)[1 + (m̂² − 2)(ψ(p + ½) + γ_E − ½ ln 4ℓ²μ²)]H_μ^ν; (4.12) are the bulk expansion coefficients (a₂ contains ψ(p + ½) + γ_E); (4.14) is ψ(p + ½) = ½ ln(−m̂²) − 7/(6m̂²) + …. Abstract sentence at line 31–32 (v3) |
| 15 | FW gr-qc/9602052 §I quotes; §IV D reduction of order; §V "actually fails" | CONFIRMED | first-order vanishing §I A; "we did not attempt to do this" §I C; §IV D heading; §V opening paragraph |
| 16 | FW §VII C: second-order vacuum polarisation "is not explicitly known"; ANEC integral of (7.21) "should always be nonnegative. We conjecture that this is the case." | CONFIRMED | §VII C "Second order vacuum polarization", last paragraph before §VIII |
| 17 | Craps–De Jonckheere–Koshelev 1407.4982 §2 cosh sentence; [21] = BMS | CONFIRMED, sharper location | **§2.3** "Bouncing solution", lines 289–300; [21] = Biswas–Mazumdar–Siegel hep-th/0508194 |
| 18 | BMS hep-th/0508194: cosh bounce in R + R² needs ghost-like radiation and a cosmological constant | CONFIRMED, sharper location | **Appendix B** "Cosine Hyperbolic Bounces in R + c₀R² gravity", eqs. (B.1)–(B.3): 1/w = 6c₀, 4Λ = 6w = 1/c₀, radiation term −(9/2) sech⁴ < 0; quoted phrase in §4 after eq. (4.6) |
| 19 | Parker–Simon gr-qc/9211002 abstract and §2 | CONFIRMED | abstract lines 23–25; §2 lines 340–341 ("not analytic in the expansion parameter"), 366–367 ("performed iteratively"); "non-perturbatively expandable" is §1, line 124 |
| 20 | Anderson PRD 29, 615 (INSPIRE 201920) abstract | CONFIRMED (abstract only) | full text NOT CHECKABLE (APS) |
| 21 | Suen PRD 40, 315 abstract | CONFIRMED (abstract only) | INSPIRE abstract; full text NOT CHECKABLE |
| 22 | Fabris–Pelinson–Shapiro gr-qc/9810032 bounce section | CONFIRMED | §4 "Numerical study and solutions with bounce", lines 405–449 |
| 23 | Hochberg–Popov–Sushkov gr-qc/9701064 abstract | CONFIRMED | lines 25–32 |
| 24 | Mehdizadeh–Ziaie–Lobo 2509.04049: no "achronal", "ANEC", "averaged" | CONFIRMED | 0 matches in the full text |
| 25 | Cadoni et al. 2503.14214 abstract | CONFIRMED | lines 8–10 |
| 26 | Iizuka–Ishibashi–Maeda 2008.07942 §6–7 | CONFIRMED | §6 example lines 1138–1146; quoted sentence in §7 Summary, lines 1206–1210 |
| 27 | Ishibashi–Maeda–Mefford 1903.11806 abstract | CONFIRMED | lines 19–22 |
| 28 | Pravda et al. 1606.02646 abstract (one PDE for a conformal factor; constant R) | CONFIRMED | lines 25–34; eq. (14) |
| 29 | Sengupta 2612.06922, Matsui 1806.10339, Galanda et al. 2604.01047, Arrechea et al. 2212.09375 abstracts | CONFIRMED | abstracts read; none contains an ANEC statement |
| 30 | INSPIRE counts: GO 135 citations, none after 2611.24227; BE 13 and 11; FW 347; full text "self-consistent achronal ANEC" 16; title query 0 | CONFIRMED | re-run today; the "achronal ∧ trace anomaly ∧ semiclassical after 2007" query returned 29, not 30 |
| 31 | Lean item (HF comment on 2608.28433, Physlib) | NOT CHECKED | no source fetched; no claim depends on it |
| 32 | Gao–Anderson–Link 2308.11040, Cesar e Silva–Shapiro 2012.10554 (k = +1 remark) | NOT CHECKED here | round-1 items; 2012.10554 does contain "k = +1 space geometry" (line 745) |

## 2. Correction to the dS₃-sliced wormhole item
- SOURCE, Bachelot 1601.03682 (math-ph), §1 and §7: the "Lorentzian Hawking wormhole" W = ℝ_t × ℝ_x × S², ds² = R² cosh²x [dt² − dx² − cosh²t dΩ²] (signature +−−−), i.e. R² cosh²x (dx² + g_dS₃) in the other signature, so of the form dl² + b(l)² g_dS₃ with dl = R cosh x dx. Text: "The throat of the wormhole is the De Sitter submanifold dS³ located at x = 0"; "its metric is conformally flat and its Ricci scalar is zero"; "the null energy condition is violated"; "the wormhole is globally hyperbolic"; light rays cross the throat. Eq. (VII.4): ds² = (1 + 1/(4(Σ² − T²)))² (dT² − dΣ² − Σ² dΩ²) on Σ² − T² ≥ 1/4 with the two sheets identified at the hyperboloid.
- SOURCE (INSPIRE abstracts), Culetu: EPL 12 (1990) "The Hawking wormhole and conformal invariance" (solution of the conformally invariant vacuum Einstein equations, i.e. with a conformally coupled scalar); Int. J. Mod. Phys. A 18 (2003), hep-th/0209083; J. Korean Phys. Soc. 57 (2010), 0905.3474 (expanding throat, negative energy density near the throat of Casimir form).
- None of these mentions the trace anomaly, R² gravity, ANEC or achronality (0 text matches in 1601.03682, 0905.3474, hep-th/0209083).
- INFERENCE: the class "conformally flat wormhole with dS₃ slices, globally hyperbolic, NEC violated" is prior art as a geometry (1990, 2016), including the global hyperbolicity proof. What stays unfound: a b(x) solving the anomaly-model equation with a WEC source, and the ANEC integral. Whether round 2's b(x) coincides with b = R cosh x (R = 0) I did not check; Synth3 / the wormhole author should compare.
- Also surfaced: Duplessis–Easson 1506.00988, traversable wormholes as vacuum solutions of pure R² gravity (no Einstein term, R = 0 sector); no ANEC statement, not dS₃-sliced. A neighbour for "R² wormholes", not for the anomaly model.

## 3. Own queries for the five NO PRIOR ART FOUND items
INSPIRE full-text / title (hit counts) and web. Leads were fetched before being listed.
1. **Anomaly or R² solutions used against achronal ANEC; global hyperbolicity checks.** fulltext achronal ∧ Starobinsky ∧ "averaged null energy condition" ∧ bounce: 8, all in priorart.md or classical (2610.28704, 2610.24905, 2608.29556, 2605.18965, 2604.27103, 2503.19955, 2404.03016, 1702.05915); fulltext "achronal ANEC" ∧ (quadratic gravity ∨ R² gravity ∨ scalaron): 0; fulltext "achronal null geodesic" ∧ "conformal anomaly" ∧ "globally hyperbolic" ∧ backreaction: 2 (Wall 0910.5751; a thesis), neither a violation; web query: nothing new. **Nothing found.**
2. **dS₃-sliced wormhole.** fulltext wormhole ∧ dS_3 ∧ "trace anomaly" ∧ "conformally flat": 0; title wormhole ∧ (de Sitter slicing ∨ SO(3,1)): 0; fulltext wormhole ∧ "de Sitter slicing" ∧ (semiclassical Einstein ∨ conformal anomaly): 2, unrelated (holographic CdL; a thesis); title "Hawking wormhole": 9; web query → Bachelot 1601.03682. **Found: §2.**
3. **Static plane-symmetric witnesses.** fulltext "plane symmetric" ∧ static ∧ "trace anomaly" ∧ "semiclassical Einstein equation": 0; title "plane symmetric" ∧ (quadratic gravity ∨ R² ∨ semiclassical ∨ anomaly): 1 (Hawking radiation of a plane-symmetric black hole, unrelated); fulltext "static plane-symmetric" ∧ "averaged null energy": 0; web: 2501.02677 (classical static plane-symmetric conformally flat solutions reducing to AdS; no anomaly). **Nothing found.**
4. **F_eff > 0 closed-FRW violators.** fulltext "effective gravitational constant" ∧ "closed universe" ∧ "conformal anomaly" ∧ "averaged null energy": 0; fulltext anomaly ∧ k=+1 ∧ bounce ∧ ANEC ∧ semiclassical: 13, none on an anomaly-driven closed bounce with an ANEC integral; title closed ∧ bounce ∧ anomaly: 0; web: Cesar e Silva–Oliveira–Shapiro 2502.02281 (anomaly bounces with massive fields; 0 matches for ANEC / averaged / achronal), Carballo-Rubio et al. 2512.10710 (0 matches). **Nothing found.**
5. **Liouville / Riccati rigidity for conformally flat anomaly-model solutions.** fulltext Liouville ∧ "conformally flat" ∧ "semiclassical Einstein" ∧ rigidity ∧ anomaly: 0; fulltext "null line" ∧ rigidity ∧ (trace anomaly ∨ Starobinsky ∨ quadratic gravity): 2 (2608.29556, known; a GW review); title uniqueness ∧ Minkowski ∧ (semiclassical ∨ quadratic gravity ∨ higher derivative): 0; web: only Riemannian rigidity results. **Nothing found.**

Limits: the web backend returned synthesised answers, so web coverage is thin; the INSPIRE full-text index does not cover all journals. Paywalled full texts (Anderson, Suen, Culetu 1990) were not read.

## 4. For verdict2.md §8
1. Cite Kontou–Olum 1507.00297 as §VIII (Conclusions), not §VI.
2. Wormhole: replace "no prior art" for the geometry by "the conformally flat, globally hyperbolic dS₃-throat wormhole geometry is published (Hawking wormhole: Culetu 1990, 2010; Bachelot 1601.03682 §7); new here is the anomaly-model solution with a WEC source and the ANEC evaluation".
3. cosh qualifier: cite BMS hep-th/0508194 Appendix B eqs. (B.1)–(B.3) and 1407.4982 §2.3.
4. IMO: cite eq. (4.13) for the stress tensor; (4.12), (4.14) are auxiliary.
5. All other attributions of priorart2.md can stand as written.
