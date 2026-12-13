# stability2.md — task #101 (STAB3): the full-response stability reading (non-local term, uniform in the initial time, all sectors)

## 0. Verdict
**Stability does not rescue achronal ANEC in T_anom.** Read strongly (no growth from any initial time, full linear response) the criterion is EMPTY on bouncing backgrounds and rejects Minkowski itself, so MC holds there only vacuously; read weakly (bounded response to each perturbation) it admits ANEC-violating bounces for EVERY renormalisation scale m. Three new Lean kernels, each audited SOUND before lock (RefB2, RefB3):
- `anom-stability-full` (root `AnomStabilityFull.anom_stability_full`, Challenge sha256 81315fca…d062, RefB2 SOUND #401): proof_create_project ok; `proof_submit_lemma` accepted (axioms propext, Classical.choice, Quot.sound); `proof_verify` plain id 69 **accepted, exit_code 0** (nanoda, lean-default), solution sha256 9ce1591f…5202; RefB2 final-source re-check PASS and paranoid id 72 **accepted, exit_code 0** (nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron), board #423. (Plain id 66 on an earlier import list was REJECTED by the comparator: a real mismatch of the constant `psi` caused by the instance path under targeted imports; fixed by one import, §6.)
- `anom-stability-scalar` (root `AnomStabilityScalar.anom_stability_scalar`, Challenge sha256 c76efcfb…04c4): RefB2 SOUND #414, physics input re-derived #414/#415; `proof_submit_lemma` accepted (standard axioms; source with the Challenge's `import Mathlib`); plain id 78 **accepted, exit_code 0**, solution sha256 40d5cbb5…4e1c; RefB3 final-source re-check PASS and paranoid id 81 **accepted, exit_code 0** (six kernels), #474. (Plain id 73, targeted-import source, was a real comparator rejection, superseded; §6.)
- `anom-stability-all-scales` (root `AnomStabilityAllScales.anom_stability_all_scales`, Challenge sha256 23a55c15…dee8, RefB3 SOUND #482): for all 0 < α < β, γ > 0 and EVERY m > 0, every bounce a = cosh(ht) with h ≥ h₀(α, β, γ, m) has NEC classical source, F < 0, Ḣ > 0 (R_kk < 0 pointwise) and no characteristic exponent with Re q ≥ 1 at its future de Sitter end. `proof_submit_lemma` accepted (standard axioms); plain id 86 **accepted, exit_code 0** (nanoda, lean-default), solution sha256 426079bd…f6a6. (Plain id 84 REJECTED: definition-order mismatch of `Ncl`, §6; superseded.) Paranoid: pending (auditor RefB3). Text: Appendix E.
Tags: FORMAL (Lean, ledger verified) · VERIFIED (math_python, §5) · THEOREM (fetched source) · INFERENCE · OPEN. Units and conventions of stability.md: 8πG = 1, T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, flat FRW, H = ȧ/a, F = 1 − 2βH² − (α/3)R, Q = F − 4βḢ, N = ρ+p of S_cl = Ein − T^Q, γ = ξ/2880π² the Weyl-term coefficient (γ = β/3 for N=4 content), m the Weyl² renormalisation scale. Nothing here is a statement about ⟨T_ab⟩ of a quantum state (decision 7).

### 0.1 FINAL TABLE: MC[T_anom, A_frw ∧ A_stab] under each precise reading of the full-response criterion
| reading | what it admits | MC | level |
|---|---|---|---|
| **F-U** = A_stab^full: no solution of the full linearised equation (any sector) grows without bound relative to an earlier initial time (transfer matrix bounded uniformly in t₀ ≤ t) | nothing with unbounded contraction (every bounce: cosh, W, U, cosh(μt)^(h/μ)); not Minkowski; no background with an exactly flat or exactly de Sitter contracting end. Asymptotically de Sitter or flat + null complete ⇒ one of these (§2) | **vacuously true** on that class; the criterion is empty, not a rescue | FORMAL: `anom-stability-scalar` (1),(2) (α ≠ 0, any contracting background, any k, exact in the full model); `anom-stability-full` (1) (contracting de Sitter, every γ, m, F, also α = 0); `anom-tensor-modes` (4) (Minkowski, every γ, m); `anom-stability-scalar` (3) (Minkowski, α > 0). INFERENCE for (RefB3 #486): a merely asymptotically flat past end (either sign of α; the tachyon is FORMAL only on exactly flat space); α = 0 with a merely asymptotically de Sitter contracting end; the class assumes H converges at −∞ (and ä/a → 0 in case (c)) |
| **F-PD(m)** per datum, tensor sector, full non-local response, scale m: every characteristic exponent at the future de Sitter end has Re q < 1 (g bounded) | future de Sitter end with F ≤ 0: **iff m < m_c := H·exp(1 − γ_E + F/(12γH²))**. cosh: m < 0.7209 h; W: 0.6915 h; U: 0.8743 h; cosh, Dirac content: 0.9651 h; cosh(μt)^(h/μ): m_c → ∞ linearly in h | **false for every m** when 0 < α < β (FORMAL at exponent level: `anom-stability-all-scales`, bounces cosh(ht), h ≥ h₀(m)); and for α, β > 0 via cosh(μt)^(h/μ), μ = ch, c < min(1, β/(3α)) (VERIFIED, §3) | exponents FORMAL (`anom-stability-full` (2)–(5), `anom-stability-all-scales`); χ VERIFIED by two parties (quadrature 12 digits; RefB2 independently); solution-level boundedness VERIFIED numerics (Stab2, RefB, RefB2), agreeing with χ to 3 digits on 30 data points; a solution-level theorem is OPEN (§6) |
| F-PD, conformal scalar sector (exact in the full model, perfect-fluid classical matter) | cosh, W, cosh(μt)^(h/μ) with μ < h: every mode of every k bounded; U: bounded forward in time | no obstruction to the witnesses of F-PD(m) | FORMAL energy identity (`anom-tensor-modes` (1)) + hypotheses VERIFIED (§4) |
| F-PD, vector sector, local model | W, U, cosh(μt)^(h/μ) with F < 0 everywhere; cosh rejected (F = 0 at the bounce) | no obstruction for W, U, the family | VERIFIED sympy (§4) |
| Minkowski under F-PD(m) | rejected for every γ, m | — | FORMAL (`anom-tensor-modes` (4)) |
| not covered | vector and non-conformal scalar modes with the non-local term; K = ±1; non-FRW | — | OPEN |

**One line for the synthesis.** Stability does not rescue achronal ANEC, because (i) the strong, uniform full-response reading is empty: contraction amplifies (a³·Wronskian of the conformal scalar mode is conserved; the a⁻³ shear mode survives every quantum term) and flat space has a runaway for every m, so it rejects every bounce AND the vacuum; (ii) the weak, per-datum reading admits flat-FRW violators for every m: the admission threshold m_c = H·exp(1 − γ_E + F/(12γH²)) grows linearly in the bounce rate h, and for every m the bounces cosh(ht) with h ≥ h₀(m) are admitted (exponents FORMAL, `anom-stability-all-scales`; solutions numerical); (iii) the only stability-type reading that excludes violators without excluding the vacuum, F > 0, is lane Feff's and fails on closed FRW (#389).

### 0.2 Answers to the four items of the task
1. A_stab^full: no asymptotically flat or asymptotically de Sitter null-complete flat-FRW background satisfies it (§2); MC[T_anom, A_frw ∧ A_stab^full] is vacuous on that class.
2. Per datum, small m: the late-time exponent is an explicit root of χ(q) = q(q+1)(ln(m/H) − ψ(q+2)) + q − F/(6γH²) (§1), which reproduces every numerical exponent of stability.md §9.4; the witnesses are admitted exactly for m < m_c (FORMAL at exponent level), and "m ≥ 0.8 h undecided" is closed: each of cosh, W, U is rejected exactly for m ≥ its own m_c (0.721 h, 0.692 h, 0.874 h; real exponent q > 1 for m > m_c, FORMAL (5); q = 1 at m = m_c, FORMAL (4)), but other members are admitted, for every m. Dead end: "local-model boundedness persists for small m" is the wrong mechanism; small m is the limit of a LARGE Weyl² coefficient (6γ ln(1/m)·u″ dominates), not a small perturbation of the local model.
3. Scalar and vector sectors (§4): vector sector of the local model has the same F as the tensor sector; U has no growing vector mode. **"U has no growing mode at all" is REFUTED**: the conformal scalar mode on U grows like e^(2ht/5) at the contracting end (and on every contracting background by the Wronskian bound); with the non-local term U's shear also grows (a⁻³ mode with F → 0, any m), as Stab2's run K saw.
4. Table: §0.1.

## 1. The full tensor equation at de Sitter ends (new; k = 0, and k ≠ 0 at late times)
Equation (stability.md §7.1, §9.2a; Starobinsky 1981 eq. (7); re-derived by RefB): a²F u = 6γ{(ln(ma)u′)′ − Λ[u″]} + P, u = g′ (conformal time), Λ = log ∂_η retarded, Λ[f] = −(d/dη)(ℓ∗f), ℓ(τ) = ln τ + γ_E.
- **Expanding end** a = 1/(H|η|), η → 0⁻, history from −∞: Λ[|η|^(−s)] = (ψ(s) − ln|η|)|η|^(−s) (from ∫₀^∞ ln x (1+x)^(−s)dx = −(ψ(s−1)+γ_E)/(s−1)), so the logarithms cancel (de Sitter invariance) and u = |η|^(−q) solves the equation iff **χ(q) := q(q+1)(ln(m/H) − ψ(q+2)) + q − F/(6γH²) = 0**. Shear rate ġ = u/a ∝ a^(q−1); g bounded iff Re q < 1. k ≠ 0 modes have the same exponents (k²η² → 0): seen by Stab2 (k ≤ 3) and RefB2 (k = 10, 30).
- VERIFIED (run 1): quadrature of the Volterra operator on |η|^(−q) equals the formula to 12 digits (q = 0.45, 1, 1.5+0.7i); the real root of χ reproduces Stab2's fitted exponents: cosh N=4 0.451 / 0.657 / 1.219 at m/h = 0.1 / 0.3 / 1 (fitted 0.45 / 0.66 / 1.22) and 0.743, 0.825, 0.905, 0.984, 1.062 at 0.4…0.8 (0.744, 0.826, 0.906, 0.985, 1.063); cosh Dirac 0.572…0.873 (0.577…0.875); W 0.347 / 0.467 / 0.677 / 1.242 (0.35 / 0.47 / 0.68 / 1.24); U 0.237 / 0.294 / 0.399 / 0.584 / 1.089 (0.23 / 0.29 / 0.39 / 0.58 / 1.09). RefB2 (#401) derived χ independently and confirmed it on 30 data points and with an independent Volterra solver.
- **Literature cross-check (THEOREM, HHR hep-th/0010232 eqs. (3.77), (3.82), fetched this session; identity VERIFIED run 6 to 15 digits, also at complex p).** HHR's Euclidean tensor inverse propagator on the four-sphere factorises exactly as F_HHR(p, α_H, β_H) = −2p(p+3)·χ(p+1) with ln(m/H) = ln 2 − γ_E − β_H and F/(6γH²) = −(1+4α_H)/2 (use ψ(p/2+5/2) + ψ(p/2+2) = 2ψ(p+4) − 2 ln 2); p = q − 1 is the growth exponent of g, the factor p(p+3) the massless graviton. Three independent routes (Starobinsky's equation: me and RefB2; HHR) give the same function. **Correction to stability.md §0 item 3:** for HHR's F to describe THIS model one must set α_H = δ, not δ/2: at H² = 1/β, γ = β/3 the model has F/(6γH²) = −(1+4δ)/2 (FORMAL F = −1 − 4δ at the de Sitter end), and with α_H = δ/2 the cosh threshold would be β_H = 0.193, i.e. m = 0.926 h, against the Volterra threshold 0.72 h found by three parties. Cause (RefB3 #486, own read of the pdf): HHR are internally inconsistent by a factor 2 in α: their action (2.6)–(2.11) gives α_H = δ/2 (RefB's dictionary is right for those equations), and (3.72) gives S_ct,TT = −8α_H p(p+3) in the units of (3.82), while the PRINTED (3.76)/(3.82) have −4α_H p(p+3), and (3.79)+(3.72) give M² = −1/(2α_H R²) while (4.2) prints −1/(α_H R²). So the printed (3.82) describes our model with α_H := δ. Tag: THEOREM up to this factor-2 inconsistency of the source. The roots listed there under "A, α_HHR = 1/2" (0.63105, 0.31546, 0.15528 at β_H = −0.3, 0, 0.2) are the cosh-end exponents q − 1 of χ (run 6), and the cosh-end threshold is β_H = ln 2 − 1 + 3/4 = 0.4431 (i.e. m = m_c), not 0.193. HHR's own remark "ρ > 2R/e corresponds to β > log 2 − 1" differs from the large-p limit of their (3.82) by the constant 1/2 − γ_E (β_H = ln(ρ/R) + 1/2 − γ_E; my computation).
- **Root theorem (FORMAL (2)–(5)).** If F ≤ 0: every zero with Re q > −1/2 is real [a non-real zero would need F/(6γH²) = (A|q(q+1)|² + |q|²)/(2 Re q + 1) > 0, A = Im ψ(q+2)/Im q > 0]; no zero q ≥ 1 when m < m_c; χ(1) = 2 ln(m/m_c); for m > m_c (any F) a real zero q > 1. Winding-number count (run 1): exactly one zero in −0.45 < Re q < 30, |Im q| < 30 for cosh, W, U. For F > 0 (weakly curved ends) non-real zeros exist (f0 = 20, ln(m/H) = −1: q = 0.309 ± 2.727i) and (2), (3) say nothing.
- **Contracting end** a = 1/(hη), η → 0⁺ the infinite past, history from the past conformal boundary: u = η^ν solves iff F/h² = 6γ{ν(ν−1)(ln(m/h) − ψ(ν−1)) − ν} (VERIFIED run 1; equal to χ(ν−1) = 0, RefB2). Besides these, **u = cη² with P = c(F/h² − 12γ(ln(m/h) + γ_E − 1)) is an exact solution for every γ, m, F (FORMAL (1))**: ġ = c/(h²a³), the anisotropy mode of a contracting universe of general relativity (γ = 0, F = 1 gives the same u). The uniform reading rejects contracting de Sitter ends for this classical reason, whatever m. Exact de Sitter with constant F only; for the asymptotically de Sitter ends of cosh, W, U (F → 0 on U) it is INFERENCE + numerics (stability.md run K; RefB2's solver finds u = cη² + Aη^s on pure contracting de Sitter to 4 digits).

## 2. Which backgrounds satisfy A_stab^full (item 1)
Setting: a smooth, positive, null complete (∫a dt = ∞ at both ends), classical part of perfect-fluid type where the scalar sector is used.
- **Conformal scalar mode (new; exact in the full model).** For δg = 2σg, σ = σ(t)cos(k·x): σ̈ + 3Hσ̇ + (k²/a² + M²)σ = 0, M² = (2βä/a − 1)/α (VERIFIED run 3: it is the traceless spatial part a²(δE^x_x − δE^z_z)/k² = QΨ − FΦ + (α/3)δR of the local model at Φ = −Ψ = σ; conformal perturbations leave the Weyl tensor zero, so the non-local term does not enter). Checks: cosh M² = 2h², exact solutions sech²(ht), sinh·sech², end rates −h, −2h (= the homogeneous rates of stability.md §0); flat space σ̈ = (1/α − k²)σ.
- **Wronskian bound (FORMAL, `anom-stability-scalar` (1),(2)).** a³(σ₁σ̇₂ − σ₂σ̇₁) is constant, so the fundamental pair at t₀ has |X₁(t₁)|² + |X₂(t₁)|² ≥ 2(a(t₀)/a(t₁))³: the transfer matrix is unbounded on every background with sup over t₀ < t₁ of a(t₀)/a(t₁) = ∞, for every k, β and α ≠ 0. No de Sitter end, no m and no asymptotic theory is needed. Reading (RefB2 #414, RefB3 #486): clause (2) is Abel's identity for any field with friction 3H, a classical scalar in GR included, so reading F-U rejects every unboundedly contracting background of classical GR as well; its emptiness is a property of the criterion, not of the anomaly. That σ itself grows at a contracting de Sitter end is separate algebra (indicial roots sum to 3h > 0: cosh h, 2h; W 3h/2 ± i√3h/6; U 2h/5). With unconstrained matter perturbations the scalar sector is underdetermined (§4); "same in the full model" assumes the conformal vacuum of the perturbed metric.
- **Proposition.** Let H → H₋ as t → −∞. Past null completeness forces H₋ ≤ 0 (H₋ > 0 makes a integrable at −∞). (a) H₋ < 0: a → ∞, the Wronskian bound applies (α ≠ 0); for α = 0 the a⁻³ shear mode (FORMAL (1) on exact de Sitter). (b) H₋ = 0 with a unbounded at −∞: Wronskian bound again. (c) H₋ = 0 with a bounded: the far past is flat on every finite window; flat space has a growing tensor mode for every γ, m (FORMAL, `anom-tensor-modes` (4)) and for α > 0 the scalar tachyon (FORMAL (3)); exact when the end is exactly flat (Minkowski included), INFERENCE (continuous dependence on the coefficients over a finite window, sup over windows) otherwise. Hence no background of this class satisfies A_stab^full, and MC[T_anom, A_frw ∧ A_stab^full] is true only vacuously. The rejection of the vacuum is the content: AMM gr-qc/0209075 §I restrict their criterion to scales ≫ ℓ_Pl for this reason (THEOREM, quoted in stability.md §2), which turns it into A_eff.

## 3. The per-datum reading at every m (item 2)
- Thresholds (FORMAL formula, VERIFIED numbers, run 4): m_c/h = 0.72093 (cosh, N=4), 0.96508 (cosh, Dirac), 0.69151 (W), 0.87427 (U; H₊ = 1.1h, F = −120, γ = 38/3). They match the numerical thresholds of stability.md §9.4 (0.72, 0.69).
- **Every m (RefB2 #401 (c), re-checked by me, run 5).** For a = cosh(μt)^(h/μ): N = hμ(1−T²)(B0 + (B1−B0)T²), B0 = −2 + 12αhμ − 4αμ², B1 = −2 + 4βh² − 12αhμ + 8αμ²; F = 1 − 2αhμ − (2β+4α)h²T² + 2αhμT²; Ḣ > 0 (R_kk < 0 pointwise, anec < 0). At fixed α, β > 0 and μ = ch with 0 < c < min(1, β/(3α)): B0, B1 > 0 for all large h and F < 0 everywhere (run 5: c = 1/2, 1/4 at α = 1/2, β = 1; c = 1/5 at α = 0.1, β = 3), so these profiles have N ≥ 0, are null complete and violate ANEC pointwise; membership in T_anom(α, β), the achronal complete geodesic and anec < 0 at tensor level are Master's flat-FRW bridge (`anec-m2-classification` N1, m2.md), which I did not re-run for general (h, μ): INFERENCE. Their threshold m_c(h) = h·exp(1 − γ_E + (1/h² − 2β − 4α)/(12γ)) grows linearly: α = 1/2, β = 1, γ = 1/3: m_c = 0.72, 1.20, 2.28, 4.51, 17.97, 71.87 for h = 1, 2, 4, 8, 32, 128. So for every m some member has m < m_c. RefB2's Volterra runs on cosh(2t)⁴ (m_c = 4.509): local exponents 0.58, 0.85, 0.965, 1.18 at m = 1, 3, 4, 6 (χ roots 0.578, 0.838, 0.947, 1.152).
- What "admitted" means at each level: exponent level FORMAL; regularity through the bounce and the link exponents ⇒ bounded solutions: numerics of three parties + the standard theory of Volterra equations of the second kind (not written out, not Lean).

## 4. Vector and scalar sectors in the local model (item 3; VERIFIED sympy, runs 2–4)
- **Vector** (g_tx = εaS(t)cos kz; first-order tensor calculus with T^Q = −(α/6)⁽¹⁾H − β(⁽³⁾H + 2C_acbd R^cd)): δE^x_z = (k sin kz/2a³)·d/dt(a²F S), δE^t_x = −(k²/2a)·F S cos kz, δR = 0, all other components 0, linearised Bianchi residual 0. With perfect-fluid matter: a²F S = const, fluid momentum a³δT^t_x = const. cosh: S = c/(a²F) diverges at the bounce (F = −3tanh²). W: |S| ≤ 5|c|, but a²|F| decreases during contraction (unbounded amplification from early times). U: (a²F)˙/a² = (12/25)h(1+T)(48T² − 133T − 190) ≤ 0 and d ln(a⁴N)/dt > 0 on the whole line: neither the metric vector potential nor the fluid vorticity velocity ℓ/(a⁴N) ever grows. So U passes the uniform reading in the tensor (FORMAL, Stab2) and vector sectors of the local model.
- **Scalar.** Anisotropy constraint QΨ − FΦ + (α/3)δR = 0 (matter-independent for perfect fluids; singular where F = 0). With S_cl an arbitrary NEC tensor (Master's T_anom) every scalar perturbation is a solution, so scalar stability is defined only with a matter model. Conformal sub-sector: §2. cosh, W: M² = 2h², 7h²/3 > 0 constant, a⁶(k²/a² + M²) increasing in |t|, so the FORMAL energy identity (`anom-tensor-modes` (1), P = a³, V = a³(k²/a² + M²)) bounds every mode: σ² ≤ σ(0)² + σ̇(0)²/(k² + M²). Contracting-end rates: cosh +h, +2h; W (3/2 ± i√3/6)h. **U: M² = −h²(76T² − 190T − 265)/25 < 0 for T < −0.99707; contracting-end roots −h/10 and +2h/5: a growing scalar mode for every k** (k²/a² → 0 there). Its expanding end is stable (−1.65 ± 3.53i)h.
- Non-conformal scalar modes with an equation of state and the Weyl term on vector/scalar modes: not derived (OPEN).

## 5. Scripts and outputs
All runs: `mcp__proof_finder_proof_finder_math_python --code @/tmp/r2_101_<x>.py`, files deleted afterwards. Run 1 = Appendix D.1 (χ and the contracting indicial function against quadrature; exponents; winding numbers). Run 2 = D.2 (vector sector). Run 3 = D.3 (scalar anisotropy equation, conformal sector). Run 4 = D.4 (U, W, cosh: vector monotonicity, M², end rates, thresholds). Run 5 = D.5 (family cosh(μt)^(h/μ)). Run 6 = D.6 (HHR (3.82) against χ). Sources fetched by me this session: HHR hep-th/0010232 (arXiv pdf; eqs. (2.6), (2.11), (3.77), (3.82), (4.2), (4.4), §4.3 text). Starobinsky 1981, AMM gr-qc/0209075 and Flanagan–Wald are quoted from stability.md §2 (fetched by Stab), not re-fetched. No run failed; the first lean_check of the proof had two tactic errors (a `simp` leaving `x·γ_E = γ_E·x ∨ c = 0`, a `rw` pattern needing a `show`), fixed in the second.

## 6. Dead ends, limits, handover (decision 6)
- Dead end: a perturbative bound "non-local kernel small for small m" (the spec's suggestion). The kernel is not small in any limit: 6γ[ln(ma) − ln ∂_η] vanishes only at physical frequency m; as m → 0 the term dominates. The correct small parameter is 1/ln(1/m) and the right object is the de Sitter characteristic function χ.
- Dead end: a Lean proof of solution-level boundedness for the Volterra problem (needs asymptotic theory of singular Volterra equations on a non-autonomous background; no Mathlib support). What is FORMAL is the exponent level.
- Not terminal, for a successor: (i) solution-level theorem behind F-PD(m): Mellin analysis on exact de Sitter + perturbation (a = 1/sin differs from de Sitter by relative O(η²)), or interval enclosure of one Volterra solution; (ii) vector and non-conformal scalar sectors with the non-local term (the Bach-tensor operator on scalar modes; expect the same ln structure with Φ+Ψ); (iii) F > 0 future ends (non-real zeros of χ; flat limit); (iv) the INFERENCE in §2(c); (v) Lean for tensor-level membership of the large-h bounces in T_anom(α, β) (Master's bridge at general h; the exponent-level statement is FORMAL in `anom-stability-all-scales`); α ≥ β.
- (e) `anom-stability-all-scales`: plain id 84 REJECTED (`Ncl` constant mismatch with the SAME import line: the auxiliary instance proof inside `deriv` is deduplicated with an earlier definition (`Lam`) in my Main.lean but created by `Feff` in the Challenge); fixed by declaring the Challenge's definitions first and in its order; plain 86 accepted. Ledger attempts 90, 99, 130 record the three rejections.
- Tool notes (failures, plainly). (a) Submissions were killed at the axiom audit (rc −15) about fifteen times while the shared 25 GB slice was saturated by leaked idle Lean servers (fixed by Main, #453). (b) To fit the cap I gave `anom-stability-full` targeted imports; the first such source was REJECTED by the comparator (plain id 66: `psi`'s tsum used the topology of ℂ through `Complex.instNormedField` instead of `CommCStarAlgebra.toNormedCommRing`); adding `import Mathlib.Analysis.CStarAlgebra.Classes` made the Expr hashes of all five definitions and of the theorem type equal to the Challenge's; plain 69 and paranoid 72 accepted that source (Appendix B). (c) Same on `anom-stability-scalar` (plain id 73: the auxiliary proof of `ContinuousSMul ℝ ℝ` inside `ConfScalarEq`); the source finally submitted and verified (plain 78) has the Challenge's `import Mathlib` (Appendix C). Both rejections are recorded in the ledgers (attempts 90, 99). (d) The first lean_check of the main proof had two tactic errors, fixed in the second.

## Appendix A. `anom-stability-full`: locked Challenge.lean (sha256 81315fca55fc84eb9cd166110b66a7e15d912bff1926e34e8b4dc6931a26d062)
```lean
import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStabilityFull

/-! Full linear response of the conformal-anomaly model (non-local Weyl term included) for the
homogeneous shear (tensor mode `k = 0`) on a spatially flat FRW background in conformal time `η`:
`a² F u = 6γ { (log(m a) u')' - Λ[u''] } + P`, `u = g'` (Starobinsky 1981, eq. (7)), `F` the local
effective coupling `1 - 2βH² - (α/3)R`, `γ > 0` the Weyl-term coefficient, `m` the renormalisation
scale, `P` an integration constant, `Λ = log(∂_η)` the retarded logarithmic operator.
Model definitions, not quantum field theory. -/

/-- Euler's constant `γ_E`. -/
noncomputable abbrev γE : ℝ := Real.eulerMascheroniConstant

/-- Retarded logarithmic operator `Λ = log(∂_η)` (Laplace symbol `log s`) for functions on `η > 0`
with history starting at the past conformal boundary `η = 0`:
`Λ[f](η) = -(d/dη) ∫_0^η (log τ + γ_E) f(η - τ) dτ`. -/
noncomputable def Lam (f : ℝ → ℝ) (η : ℝ) : ℝ :=
  -(deriv (fun x => ∫ τ in (0:ℝ)..x, (Real.log τ + γE) * f (x - τ)) η)

/-- The full (non-local) homogeneous-shear equation on `η > 0`:
`a² F u = 6γ { (log(m a) u')' - Λ[u''] } + P`. -/
def NLShearEq (γ m : ℝ) (a F u : ℝ → ℝ) (P : ℝ) : Prop :=
  ∀ η : ℝ, 0 < η →
    a η ^ 2 * F η * u η
      = 6 * γ * (deriv (fun x => Real.log (m * a x) * deriv u x) η - Lam (deriv (deriv u)) η) + P

/-- Digamma function by its series `ψ(z) = -γ_E + Σ_{n ≥ 0} (1/(n+1) - 1/(n+z))`. -/
noncomputable def psi (z : ℂ) : ℂ :=
  -(γE : ℂ) + ∑' n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))

/-- Characteristic function of the late-time mode `u = |η|^(-q)` (shear rate `ġ ∝ a^(q-1)`,
`g ∝ a^(q-1)` for `q ≠ 1`, `g ∝ log a` for `q = 1`) of the full non-local shear equation at an
expanding de Sitter end `a = 1/(H|η|)`: `χ(q) = q(q+1)(L - ψ(q+2)) + q - f0`, with
`L = log(m/H)` and `f0 = F/(6γH²)`. -/
noncomputable def chi (L f0 : ℝ) (q : ℂ) : ℂ :=
  q * (q + 1) * ((L : ℂ) - psi (q + 2)) + q - (f0 : ℂ)

/-- **Full-response stability of the anomaly model at de Sitter ends (homogeneous shear).**
(1) Contracting de Sitter, `a = 1/(hη)` on `η > 0` (Hubble rate `-h`; `η → 0⁺` is the infinite
past), constant `F = F0`: for every Weyl coefficient `γ`, every renormalisation scale `m > 0` and
every `F0`, `u = c η²` solves the full non-local shear equation with history starting at the past
conformal boundary; its shear rate `ġ = u/a` equals `c/(h² a³)`; the scale factor decreases; and the
amplification of the shear rate up to any fixed time from earlier initial times is unbounded.
(2) Expanding de Sitter end with `F ≤ 0` (`f0 = F/(6γH²) ≤ 0`): every zero of the characteristic
function with `Re q > -1/2` is real.
(3) If moreover `log(m/H) < 1 - γ_E + f0/2` (i.e. `m < m_c := H·exp(1 - γ_E + F/(12γH²))`), the
characteristic function has no real zero `q ≥ 1`: no late-time mode with non-decaying shear rate.
(4) The threshold is sharp: `χ(1) = 2(log(m/H) - (1 - γ_E + f0/2))`, so `q = 1` (constant shear
rate, `g ∝ log a`) is a zero exactly at `m = m_c`.
(5) Above the threshold (`m > m_c`, any sign of `F`) the characteristic function has a real zero
`q > 1`: a late-time mode whose shear rate `ġ ∝ a^(q-1)` grows exponentially in cosmic time. -/
theorem anom_stability_full :
    -- (1) contracting de Sitter: exact growing solution for all parameters
    (∀ h γ m F0 c : ℝ, 0 < h → 0 < m →
      NLShearEq γ m (fun η => 1 / (h * η)) (fun _ => F0) (fun η => c * η ^ 2)
        (c * (F0 / h ^ 2 - 12 * γ * (Real.log (m / h) + γE - 1))) ∧
      (∀ η : ℝ, 0 < η → c * η ^ 2 / (1 / (h * η)) = c / (h ^ 2 * (1 / (h * η)) ^ 3)) ∧
      (∀ η0 η1 : ℝ, 0 < η0 → η0 < η1 → 1 / (h * η1) < 1 / (h * η0)) ∧
      (c ≠ 0 → ∀ η1 M : ℝ, 0 < η1 → ∃ η0 : ℝ, 0 < η0 ∧ η0 < η1 ∧
        M * |c * η0 ^ 2 / (1 / (h * η0))| < |c * η1 ^ 2 / (1 / (h * η1))|)) ∧
    -- (2) expanding de Sitter end, F ≤ 0: all characteristic exponents with Re q > -1/2 are real
    (∀ (L f0 : ℝ) (q : ℂ), f0 ≤ 0 → -(1 / 2) < q.re → chi L f0 q = 0 → q.im = 0) ∧
    -- (3) below the threshold there is no exponent q ≥ 1
    (∀ L f0 x : ℝ, f0 ≤ 0 → L < 1 - γE + f0 / 2 → 1 ≤ x → chi L f0 (x : ℂ) ≠ 0) ∧
    -- (4) the threshold is sharp
    (∀ L f0 : ℝ, chi L f0 1 = ((2 * (L - (1 - γE + f0 / 2)) : ℝ) : ℂ)) ∧
    -- (5) above the threshold there is a growing mode
    (∀ L f0 : ℝ, 1 - γE + f0 / 2 < L → ∃ x : ℝ, 1 < x ∧ chi L f0 (x : ℂ) = 0) := by
  sorry

end AnomStabilityFull
```
Certifies: the exact solution (1) of the stated integro-differential equation and the root statements (2)–(5) for the stated χ with ψ given by its series. Does NOT certify: that `NLShearEq` is the linearised field equation (Starobinsky (7); two parties); that χ is its characteristic function at a de Sitter end (derivation + numerics, two parties); that the zeros of χ control every solution on an asymptotically de Sitter background; k ≠ 0, scalar, vector sectors; T^Q as a quantum stress tensor.

## Appendix B. `anom-stability-full`: src/Main.lean as verified (sha256 9ce1591f1aea1e2e82f875e4093b78d4693925c58f3856a23b986ca4f73a5202; targeted imports; statement identical to the Challenge)
```lean
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.NumberTheory.Harmonic.EulerMascheroni
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

open Set Filter Topology MeasureTheory

namespace AnomStabilityFull

/-! Full linear response of the conformal-anomaly model (non-local Weyl term included) for the
homogeneous shear (tensor mode `k = 0`) on a spatially flat FRW background in conformal time `η`:
`a² F u = 6γ { (log(m a) u')' - Λ[u''] } + P`, `u = g'` (Starobinsky 1981, eq. (7)), `F` the local
effective coupling `1 - 2βH² - (α/3)R`, `γ > 0` the Weyl-term coefficient, `m` the renormalisation
scale, `P` an integration constant, `Λ = log(∂_η)` the retarded logarithmic operator.
Model definitions, not quantum field theory. -/

/-- Euler's constant `γ_E`. -/
noncomputable abbrev γE : ℝ := Real.eulerMascheroniConstant

/-- Retarded logarithmic operator `Λ = log(∂_η)` (Laplace symbol `log s`) for functions on `η > 0`
with history starting at the past conformal boundary `η = 0`:
`Λ[f](η) = -(d/dη) ∫_0^η (log τ + γ_E) f(η - τ) dτ`. -/
noncomputable def Lam (f : ℝ → ℝ) (η : ℝ) : ℝ :=
  -(deriv (fun x => ∫ τ in (0:ℝ)..x, (Real.log τ + γE) * f (x - τ)) η)

/-- The full (non-local) homogeneous-shear equation on `η > 0`:
`a² F u = 6γ { (log(m a) u')' - Λ[u''] } + P`. -/
def NLShearEq (γ m : ℝ) (a F u : ℝ → ℝ) (P : ℝ) : Prop :=
  ∀ η : ℝ, 0 < η →
    a η ^ 2 * F η * u η
      = 6 * γ * (deriv (fun x => Real.log (m * a x) * deriv u x) η - Lam (deriv (deriv u)) η) + P

/-- Digamma function by its series `ψ(z) = -γ_E + Σ_{n ≥ 0} (1/(n+1) - 1/(n+z))`. -/
noncomputable def psi (z : ℂ) : ℂ :=
  -(γE : ℂ) + ∑' n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))

/-- Characteristic function of the late-time mode `u = |η|^(-q)` (shear rate `ġ ∝ a^(q-1)`,
`g ∝ a^(q-1)` for `q ≠ 1`, `g ∝ log a` for `q = 1`) of the full non-local shear equation at an
expanding de Sitter end `a = 1/(H|η|)`: `χ(q) = q(q+1)(L - ψ(q+2)) + q - f0`, with
`L = log(m/H)` and `f0 = F/(6γH²)`. -/
noncomputable def chi (L f0 : ℝ) (q : ℂ) : ℂ :=
  q * (q + 1) * ((L : ℂ) - psi (q + 2)) + q - (f0 : ℂ)

theorem summable_terms (z : ℂ) (hz : 1 ≤ z.re) :
    Summable (fun n : ℕ => (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))) := by
  have hb : ∀ n : ℕ, ‖(1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))‖ ≤ ‖z - 1‖ * (1 / ((n : ℝ) + 1) ^ 2) := by
    intro n
    have hn : (0:ℝ) < (n:ℝ) + 1 := by positivity
    have h1 : ((n : ℂ) + 1) ≠ 0 := by
      intro h
      have := congrArg Complex.re h
      simp at this
      linarith
    have hre : ((n : ℂ) + z).re = n + z.re := by simp
    have h2 : ((n : ℂ) + z) ≠ 0 := by
      intro h
      have := congrArg Complex.re h
      rw [hre] at this
      simp at this
      linarith
    have e : 1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z) = (z - 1) / (((n : ℂ) + 1) * ((n : ℂ) + z)) := by
      field_simp
      ring
    have n1 : ‖(n : ℂ) + 1‖ = (n:ℝ) + 1 := by
      have : ((n : ℂ) + 1) = (((n:ℝ) + 1 : ℝ) : ℂ) := by push_cast; ring
      rw [this, Complex.norm_real, Real.norm_of_nonneg hn.le]
    have n2 : (n:ℝ) + 1 ≤ ‖(n : ℂ) + z‖ := by
      have := Complex.re_le_norm ((n : ℂ) + z)
      rw [hre] at this
      linarith
    rw [e, norm_div, norm_mul, n1]
    rw [div_eq_mul_one_div]
    apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
    apply one_div_le_one_div_of_le (by positivity)
    nlinarith
  have hs : Summable (fun n : ℕ => ‖z - 1‖ * (1 / ((n : ℝ) + 1) ^ 2)) := by
    have h0 : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) := Real.summable_one_div_nat_pow.mpr one_lt_two
    have h1 := (summable_nat_add_iff 1).mpr h0
    have h2 : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) := by
      refine h1.congr ?_
      intro n
      push_cast
      rfl
    exact h2.mul_left _
  exact Summable.of_norm_bounded hs hb

theorem im_psi_pos (z : ℂ) (hz : 1 ≤ z.re) (hy : z.im ≠ 0) : 0 < z.im * (psi z).im := by
  have hs := summable_terms z hz
  have him : (psi z).im = ∑' n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z)).im := by
    unfold psi
    rw [Complex.add_im]
    have : (-(γE : ℂ)).im = 0 := by simp
    rw [this, zero_add]
    exact Complex.imCLM.map_tsum hs
  have hterm : ∀ n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z)).im
      = z.im / Complex.normSq ((n : ℂ) + z) := by
    intro n
    have e1 : (1 / ((n : ℂ) + 1)).im = 0 := by
      have : (1 / ((n : ℂ) + 1)) = ((1 / ((n:ℝ) + 1) : ℝ) : ℂ) := by push_cast; ring
      rw [this, Complex.ofReal_im]
    rw [Complex.sub_im, e1, one_div, Complex.inv_im]
    simp
    ring
  have hs' : Summable (fun n : ℕ => z.im * (z.im / Complex.normSq ((n : ℂ) + z))) := by
    have := (hs.mapL Complex.imCLM).mul_left z.im
    refine this.congr ?_
    intro n
    simp only [Complex.imCLM_apply]
    rw [hterm n]
  rw [him]
  simp_rw [hterm]
  rw [← tsum_mul_left]
  have hnn : ∀ n : ℕ, 0 ≤ z.im * (z.im / Complex.normSq ((n : ℂ) + z)) := by
    intro n
    rw [← mul_div_assoc]
    exact div_nonneg (mul_self_nonneg _) (Complex.normSq_nonneg _)
  have h0 : 0 < z.im * (z.im / Complex.normSq (((0:ℕ) : ℂ) + z)) := by
    have hz0 : z ≠ 0 := by
      intro h
      rw [h] at hy
      simp at hy
    rw [← mul_div_assoc]
    apply div_pos (mul_self_pos.mpr hy)
    simpa using Complex.normSq_pos.mpr hz0
  exact lt_of_lt_of_le h0 (hs'.le_tsum 0 (fun j _ => hnn j))

/-- Real series of `ψ(x+2)`. -/
noncomputable def rser (x : ℝ) : ℝ := ∑' n : ℕ, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)))

theorem psi_ofReal (x : ℝ) : psi ((x : ℂ) + 2) = ((-γE + rser x : ℝ) : ℂ) := by
  unfold psi rser
  rw [Complex.ofReal_add, Complex.ofReal_neg, Complex.ofReal_tsum]
  congr 1
  congr 1
  funext n
  push_cast
  ring

theorem hasSum_three : HasSum (fun n : ℕ => (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (1 + 2)))) (3 / 2) := by
  have hnn : ∀ n : ℕ, 0 ≤ (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (1 + 2))) := by
    intro n
    have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
    rw [sub_nonneg]
    apply one_div_le_one_div_of_le h1
    linarith
  rw [hasSum_iff_tendsto_nat_of_nonneg hnn]
  have hpart : ∀ N : ℕ, ∑ n ∈ Finset.range N, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (1 + 2)))
      = 3 / 2 - 1 / ((N : ℝ) + 1) - 1 / ((N : ℝ) + 2) := by
    intro N
    induction N with
    | zero => norm_num
    | succ k ih =>
      rw [Finset.sum_range_succ, ih]
      have h1 : (0:ℝ) < (k:ℝ) + 1 := by positivity
      push_cast
      field_simp
      ring
  simp_rw [hpart]
  have t1 : Tendsto (fun N : ℕ => 1 / ((N : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right atTop (1:ℝ) tendsto_natCast_atTop_atTop)
  have t2 : Tendsto (fun N : ℕ => 1 / ((N : ℝ) + 2)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right atTop (2:ℝ) tendsto_natCast_atTop_atTop)
  have := (tendsto_const_nhds (x := (3:ℝ) / 2)).sub t1 |>.sub t2
  simpa using this

theorem rser_one : rser 1 = 3 / 2 := hasSum_three.tsum_eq

theorem rser_ge (x : ℝ) (hx : 1 ≤ x) : 3 / 2 ≤ rser x := by
  have hnn : ∀ n : ℕ, 0 ≤ (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) := by
    intro n
    have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
    rw [sub_nonneg]
    apply one_div_le_one_div_of_le h1
    linarith
  have hle : ∀ n : ℕ, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) ≤ (x + 1) * (1 / ((n : ℝ) + 1) ^ 2) := by
    intro n
    have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
    have h2 : (0:ℝ) < (n:ℝ) + (x + 2) := by linarith
    have e : 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)) = (x + 1) * (1 / (((n:ℝ) + 1) * ((n : ℝ) + (x + 2)))) := by
      field_simp
      ring
    rw [e]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    apply one_div_le_one_div_of_le (by positivity)
    nlinarith
  have hs : Summable (fun n : ℕ => (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)))) := by
    have h0 : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) := Real.summable_one_div_nat_pow.mpr one_lt_two
    have h1 := (summable_nat_add_iff 1).mpr h0
    have h2 : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) := by
      refine h1.congr ?_
      intro n
      push_cast
      rfl
    exact Summable.of_nonneg_of_le hnn hle (h2.mul_left _)
  have hcmp : ∀ n : ℕ, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (1 + 2))) ≤ (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) := by
    intro n
    have h3 : (0:ℝ) < (n:ℝ) + (1 + 2) := by positivity
    apply sub_le_sub_left
    apply one_div_le_one_div_of_le h3
    linarith
  exact hasSum_le hcmp hasSum_three hs.hasSum

theorem chi_ofReal (L f0 x : ℝ) :
    chi L f0 (x : ℂ) = ((x * (x + 1) * (L - (-γE + rser x)) + x - f0 : ℝ) : ℂ) := by
  unfold chi
  rw [psi_ofReal]
  push_cast
  ring

theorem clause1 (h γ m F0 c : ℝ) (hh : 0 < h) (hm : 0 < m) :
    NLShearEq γ m (fun η => 1 / (h * η)) (fun _ => F0) (fun η => c * η ^ 2)
        (c * (F0 / h ^ 2 - 12 * γ * (Real.log (m / h) + γE - 1))) := by
  intro η hη
  have hu1 : deriv (fun η : ℝ => c * η ^ 2) = fun η => 2 * c * η := by
    funext x
    have : HasDerivAt (fun η : ℝ => c * η ^ 2) (c * (2 * x)) x := by
      simpa using ((hasDerivAt_id x).pow 2).const_mul c
    rw [this.deriv]; ring
  have hu2 : deriv (deriv (fun η : ℝ => c * η ^ 2)) = fun _ => 2 * c := by
    rw [hu1]
    funext x
    have : HasDerivAt (fun η : ℝ => 2 * c * η) (2 * c * 1) x := (hasDerivAt_id x).const_mul (2 * c)
    rw [this.deriv]; ring
  have hint : (fun x : ℝ => ∫ τ in (0:ℝ)..x, (Real.log τ + γE) * (2 * c))
      = fun x => (x * Real.log x - x + γE * x) * (2 * c) := by
    funext x
    rw [intervalIntegral.integral_mul_const, intervalIntegral.integral_add
      intervalIntegral.intervalIntegrable_log' intervalIntegrable_const, integral_log]
    simp
    exact Or.inl (mul_comm _ _)
  have hLam : Lam (deriv (deriv (fun η : ℝ => c * η ^ 2))) η = -((Real.log η + γE) * (2 * c)) := by
    unfold Lam
    rw [hu2]
    simp only []
    rw [hint]
    have hd : HasDerivAt (fun x : ℝ => (x * Real.log x - x + γE * x) * (2 * c))
        ((1 * Real.log η + η * η⁻¹ - 1 + γE * 1) * (2 * c)) η :=
      (((((hasDerivAt_id η).mul (Real.hasDerivAt_log hη.ne')).sub (hasDerivAt_id η)).add
        ((hasDerivAt_id η).const_mul γE)).mul_const (2 * c))
    rw [hd.deriv]
    field_simp
    ring
  have hlog : deriv (fun x : ℝ => Real.log (m * (1 / (h * x))) * deriv (fun η : ℝ => c * η ^ 2) x) η
      = 2 * c * Real.log (m * (1 / (h * η))) - 2 * c := by
    rw [hu1]
    have hinner : HasDerivAt (fun x : ℝ => m * (1 / (h * x))) (m * (-(h * 1) / (h * η) ^ 2)) η := by
      have h1 : HasDerivAt (fun x : ℝ => h * x) (h * 1) η := (hasDerivAt_id η).const_mul h
      have h2 := (h1.inv (by positivity : h * η ≠ 0))
      have h3 := h2.const_mul m
      simpa [one_div] using h3
    have hpos : m * (1 / (h * η)) ≠ 0 := by positivity
    have hl := hinner.log hpos
    have hlin : HasDerivAt (fun x : ℝ => 2 * c * x) (2 * c * 1) η := (hasDerivAt_id η).const_mul (2 * c)
    have hprod : HasDerivAt (fun x : ℝ => Real.log (m * (1 / (h * x))) * (2 * c * x))
        (m * (-(h * 1) / (h * η) ^ 2) / (m * (1 / (h * η))) * (2 * c * η)
          + Real.log (m * (1 / (h * η))) * (2 * c * 1)) η := hl.mul hlin
    show deriv (fun x : ℝ => Real.log (m * (1 / (h * x))) * (2 * c * x)) η = _
    rw [hprod.deriv]
    field_simp
    ring
  rw [hlog, hLam]
  have e1 : Real.log (m * (1 / (h * η))) = Real.log (m / h) - Real.log η := by
    rw [show m * (1 / (h * η)) = (m / h) / η by field_simp]
    rw [Real.log_div (by positivity) hη.ne']
  rw [e1]
  field_simp
  ring

theorem clause2 (L f0 : ℝ) (q : ℂ) (hf : f0 ≤ 0) (hq : -(1/2) < q.re) (hchi : chi L f0 q = 0) :
    q.im = 0 := by
  by_contra hy
  have hz : 1 ≤ (q + 2).re := by simp; linarith
  have hy' : (q + 2).im ≠ 0 := by simpa using hy
  have hpos := im_psi_pos (q + 2) hz hy'
  have hpos' : 0 < q.im * (psi (q + 2)).im := by simpa using hpos
  have hre := congrArg Complex.re hchi
  have him := congrArg Complex.im hchi
  simp only [chi, Complex.add_re, Complex.sub_re, Complex.mul_re, Complex.add_im, Complex.sub_im,
    Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im,
    Complex.zero_re, Complex.zero_im] at hre him
  set x := q.re
  set y := q.im
  set pr := (psi (q + 2)).re
  set pi' := (psi (q + 2)).im
  have key : y * pi' * ((x ^ 2 + x - y ^ 2) ^ 2 + y ^ 2 * (2 * x + 1) ^ 2) + y ^ 2 * (x ^ 2 + y ^ 2)
      - f0 * (y ^ 2 * (2 * x + 1)) = 0 := by
    linear_combination (y * (y * (2 * x + 1))) * hre - (y * (x ^ 2 + x - y ^ 2)) * him
  have hy2 : 0 < y ^ 2 := by positivity
  have hd : 0 < 2 * x + 1 := by linarith
  have h1 : 0 < y * pi' * ((x ^ 2 + x - y ^ 2) ^ 2 + y ^ 2 * (2 * x + 1) ^ 2) := by
    apply mul_pos hpos'
    have : 0 < y ^ 2 * (2 * x + 1) ^ 2 := by positivity
    nlinarith [sq_nonneg (x ^ 2 + x - y ^ 2)]
  have h2 : 0 ≤ y ^ 2 * (x ^ 2 + y ^ 2) := by positivity
  have h3 : 0 ≤ -(f0 * (y ^ 2 * (2 * x + 1))) := by
    have : 0 ≤ y ^ 2 * (2 * x + 1) := by positivity
    nlinarith
  linarith

theorem clause3 (L f0 x : ℝ) (hf : f0 ≤ 0) (hL : L < 1 - γE + f0 / 2) (hx : 1 ≤ x) :
    chi L f0 (x : ℂ) ≠ 0 := by
  rw [chi_ofReal]
  intro h
  have h0 : x * (x + 1) * (L - (-γE + rser x)) + x - f0 = 0 := by exact_mod_cast h
  have hr := rser_ge x hx
  have hxx : 0 < x * (x + 1) := by positivity
  have hb : x * (x + 1) * (L - (-γE + rser x)) < x * (x + 1) * (f0 / 2 - 1 / 2) := by
    apply mul_lt_mul_of_pos_left _ hxx
    linarith
  nlinarith [mul_nonneg (sub_nonneg.mpr hx) (by linarith : (0:ℝ) ≤ x + 2), mul_nonneg (sub_nonneg.mpr hx) (by linarith : (0:ℝ) ≤ x)]

theorem clause4 (L f0 : ℝ) : chi L f0 1 = ((2 * (L - (1 - γE + f0 / 2)) : ℝ) : ℂ) := by
  have := chi_ofReal L f0 1
  rw [rser_one] at this
  rw [show ((1:ℝ) : ℂ) = 1 by simp] at this
  rw [this]
  push_cast
  ring

theorem rterm_nonneg (x : ℝ) (hx : 1 ≤ x) (n : ℕ) :
    0 ≤ (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) := by
  have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
  rw [sub_nonneg]
  apply one_div_le_one_div_of_le h1
  linarith

theorem rterm_le (x : ℝ) (hx : 1 ≤ x) (n : ℕ) :
    (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2))) ≤ (x + 1) * (1 / ((n : ℝ) + 1) ^ 2) := by
  have h1 : (0:ℝ) < (n:ℝ) + 1 := by positivity
  have h2 : (0:ℝ) < (n:ℝ) + (x + 2) := by linarith
  have e : 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)) = (x + 1) * (1 / (((n:ℝ) + 1) * ((n : ℝ) + (x + 2)))) := by
    field_simp
    ring
  rw [e]
  apply mul_le_mul_of_nonneg_left _ (by linarith)
  apply one_div_le_one_div_of_le (by positivity)
  nlinarith

theorem summable_sq : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) := by
  have h0 : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) := Real.summable_one_div_nat_pow.mpr one_lt_two
  have h1 := (summable_nat_add_iff 1).mpr h0
  refine h1.congr ?_
  intro n
  push_cast
  rfl

theorem rser_summable (x : ℝ) (hx : 1 ≤ x) :
    Summable (fun n : ℕ => (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + (x + 2)))) :=
  Summable.of_nonneg_of_le (rterm_nonneg x hx) (rterm_le x hx) (summable_sq.mul_left _)

theorem rser_continuousOn (B : ℝ) : ContinuousOn rser (Icc 1 B) := by
  unfold rser
  apply continuousOn_tsum (u := fun n : ℕ => (B + 1) * (1 / ((n : ℝ) + 1) ^ 2))
  · intro n
    apply ContinuousOn.sub continuousOn_const
    apply ContinuousOn.div continuousOn_const (by fun_prop)
    intro y hy
    have : (0:ℝ) ≤ (n:ℝ) := by positivity
    have := hy.1
    linarith
  · exact summable_sq.mul_left _
  · intro n y hy
    rw [Real.norm_of_nonneg (rterm_nonneg y hy.1 n)]
    refine (rterm_le y hy.1 n).trans ?_
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    linarith [hy.2]

theorem rser_lower (N : ℕ) (hN : 1 ≤ N) :
    (∑ i ∈ Finset.range N, 1 / ((i : ℝ) + 1)) - 1 ≤ rser (N : ℝ) := by
  have hN' : (1:ℝ) ≤ (N:ℝ) := by exact_mod_cast hN
  have h1 : ∑ n ∈ Finset.range N, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + ((N:ℝ) + 2))) ≤ rser (N : ℝ) :=
    (rser_summable (N:ℝ) hN').sum_le_tsum (Finset.range N) (fun i _ => rterm_nonneg (N:ℝ) hN' i)
  have h2 : ∑ n ∈ Finset.range N, 1 / ((n : ℝ) + ((N:ℝ) + 2)) ≤ 1 := by
    have hb : ∀ n ∈ Finset.range N, 1 / ((n : ℝ) + ((N:ℝ) + 2)) ≤ 1 / (N:ℝ) := by
      intro n _
      have : (0:ℝ) ≤ (n:ℝ) := by positivity
      apply one_div_le_one_div_of_le (by linarith)
      linarith
    refine (Finset.sum_le_sum hb).trans ?_
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    have : (N:ℝ) ≠ 0 := by linarith
    field_simp
    exact le_refl _
  rw [Finset.sum_sub_distrib] at h1
  linarith

theorem clause5 (L f0 : ℝ) (hL : 1 - γE + f0 / 2 < L) : ∃ x : ℝ, 1 < x ∧ chi L f0 (x : ℂ) = 0 := by
  obtain ⟨N, hN1, hNK⟩ : ∃ N : ℕ, 1 ≤ N ∧ L + γE + 2 + |f0| ≤ ∑ i ∈ Finset.range N, 1 / ((i : ℝ) + 1) := by
    have := (Real.tendsto_sum_range_one_div_nat_succ_atTop.eventually_ge_atTop (L + γE + 2 + |f0|)).and
      (eventually_ge_atTop 1)
    obtain ⟨N, h1, h2⟩ := this.exists
    exact ⟨N, h2, h1⟩
  have hB : (1:ℝ) ≤ (N:ℝ) := by exact_mod_cast hN1
  have hr := rser_lower N hN1
  set B : ℝ := (N:ℝ)
  set cf : ℝ → ℝ := fun x => x * (x + 1) * (L - (-γE + rser x)) + x - f0 with hcf
  have hcont : ContinuousOn cf (Icc 1 B) := by
    have := rser_continuousOn B
    simp only [hcf]
    fun_prop
  have hc1 : 0 < cf 1 := by
    simp only [hcf]
    rw [rser_one]
    linarith
  have hcB : cf B < 0 := by
    simp only [hcf]
    have hrB : L + γE + 1 + |f0| ≤ rser B := by linarith
    have hBB : 0 < B * (B + 1) := by positivity
    have h1 : B * (B + 1) * (L - (-γE + rser B)) ≤ B * (B + 1) * (-(1 + |f0|)) := by
      apply mul_le_mul_of_nonneg_left _ hBB.le
      linarith
    have habs : -f0 ≤ |f0| := neg_le_abs f0
    have habs0 : 0 ≤ |f0| := abs_nonneg f0
    nlinarith [mul_nonneg (sub_nonneg.mpr hB) habs0, mul_nonneg hBB.le habs0]
  have hmem : (0:ℝ) ∈ Icc (cf B) (cf 1) := ⟨hcB.le, hc1.le⟩
  obtain ⟨x, hx, hx0⟩ := intermediate_value_Icc' hB hcont hmem
  refine ⟨x, ?_, ?_⟩
  · rcases eq_or_lt_of_le hx.1 with h | h
    · rw [← h] at hx0
      linarith
    · exact h
  · rw [chi_ofReal]
    have : x * (x + 1) * (L - (-γE + rser x)) + x - f0 = 0 := hx0
    exact_mod_cast this

/-- **Full-response stability of the anomaly model at de Sitter ends (homogeneous shear).**
(1) Contracting de Sitter, `a = 1/(hη)` on `η > 0` (Hubble rate `-h`; `η → 0⁺` is the infinite
past), constant `F = F0`: for every Weyl coefficient `γ`, every renormalisation scale `m > 0` and
every `F0`, `u = c η²` solves the full non-local shear equation with history starting at the past
conformal boundary; its shear rate `ġ = u/a` equals `c/(h² a³)`; the scale factor decreases; and the
amplification of the shear rate up to any fixed time from earlier initial times is unbounded.
(2) Expanding de Sitter end with `F ≤ 0` (`f0 = F/(6γH²) ≤ 0`): every zero of the characteristic
function with `Re q > -1/2` is real.
(3) If moreover `log(m/H) < 1 - γ_E + f0/2` (i.e. `m < m_c := H·exp(1 - γ_E + F/(12γH²))`), the
characteristic function has no real zero `q ≥ 1`: no late-time mode with non-decaying shear rate.
(4) The threshold is sharp: `χ(1) = 2(log(m/H) - (1 - γ_E + f0/2))`, so `q = 1` (constant shear
rate, `g ∝ log a`) is a zero exactly at `m = m_c`.
(5) Above the threshold (`m > m_c`, any sign of `F`) the characteristic function has a real zero
`q > 1`: a late-time mode whose shear rate `ġ ∝ a^(q-1)` grows exponentially in cosmic time. -/
theorem anom_stability_full :
    -- (1) contracting de Sitter: exact growing solution for all parameters
    (∀ h γ m F0 c : ℝ, 0 < h → 0 < m →
      NLShearEq γ m (fun η => 1 / (h * η)) (fun _ => F0) (fun η => c * η ^ 2)
        (c * (F0 / h ^ 2 - 12 * γ * (Real.log (m / h) + γE - 1))) ∧
      (∀ η : ℝ, 0 < η → c * η ^ 2 / (1 / (h * η)) = c / (h ^ 2 * (1 / (h * η)) ^ 3)) ∧
      (∀ η0 η1 : ℝ, 0 < η0 → η0 < η1 → 1 / (h * η1) < 1 / (h * η0)) ∧
      (c ≠ 0 → ∀ η1 M : ℝ, 0 < η1 → ∃ η0 : ℝ, 0 < η0 ∧ η0 < η1 ∧
        M * |c * η0 ^ 2 / (1 / (h * η0))| < |c * η1 ^ 2 / (1 / (h * η1))|)) ∧
    -- (2) expanding de Sitter end, F ≤ 0: all characteristic exponents with Re q > -1/2 are real
    (∀ (L f0 : ℝ) (q : ℂ), f0 ≤ 0 → -(1 / 2) < q.re → chi L f0 q = 0 → q.im = 0) ∧
    -- (3) below the threshold there is no exponent q ≥ 1
    (∀ L f0 x : ℝ, f0 ≤ 0 → L < 1 - γE + f0 / 2 → 1 ≤ x → chi L f0 (x : ℂ) ≠ 0) ∧
    -- (4) the threshold is sharp
    (∀ L f0 : ℝ, chi L f0 1 = ((2 * (L - (1 - γE + f0 / 2)) : ℝ) : ℂ)) ∧
    -- (5) above the threshold there is a growing mode
    (∀ L f0 : ℝ, 1 - γE + f0 / 2 < L → ∃ x : ℝ, 1 < x ∧ chi L f0 (x : ℂ) = 0) := by
  refine ⟨?_, clause2, clause3, clause4, clause5⟩
  intro h γ m F0 c hh hm
  refine ⟨clause1 h γ m F0 c hh hm, ?_, ?_, ?_⟩
  · intro η hη
    field_simp
  · intro η0 η1 h0 h01
    apply one_div_lt_one_div_of_lt (by positivity)
    exact mul_lt_mul_of_pos_left h01 hh
  · intro hc η1 M hη1
    have e : ∀ η : ℝ, 0 < η → |c * η ^ 2 / (1 / (h * η))| = |c| * h * η ^ 3 := by
      intro η hη
      have : c * η ^ 2 / (1 / (h * η)) = c * (h * η ^ 3) := by field_simp
      rw [this, abs_mul, abs_of_pos (by positivity : 0 < h * η ^ 3)]
      ring
    have hcpos : 0 < |c| := abs_pos.mpr hc
    -- choose η0 small
    obtain ⟨η0, h0, h01, hlt⟩ : ∃ η0 : ℝ, 0 < η0 ∧ η0 < η1 ∧ M * η0 ^ 3 < η1 ^ 3 := by
      by_cases hM : M ≤ 0
      · refine ⟨η1 / 2, by positivity, by linarith, ?_⟩
        have : M * (η1 / 2) ^ 3 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hM (by positivity)
        have : 0 < η1 ^ 3 := by positivity
        linarith
      · rw [not_le] at hM
        refine ⟨η1 / (2 * (M + 1)), by positivity, ?_, ?_⟩
        · rw [div_lt_iff₀ (by positivity)]
          nlinarith
        · have hM1 : 0 < M + 1 := by linarith
          have : M * (η1 / (2 * (M + 1))) ^ 3 = η1 ^ 3 * (M / (8 * (M + 1) ^ 3)) := by
            field_simp
            ring
          rw [this]
          have hfrac : M / (8 * (M + 1) ^ 3) < 1 := by
            rw [div_lt_one (by positivity)]
            nlinarith [pow_pos hM1 2, pow_pos hM1 3]
          have : 0 < η1 ^ 3 := by positivity
          nlinarith
    refine ⟨η0, h0, h01, ?_⟩
    rw [e η0 h0, e η1 hη1]
    have : 0 < |c| * h := by positivity
    nlinarith

end AnomStabilityFull
```

## Appendix C. `anom-stability-scalar`: Challenge.lean (sha256 c76efcfb1e2573fa0e7de288d8420f0659417ca7ae0ace8043eeec87168804c4) and src/Main.lean as verified (sha256 40d5cbb5e25ac45e056243121e162777ba84d1442d367e0868962a9bed714e1c)
```lean
import Mathlib

open Set Filter Topology

namespace AnomStabilityScalar

/-! Conformal scalar perturbations `δg_ab = 2σ g_ab`, `σ = σ(t)·cos(k·x)`, of a spatially flat FRW
solution `g = -dt² + a(t)² dx²` of the conformal-anomaly model `G_ab = S_cl,ab + T^Q_ab`,
`T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H`, with classical matter of perfect-fluid type (no anisotropic stress;
energy density, pressure and velocity perturbations unconstrained). The perturbed metric stays
conformally flat, so the non-local Weyl term of the full quantum stress tensor does not contribute:
the mode equation is the same in the local and in the full model. Units `8πG = 1`.
Model definitions, not quantum field theory. -/

/-- Squared mass of the conformal scalar mode: `M² = (2β ä/a - 1)/α`. -/
noncomputable def Msq (α β : ℝ) (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  (2 * β * (deriv (deriv a) t / a t) - 1) / α

/-- Conformal scalar mode equation `σ̈ + 3Hσ̇ + (k²/a² + M²)σ = 0`, `H = ȧ/a` (the traceless
spatial part of the linearised field equation for `δg = 2σ g`, divided by `2α k²/a²`). -/
def ConfScalarEq (α β k : ℝ) (a σ : ℝ → ℝ) : Prop :=
  Differentiable ℝ σ ∧ ∀ t, HasDerivAt (deriv σ)
    (-(3 * (deriv a t / a t) * deriv σ t) - (k ^ 2 / a t ^ 2 + Msq α β a t) * σ t) t

/-- **Conformal scalar sector of the anomaly model: no stability uniform in the initial time on a
contracting background, and the flat-space tachyon.**
(1) Liouville identity: for two solutions of the conformal scalar mode equation on any background
`a > 0`, `a³·(σ₁σ̇₂ - σ₂σ̇₁)` is constant in time.
(2) Hence the fundamental pair of solutions with unit data at an initial time `t₀` satisfies
`|X₁(t₁)|² + |X₂(t₁)|² ≥ 2·(a(t₀)/a(t₁))³`, `X = (σ, σ̇)`: the transfer matrix from `t₀` to `t₁` is at
least `(a(t₀)/a(t₁))^{3/2}` in norm, for every wave number, every `α ≠ 0`, `β`, and every background.
On a background that contracts by an unbounded factor it is unbounded.
(3) Flat space (`a = 1`), `α > 0`: for every `k² < 1/α` the mode `σ = exp(√(1/α - k²)·t)` solves the
equation (exponential growth). -/
theorem anom_stability_scalar :
    -- (1) Liouville identity
    (∀ (α β k : ℝ) (a s1 s2 : ℝ → ℝ), Differentiable ℝ a → (∀ t, 0 < a t) →
      ConfScalarEq α β k a s1 → ConfScalarEq α β k a s2 → ∀ t0 t1 : ℝ,
        a t1 ^ 3 * (s1 t1 * deriv s2 t1 - s2 t1 * deriv s1 t1)
          = a t0 ^ 3 * (s1 t0 * deriv s2 t0 - s2 t0 * deriv s1 t0)) ∧
    -- (2) lower bound on the transfer matrix
    (∀ (α β k : ℝ) (a s1 s2 : ℝ → ℝ), Differentiable ℝ a → (∀ t, 0 < a t) →
      ConfScalarEq α β k a s1 → ConfScalarEq α β k a s2 → ∀ t0 t1 : ℝ,
        s1 t0 = 1 → deriv s1 t0 = 0 → s2 t0 = 0 → deriv s2 t0 = 1 →
        2 * (a t0 / a t1) ^ 3
          ≤ (s1 t1 ^ 2 + deriv s1 t1 ^ 2) + (s2 t1 ^ 2 + deriv s2 t1 ^ 2)) ∧
    -- (3) flat-space tachyon for α > 0
    (∀ α β k : ℝ, 0 < α → k ^ 2 < 1 / α →
      ConfScalarEq α β k (fun _ => 1) (fun t => Real.exp (Real.sqrt (1 / α - k ^ 2) * t)) ∧
      0 < Real.sqrt (1 / α - k ^ 2)) := by
  sorry

end AnomStabilityScalar
```
Certifies (1)–(3) for the stated ODE. Does NOT certify: that `ConfScalarEq` is the linearised field equation (sympy run 3; RefB2 independently, #414/#415); existence of the fundamental pair (linear ODE theory); the perfect-fluid matter assumption; non-conformal scalar modes.
```lean
import Mathlib

open Set Filter Topology

namespace AnomStabilityScalar

/-! Conformal scalar perturbations `δg_ab = 2σ g_ab`, `σ = σ(t)·cos(k·x)`, of a spatially flat FRW
solution `g = -dt² + a(t)² dx²` of the conformal-anomaly model `G_ab = S_cl,ab + T^Q_ab`,
`T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H`, with classical matter of perfect-fluid type (no anisotropic stress;
energy density, pressure and velocity perturbations unconstrained). The perturbed metric stays
conformally flat, so the non-local Weyl term of the full quantum stress tensor does not contribute:
the mode equation is the same in the local and in the full model. Units `8πG = 1`.
Model definitions, not quantum field theory. -/

/-- Squared mass of the conformal scalar mode: `M² = (2β ä/a - 1)/α`. -/
noncomputable def Msq (α β : ℝ) (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  (2 * β * (deriv (deriv a) t / a t) - 1) / α

/-- Conformal scalar mode equation `σ̈ + 3Hσ̇ + (k²/a² + M²)σ = 0`, `H = ȧ/a` (the traceless
spatial part of the linearised field equation for `δg = 2σ g`, divided by `2α k²/a²`). -/
def ConfScalarEq (α β k : ℝ) (a σ : ℝ → ℝ) : Prop :=
  Differentiable ℝ σ ∧ ∀ t, HasDerivAt (deriv σ)
    (-(3 * (deriv a t / a t) * deriv σ t) - (k ^ 2 / a t ^ 2 + Msq α β a t) * σ t) t

theorem liouville (α β k : ℝ) (a s1 s2 : ℝ → ℝ) (ha : Differentiable ℝ a) (hpos : ∀ t, 0 < a t)
    (h1 : ConfScalarEq α β k a s1) (h2 : ConfScalarEq α β k a s2) (t0 t1 : ℝ) :
    a t1 ^ 3 * (s1 t1 * deriv s2 t1 - s2 t1 * deriv s1 t1)
      = a t0 ^ 3 * (s1 t0 * deriv s2 t0 - s2 t0 * deriv s1 t0) := by
  have hd : ∀ t, HasDerivAt (fun t => a t ^ 3 * (s1 t * deriv s2 t - s2 t * deriv s1 t)) 0 t := by
    intro t
    have da := (ha t).hasDerivAt
    have d1 := (h1.1 t).hasDerivAt
    have d2 := (h2.1 t).hasDerivAt
    have e1 := h1.2 t
    have e2 := h2.2 t
    have hW := (d1.mul e2).sub (d2.mul e1)
    have := (da.pow 3).mul hW
    convert this using 1
    have hne : a t ≠ 0 := (hpos t).ne'
    simp only [Pi.mul_apply, Pi.pow_apply, Pi.sub_apply]
    field_simp
    ring
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t1 t0

/-- **Conformal scalar sector of the anomaly model: no stability uniform in the initial time on a
contracting background, and the flat-space tachyon.**
(1) Liouville identity: for two solutions of the conformal scalar mode equation on any background
`a > 0`, `a³·(σ₁σ̇₂ - σ₂σ̇₁)` is constant in time.
(2) Hence the fundamental pair of solutions with unit data at an initial time `t₀` satisfies
`|X₁(t₁)|² + |X₂(t₁)|² ≥ 2·(a(t₀)/a(t₁))³`, `X = (σ, σ̇)`: the transfer matrix from `t₀` to `t₁` is at
least `(a(t₀)/a(t₁))^{3/2}` in norm, for every wave number, every `α ≠ 0`, `β`, and every background.
On a background that contracts by an unbounded factor it is unbounded.
(3) Flat space (`a = 1`), `α > 0`: for every `k² < 1/α` the mode `σ = exp(√(1/α - k²)·t)` solves the
equation (exponential growth). -/
theorem anom_stability_scalar :
    -- (1) Liouville identity
    (∀ (α β k : ℝ) (a s1 s2 : ℝ → ℝ), Differentiable ℝ a → (∀ t, 0 < a t) →
      ConfScalarEq α β k a s1 → ConfScalarEq α β k a s2 → ∀ t0 t1 : ℝ,
        a t1 ^ 3 * (s1 t1 * deriv s2 t1 - s2 t1 * deriv s1 t1)
          = a t0 ^ 3 * (s1 t0 * deriv s2 t0 - s2 t0 * deriv s1 t0)) ∧
    -- (2) lower bound on the transfer matrix
    (∀ (α β k : ℝ) (a s1 s2 : ℝ → ℝ), Differentiable ℝ a → (∀ t, 0 < a t) →
      ConfScalarEq α β k a s1 → ConfScalarEq α β k a s2 → ∀ t0 t1 : ℝ,
        s1 t0 = 1 → deriv s1 t0 = 0 → s2 t0 = 0 → deriv s2 t0 = 1 →
        2 * (a t0 / a t1) ^ 3
          ≤ (s1 t1 ^ 2 + deriv s1 t1 ^ 2) + (s2 t1 ^ 2 + deriv s2 t1 ^ 2)) ∧
    -- (3) flat-space tachyon for α > 0
    (∀ α β k : ℝ, 0 < α → k ^ 2 < 1 / α →
      ConfScalarEq α β k (fun _ => 1) (fun t => Real.exp (Real.sqrt (1 / α - k ^ 2) * t)) ∧
      0 < Real.sqrt (1 / α - k ^ 2)) := by
  refine ⟨liouville, ?_, ?_⟩
  · intro α β k a s1 s2 ha hpos h1 h2 t0 t1 e1 e2 e3 e4
    have hL := liouville α β k a s1 s2 ha hpos h1 h2 t0 t1
    rw [e1, e2, e3, e4] at hL
    have hp1 := hpos t1
    have hW : s1 t1 * deriv s2 t1 - s2 t1 * deriv s1 t1 = (a t0 / a t1) ^ 3 := by
      rw [div_pow]
      field_simp
      linarith
    nlinarith [sq_nonneg (s1 t1 - deriv s2 t1), sq_nonneg (s2 t1 + deriv s1 t1)]
  · intro α β k hα hk
    have hr : 0 < 1 / α - k ^ 2 := by linarith
    set r := Real.sqrt (1 / α - k ^ 2) with hrdef
    have hr2 : r ^ 2 = 1 / α - k ^ 2 := Real.sq_sqrt hr.le
    have hd : ∀ t, HasDerivAt (fun t : ℝ => Real.exp (r * t)) (Real.exp (r * t) * r) t := by
      intro t
      have := ((hasDerivAt_id t).const_mul r).exp
      simpa using this
    have hderiv : deriv (fun t : ℝ => Real.exp (r * t)) = fun t => Real.exp (r * t) * r := by
      funext t; exact (hd t).deriv
    refine ⟨⟨fun t => (hd t).differentiableAt, ?_⟩, Real.sqrt_pos.mpr hr⟩
    intro t
    rw [hderiv]
    have h2 : HasDerivAt (fun t : ℝ => Real.exp (r * t) * r) (Real.exp (r * t) * r * r) t :=
      (hd t).mul_const r
    convert h2 using 1
    unfold Msq
    simp
    field_simp
    have hα' : α ≠ 0 := hα.ne'
    have : r ^ 2 * α = 1 - k ^ 2 * α := by rw [hr2]; field_simp
    nlinarith [this, Real.exp_pos (r * t)]

end AnomStabilityScalar
```

## Appendix D. Scripts and outputs (math_python)
**D.1 (run 1)**
```python
import mpmath as mp, cmath, math
mp.mp.dps=20; GE=mp.euler; psi=mp.digamma
# --- 1. expanding dS (history from -inf): u=|eta|^-q, a=1/(H|eta|)
def weyl_lhs(q,eta,H,m):
    A=-eta
    u2=lambda e: q*(q+1)*(-e)**(-q-2); u3=lambda e: q*(q+1)*(q+2)*(-e)**(-q-3)
    Lam=-mp.quad(lambda tau:(mp.log(tau)+GE)*u3(eta-tau),[0,A,10*A,1000*A,mp.inf])
    val=mp.log(m/(H*A))*u2(eta)+(1/A)*q*A**(-q-1)-Lam
    return val/A**(-q-2)
chiE=lambda q,L: q*(q+1)*(L-psi(q+2))+q
for q in (mp.mpf('0.45'),mp.mpf(1),mp.mpc(1.5,0.7)):
    print('[1] expanding q=',q,': quadrature',mp.nstr(weyl_lhs(q,mp.mpf('-0.7'),mp.mpf('1.3'),mp.mpf('0.4')),12),' formula',mp.nstr(chiE(q,mp.log(mp.mpf('0.4')/mp.mpf('1.3'))),12))
# --- 2. contracting dS (history from eta=0): u=eta^nu, a=1/(h eta)
def rl_lhs(nu,eta,h,m):
    u2=lambda e: nu*(nu-1)*e**(nu-2); u3=lambda e: nu*(nu-1)*(nu-2)*e**(nu-3)
    Lam=-mp.quad(lambda tau:(mp.log(tau)+GE)*u3(eta-tau),[0,eta/2,eta])
    val=mp.log(m/(h*eta))*u2(eta)-(1/eta)*nu*eta**(nu-1)-Lam
    return val/eta**(nu-2)
J=lambda nu,L: nu*(nu-1)*(L-psi(nu-1))-nu
for nu in (mp.mpf('2.6'),mp.mpf(3),mp.mpf('4.5')):
    print('[2] contracting nu=',nu,': quadrature',mp.nstr(rl_lhs(nu,mp.mpf('0.7'),mp.mpf('1.3'),mp.mpf('0.4')),12),' formula',mp.nstr(J(nu,mp.log(mp.mpf('0.4')/mp.mpf('1.3'))),12))
print('[2] J(2,L)-(2(L+gamma_E)-2) at L=0.3:',mp.nstr(J(mp.mpf(2)+mp.mpf('1e-15'),mp.mpf('0.3'))-(2*(mp.mpf('0.3')+GE)-2),5))
# --- 3. predicted late-time exponent q(m): real root in (0,inf) of chiE(q,L)=f0
def qroot(f0,L):
    f=lambda q: chiE(q,L)-f0
    # f(0)=-f0>0 for f0<0 ; find sign change
    lo=mp.mpf(0); x=mp.mpf('0.01')
    while f(x)>0 and x<200: lo=x; x*=1.3
    return mp.findroot(f,(lo,x),solver='bisect',tol=1e-14,maxsteps=200)
tab=[('cosh N=4 (H=1,F=-3,gam=1/3)',1.0,-3.0,1/3,[0.1,0.3,1.0,0.4,0.5,0.6,0.7,0.8]),
     ('cosh Dirac (gam=6/11)',1.0,-3.0,6/11,[0.1,0.3,1.0,0.4,0.5,0.6,0.7,0.8]),
     ('W N=4 (H=1,F=-19/5,gam=2/5)',1.0,-3.8,0.4,[0.03,0.1,0.3,1.0,0.4,0.5,0.6,0.7,0.8]),
     ('U N=4 (H=1.1,F=-120,gam=38/3)',1.1,-120.0,38/3,[0.01,0.03,0.1,0.3,1.0])]
for nm,H,F,gam,ms in tab:
    f0=mp.mpf(F)/(6*gam*H*H); mc=H*mp.exp(1-GE+f0/2)
    print('[3]',nm,': f0=%.4f  m_c=%.4f |'%(f0,mc),' '.join('m=%g:q=%.3f'%(m,qroot(f0,mp.log(mp.mpf(m)/H))) for m in ms))
# --- 4. complex roots: winding number of chiE-f0 around rectangle Re in [-0.45,R], |Im|<=R
def winding(f,x0,x1,y1,n=4000):
    pts=[]
    for i in range(n): pts.append(mp.mpc(x0+(x1-x0)*i/n,-y1))
    for i in range(n): pts.append(mp.mpc(x1,-y1+2*y1*i/n))
    for i in range(n): pts.append(mp.mpc(x1-(x1-x0)*i/n,y1))
    for i in range(n): pts.append(mp.mpc(x0,y1-2*y1*i/n))
    tot=0.0; prev=cmath.phase(complex(f(pts[0])))
    for p in pts[1:]+[pts[0]]:
        ph=cmath.phase(complex(f(p))); d=ph-prev
        while d>math.pi: d-=2*math.pi
        while d<-math.pi: d+=2*math.pi
        tot+=d; prev=ph
    return tot/(2*math.pi)
mp.mp.dps=15
for nm,f0,L in (('cosh m=0.1',-1.5,math.log(0.1)),('cosh m=0.7',-1.5,math.log(0.7)),('cosh m=1',-1.5,0.0),('W m=0.3',-1.5833,math.log(0.3)),('U m=0.3',-1.3050,math.log(0.3/1.1)),('f0=0 L=-2',0.0,-2.0),('f0=+20 L=-1 (weak curvature)',20.0,-1.0),('f0=+0.2 L=-1',0.2,-1.0)):
    f=lambda q: chiE(q,L)-f0
    w=winding(f,-0.45,30.0,30.0)
    print('[4]',nm,': number of zeros in -0.45<Re q<30, |Im q|<30 =',round(w,3))
# identity: non-real root => f0 = (A|q(q+1)|^2+|q|^2)/(2x+1), A=Im psi/Im q
f0,L=20.0,-1.0
r=mp.findroot(lambda q: chiE(q,L)-f0,mp.mpc(2,3))
x,y=r.real,r.imag; A=psi(r+2).imag/y
print('[4] f0=20,L=-1: complex root q =',mp.nstr(r,10),'| (A|q(q+1)|^2+|q|^2)/(2x+1) =',mp.nstr((A*abs(r*(r+1))**2+abs(r)**2)/(2*x+1),10))
```
```
[1] expanding q= 0.45 : quadrature -0.761688419375  formula -0.761688419375
[1] expanding q= 1.0 : quadrature -3.20287866288  formula -3.20287866288
[1] expanding q= (1.5 + 0.7j) : quadrature (-5.3864046445 - 6.50261492037j)  formula (-5.3864046445 - 6.50261492037j)
[2] contracting nu= 2.6 : quadrature -8.02756218832  formula -8.02756218832
[2] contracting nu= 3.0 : quadrature -12.6086359886  formula -12.6086359886
[2] contracting nu= 4.5 : quadrature -40.4385332825  formula -40.4385332825
[2] J(2,L)-(2(L+gamma_E)-2) at L=0.3: -1.6582e-15
[3] cosh N=4 (H=1,F=-3,gam=1/3) : f0=-1.5000  m_c=0.7209 | m=0.1:q=0.451 m=0.3:q=0.657 m=1:q=1.219 m=0.4:q=0.743 m=0.5:q=0.825 m=0.6:q=0.905 m=0.7:q=0.984 m=0.8:q=1.062
[3] cosh Dirac (gam=6/11) : f0=-0.9167  m_c=0.9651 | m=0.1:q=0.322 m=0.3:q=0.496 m=1:q=1.027 m=0.4:q=0.572 m=0.5:q=0.648 m=0.6:q=0.722 m=0.7:q=0.797 m=0.8:q=0.873
[3] W N=4 (H=1,F=-19/5,gam=2/5) : f0=-1.5833  m_c=0.6915 | m=0.03:q=0.347 m=0.1:q=0.467 m=0.3:q=0.677 m=1:q=1.242 m=0.4:q=0.764 m=0.5:q=0.847 m=0.6:q=0.927 m=0.7:q=1.007 m=0.8:q=1.085
[3] U N=4 (H=1.1,F=-120,gam=38/3) : f0=-1.3049  m_c=0.8743 | m=0.01:q=0.237 m=0.03:q=0.294 m=0.1:q=0.399 m=0.3:q=0.584 m=1:q=1.089
[4] number of zeros in -0.45<Re q<30, |Im q|<30: cosh m=0.1: 1.0 ; cosh m=0.7: 1.0 ; cosh m=1: 1.0 ; W m=0.3: 1.0 ; U m=0.3: 1.0 ; f0=0 L=-2: 1.0 ; f0=+20 L=-1 (weak curvature): 2.0 ; f0=+0.2 L=-1: 2.0
[4] f0=20,L=-1: complex root q = (0.3085303499 + 2.72721046j) | (A|q(q+1)|^2+|q|^2)/(2x+1) = 20.0
(20 s; the eight [4] lines are condensed into one)
```
**D.2 (run 2)**
```python
import sympy as sp, time
T0=time.time()
t,x,y,z,ep,al,be,k=sp.symbols('t x y z epsilon alpha beta k')
a=sp.Function('a')(t); X=[t,x,y,z]; n=range(4)
tr=lambda e: sp.expand(sp.series(sp.expand(e),ep,0,2).removeO()) if e.has(ep) else sp.expand(e)
def tensors(gm,gi):
    Ga=[[[tr(sum(gi[i,l]*(sp.diff(gm[l,j],X[m])+sp.diff(gm[l,m],X[j])-sp.diff(gm[j,m],X[l])) for l in n)/2) for m in n] for j in n] for i in n]
    Rm=lambda i,j,m,q: sp.diff(Ga[i][j][q],X[m])-sp.diff(Ga[i][j][m],X[q])+sum(Ga[i][m][l]*Ga[l][j][q]-Ga[i][q][l]*Ga[l][j][m] for l in n)
    Riem=[[[[tr(Rm(i,j,m,q)) for q in n] for m in n] for j in n] for i in n]
    Ric=sp.Matrix(4,4,lambda j,q: tr(sum(Riem[i][j][i][q] for i in n)))
    R=tr(sum(gi[i,j]*Ric[i,j] for i in n for j in n))
    ddR=sp.Matrix(4,4,lambda i,j: tr(sp.diff(R,X[i],X[j])-sum(Ga[l][i][j]*sp.diff(R,X[l]) for l in n)))
    box=tr(sum(gi[i,j]*ddR[i,j] for i in n for j in n))
    mm=lambda A,B: (A*B).applyfunc(tr)
    RR=mm(mm(Ric,gi),Ric); R2=tr(sum(gi[i,j]*RR[i,j] for i in n for j in n))
    H3=(RR-sp.Rational(2,3)*R*Ric-R2/2*gm+R**2/4*gm).applyfunc(tr)
    A1=(2*R*Ric-R**2/2*gm-2*ddR+2*box*gm).applyfunc(tr)
    G=(Ric-R*gm/2).applyfunc(tr)
    Rl=lambda i,j,m,q: sum(gm[i,s]*Riem[s][j][m][q] for s in n)
    Ru=mm(mm(gi,Ric),gi)
    C=lambda i,j,m,q: tr(Rl(i,j,m,q)-(gm[i,m]*Ric[j,q]-gm[i,q]*Ric[j,m]-gm[j,m]*Ric[i,q]+gm[j,q]*Ric[i,m])/2+R*(gm[i,m]*gm[j,q]-gm[i,q]*gm[j,m])/6)
    W=sp.Matrix(4,4,lambda i,j: tr(sum(C(i,m,j,q)*Ru[m,q] for m in n for q in n)))
    E=(G-(-be*(H3+2*W)+al/6*A1)).applyfunc(tr)
    return (gi*E).applyfunc(tr),R
first=lambda e: sp.diff(e,ep).subs(ep,0)
H=sp.diff(a,t)/a; Hd=sp.diff(H,t); Rb=6*(Hd+2*H**2)
F=1-2*be*H**2-al*Rb/3; Q=F-4*be*Hd
A0=sp.Symbol('A0',positive=True); A1s,A2s,A3s,A4s,A5s=sp.symbols('A1 A2 A3 A4 A5')
def sub(e):
    for nd,s in ((5,A5s),(4,A4s),(3,A3s),(2,A2s),(1,A1s)): e=e.subs(sp.diff(a,t,nd),s)
    return sp.factor(sp.simplify(e.subs(a,A0)))
# ---------- vector sector: g_tx = eps a S(t) cos(kz)
S=sp.Function('S')(t)
gm=sp.Matrix(4,4,lambda i,j:0); gm[0,0]=-1; gm[1,1]=gm[2,2]=gm[3,3]=a**2; gm[0,1]=gm[1,0]=ep*a*S*sp.cos(k*z)
gi=sp.Matrix(4,4,lambda i,j:0); gi[0,0]=-1; gi[1,1]=gi[2,2]=gi[3,3]=1/a**2; gi[0,1]=gi[1,0]=ep*S*sp.cos(k*z)/a
M,R=tensors(gm,gi)
print('vector: delta R =',sp.simplify(first(R)),' %.0fs'%(time.time()-T0))
exz=sp.expand(first(M[1,3])/sp.sin(k*z)); etx=sp.expand(first(M[0,1])/sp.cos(k*z))
# claims: delta E^x_z = -(k/(2 a^3)) d/dt[a^2 F S] * c1 ;  delta E^t_x = (k^2/(2a)) * Fv * S
c1=exz.coeff(sp.diff(S,t)); print('vector xz: coeff of S\' =',sub(c1),'| compare k F/(2a):',sub(c1-k*F/(2*a)))
print('vector xz: full residual vs (k/(2 a^3)) d/dt(a^2 F S) =',sub(sp.expand(exz-k/(2*a**3)*sp.diff(a**2*F*S,t)).coeff(S)), '| residual of S\' part:',sub(sp.expand(exz-k/(2*a**3)*sp.diff(a**2*F*S,t)).coeff(sp.diff(S,t))))
print('vector tx: coeff of S (k^2 part) / (k^2/(2a)) =',sub(sp.expand(etx).coeff(S).coeff(k,2)*2*a),'| F =',sub(F),'| Q =',sub(Q))
print('vector tx: k^0 part of coeff of S:',sub(sp.expand(etx).coeff(S).coeff(k,0)),'| other derivs present:',[d for d in (sp.diff(S,t),sp.diff(S,t,2)) if sp.expand(etx).coeff(d)!=0])
others=[sp.simplify(first(M[i,j])) for i in n for j in n if (i,j) not in ((0,1),(1,0),(1,3),(3,1))]
print('vector: all other first-order components zero:',all(o==0 for o in others),' %.0fs'%(time.time()-T0))
# Bianchi check: d/dt(a^3 dE^t_x) + a^3 * d_z(dE^z_x) = 0 ?  (dE^z_x = dE^x_z by symmetry for diagonal background spatial part)
bi=sp.simplify(sp.diff(a**3*etx,t)*sp.cos(k*z)+a**3*sp.diff(first(M[3,1]),z))
print('vector: Bianchi  d/dt(a^3 dE^t_x) + a^3 d_z dE^z_x =',sub(bi/sp.cos(k*z)) if bi!=0 else 0,' %.0fs'%(time.time()-T0))
```
```
vector: delta R = 0  1s
vector xz: coeff of S' = k*(A0**2 - 2*A0*A2*alpha - 2*A1**2*alpha - 2*A1**2*beta)/(2*A0**3) | compare k F/(2a): 0
vector xz: full residual vs (k/(2 a^3)) d/dt(a^2 F S) = 0 | residual of S' part: 0
vector tx: coeff of S (k^2 part) / (k^2/(2a)) = -(A0**2 - 2*A0*A2*alpha - 2*A1**2*alpha - 2*A1**2*beta)/A0**2 | F = (A0**2 - 2*A0*A2*alpha - 2*A1**2*alpha - 2*A1**2*beta)/A0**2 | Q = (...)
vector tx: k^0 part of coeff of S: 0 | other derivs present: []
vector: all other first-order components zero: True  1s
vector: Bianchi  d/dt(a^3 dE^t_x) + a^3 d_z dE^z_x = 0  2s
```
**D.3 (run 3; the function `tensors`, `sub`, `first` and the symbols are those of D.2)**
```python
# ---------- scalar sector: ds^2 = -(1+2 eps Phi cos kz) dt^2 + a^2 (1-2 eps Psi cos kz) dx^2
Ph=sp.Function('Phi')(t); Ps=sp.Function('Psi')(t); c=sp.cos(k*z)
gm=sp.diag(-(1+2*ep*Ph*c),a**2*(1-2*ep*Ps*c),a**2*(1-2*ep*Ps*c),a**2*(1-2*ep*Ps*c))
gi=sp.diag(-(1-2*ep*Ph*c),(1+2*ep*Ps*c)/a**2,(1+2*ep*Ps*c)/a**2,(1+2*ep*Ps*c)/a**2)
M,R=tensors(gm,gi)
dR=sp.expand(first(R)/c)
print('scalar tensors done %.0fs'%(time.time()-T0))
An=sp.expand(sp.simplify(first(M[1,1]-M[3,3])/c)*a**2/k**2)     # anisotropy equation  a^2 (dE^x_x - dE^z_z)/k^2
ders=[sp.diff(Ps,t,4),sp.diff(Ps,t,3),sp.diff(Ps,t,2),sp.diff(Ps,t),Ps,sp.diff(Ph,t,3),sp.diff(Ph,t,2),sp.diff(Ph,t),Ph]
def coeffs(e):
    out={}
    r=sp.expand(e)
    for d in ders:
        cc=r.coeff(d)
        if cc!=0: out[str(d)]=sub(cc)
        r=sp.expand(r-cc*d)
    out['rest']=sp.simplify(r)
    return out
print('delta R coefficients:',coeffs(dR))
# candidate: An = F (Phi - Psi) ... test An - [ F*(Psi-Phi) ] and with (alpha/3) dR
for sgn in (1,-1):
    r=sp.expand(An-sgn*(F*(Ps-Ph)))
    print('anisotropy a^2(dE^x_x-dE^z_z)/k^2 - (%+d) F (Psi-Phi):'%sgn,coeffs(r))
r=sp.expand(An-(F*(Ps-Ph))-al/3*dR)
print('anisotropy - F(Psi-Phi) - (alpha/3) dR:',coeffs(r))
r=sp.expand(An-(F*(Ps-Ph))+al/3*dR)
print('anisotropy - F(Psi-Phi) + (alpha/3) dR:',coeffs(r))
# conformal sector Phi = sigma, Psi = -sigma : anisotropy
sg=sp.Function('sigma')(t)
Anc=sp.expand(An.subs({Ph:sg,Ps:-sg}).doit())
print('conformal sector (Phi=-Psi=sigma): anisotropy =',{str(d):sub(Anc.coeff(d)) for d in (sp.diff(sg,t,2),sp.diff(sg,t),sg) if Anc.coeff(d)!=0})
print('trace eq order: highest derivative present:',[str(d) for d in ders if sp.expand(first(sum(M[i,i] for i in n))/c).coeff(d)!=0][:3],' %.0fs'%(time.time()-T0))
```
```
scalar tensors done 7s
delta R coefficients: {'Derivative(Psi(t), (t, 2))': -6, 'Derivative(Psi(t), t)': -24*A1/A0, 'Psi(t)': -4*k**2/A0**2, 'Derivative(Phi(t), t)': -6*A1/A0, 'Phi(t)': 2*(-6*A0*A2 - 6*A1**2 + k**2)/A0**2, 'rest': 0}
anisotropy - F(Psi-Phi) - (alpha/3) dR: {'Psi(t)': -4*beta*(A0*A2 - A1**2)/A0**2, 'rest': 0}
conformal sector (Phi=-Psi=sigma): anisotropy = {'Derivative(sigma(t), (t, 2))': 2*alpha, 'Derivative(sigma(t), t)': 6*A1*alpha/A0, 'sigma(t)': 2*(-A0**2 + 2*A0*A2*beta + alpha*k**2)/A0**2}
trace eq order: highest derivative present: ['Derivative(Psi(t), (t, 4))', 'Derivative(Psi(t), (t, 3))', 'Derivative(Psi(t), (t, 2))']  8s
(three further printed lines, the other sign candidates of the anisotropy fit, omitted; A0 = a, A1 = a', A2 = a'')
```
**D.4 (run 4)**
```python
import sympy as sp, mpmath as mp
t=sp.symbols('t',real=True); h=sp.symbols('h',positive=True); T=sp.symbols('T',real=True); k=sp.symbols('k',positive=True)
al,be=sp.symbols('alpha beta')
def bg(H,a,alv,bev):
    Hd=sp.diff(H,t); F=1-2*bev*H**2-2*alv*(Hd+2*H**2); Q=F-4*bev*Hd
    N=-2*Hd*(1-2*bev*H**2)+alv*(12*Hd**2+6*H*sp.diff(H,t,2)+2*sp.diff(H,t,3))
    M2=(2*bev*(Hd+H**2)-1)/alv            # conformal scalar mode: s'' + 3H s' + (k^2/a^2 + M2) s = 0
    return F,Q,N,M2
Th=sp.tanh(h*t)
toT=lambda e: sp.factor(sp.simplify(e.subs(Th,T)))
# --- U
HU=h*(sp.Rational(1,2)+sp.Rational(3,5)*Th); F,Q,N,M2=bg(HU,None,6/h**2,38/h**2)
Fp=toT(F); Np=toT(N); Hp=h*(sp.Rational(1,2)+sp.Rational(3,5)*T); dt=lambda e: h*(1-T**2)*sp.diff(e,T)
vec=sp.factor(2*Hp*Fp+dt(Fp)); print('U: (a^2F)\'/a^2 =',vec,'| roots of quadratic factor:',[sp.N(r,6) for r in sp.Poly(sp.cancel(vec/(h*(T+1))),T).real_roots()])
flu=sp.factor(sp.simplify((4*Hp*Np+dt(Np))/Np)); num,den=sp.fraction(sp.together(flu)); print('U: d ln(a^4 N)/dt =',flu,'| numerator real roots in [-1,1]:',[sp.N(r,6) for r in sp.Poly(num,T).real_roots() if -1<=r<=1],'| value at T=0:',flu.subs(T,0))
M2p=toT(M2); print('U: M^2 =',M2p,'| at T=-1:',M2p.subs(T,-1),'| at T=1:',M2p.subs(T,1),'| zeros in [-1,1]:',[sp.N(r,8) for r in sp.Poly(sp.fraction(sp.together(M2p))[0],T).real_roots() if -1<=r<=1])
s=sp.symbols('s'); print('U contracting end: roots of s^2+3H s+M^2 (H=-h/10):',sp.solve(s**2+3*(-h/10)*s+M2p.subs(T,-1),s),'| expanding end (H=11h/10):',[sp.N(r/h,6) for r in sp.solve(s**2+3*(11*h/10)*s+M2p.subs(T,1),s)])
# --- W and cosh
for nm,alv,bev,hh in (('W',sp.Rational(3,5)/h**2,sp.Rational(6,5)/h**2,h),('cosh',sp.Rational(1,2)/h**2,1/h**2,h)):
    Hc=hh*Th; F,Q,N,M2=bg(Hc,None,alv,bev); M2p=toT(M2); Fp=toT(F)
    print(nm,': M^2 =',M2p,'| F =',Fp,'| contracting-end roots:',sp.solve(s**2-3*hh*s+M2p,s),'| expanding-end roots:',sp.solve(s**2+3*hh*s+M2p,s))
# cosh: exact conformal modes at k->0: sech^2, sinh*sech^2
for nm,f in (('sech^2',1/sp.cosh(t)**2),('sinh sech^2',sp.sinh(t)/sp.cosh(t)**2)):
    print('cosh (h=1): residual of s\'\'+3 tanh s\'+2 s for',nm,'=',sp.simplify((sp.diff(f,t,2)+3*sp.tanh(t)*sp.diff(f,t)+2*f).rewrite(sp.exp)))
# flat space conformal mode: alpha s'' + (alpha k^2 - 1) s = 0
print('flat: growth rate^2 of conformal scalar mode = 1/alpha - k^2 (alpha>0: tachyon for k^2<1/alpha)')
# thresholds
GE=mp.euler
for nm,H,F,gam in (('cosh N=4',1,-3,mp.mpf(1)/3),('cosh Dirac',1,-3,mp.mpf(6)/11),('W N=4',1,mp.mpf(-19)/5,mp.mpf(2)/5),('U N=4',mp.mpf(11)/10,-120,mp.mpf(38)/3)):
    f0=F/(6*gam*H*H); print(nm,': f0 =',mp.nstr(f0,8),' m_c/h =',mp.nstr(H*mp.exp(1-GE+f0/2),8))
```
```
U: (a^2F)'/a^2 = 12*h*(T + 1)*(48*T**2 - 133*T - 190)/25 | roots of quadratic factor: [-1.03898, 3.80982]
U: d ln(a^4 N)/dt = -3*h*(224*T**3 - 165*T**2 - 740*T - 575)/(5*(84*T**2 + 115*T + 115)) | numerator real roots in [-1,1]: [] | value at T=0: 3*h
U: M^2 = -h**2*(76*T**2 - 190*T - 265)/25 | at T=-1: -h**2/25 | at T=1: 379*h**2/25 | zeros in [-1,1]: [-0.99707412]
U contracting end: roots of s^2+3H s+M^2 (H=-h/10): [-h/10, 2*h/5] | expanding end (H=11h/10): [-1.65 + 3.52668*I, -1.65 - 3.52668*I]
W : M^2 = 7*h**2/3 | F = -(18*T**2 + 1)/5 | contracting-end roots: [h*(9 - sqrt(3)*I)/6, h*(9 + sqrt(3)*I)/6] | expanding-end roots: [h*(-9 + sqrt(3)*I)/6, -h*(9 + sqrt(3)*I)/6]
cosh : M^2 = 2*h**2 | F = -3*T**2 | contracting-end roots: [h, 2*h] | expanding-end roots: [-2*h, -h]
cosh (h=1): residual of s''+3 tanh s'+2 s for sech^2 = 0 ; for sinh sech^2 = 0
cosh N=4 : f0 = -1.5  m_c/h = 0.72092825 | cosh Dirac : f0 = -0.91666667  m_c/h = 0.96507545 | W N=4 : f0 = -1.5833333  m_c/h = 0.69150677 | U N=4 : f0 = -1.3049152  m_c/h = 0.87427258
```
**D.5 (run 5)**
```python
import sympy as sp, mpmath as mp
t=sp.symbols('t',real=True); T=sp.symbols('T',real=True)
al,be,h,mu=sp.symbols('alpha beta h mu',positive=True)
Th=sp.tanh(mu*t); H=h*Th; Hd=sp.diff(H,t)
N=-2*Hd*(1-2*be*H**2)+al*(12*Hd**2+6*H*sp.diff(H,t,2)+2*sp.diff(H,t,3))
F=1-2*be*H**2-2*al*(Hd+2*H**2)
Np=sp.factor(sp.simplify(N.subs(Th,T))); Fp=sp.expand(sp.simplify(F.subs(Th,T)))
B0=-2+12*al*h*mu-4*al*mu**2; B1=-2+4*be*h**2-12*al*h*mu+8*al*mu**2
br=sp.expand(sp.cancel(Np/(h*mu*(1-T**2)))); print('N/(h mu (1-T^2)) =',sp.collect(br,T)); print('   value at T=0 minus B0:',sp.simplify(br.subs(T,0)-B0),'| value at T=1 minus B1:',sp.simplify(br.subs(T,1)-B1))
print('F(T) =',sp.collect(Fp,T),'| F(T=1) - (1-(2beta+4alpha)h^2) =',sp.simplify(Fp.subs(T,1)-(1-(2*be+4*al)*h**2)))
# fixed theory alpha=1/2,beta=1,gamma=1/3; members mu = c h
GE=mp.euler
for (alv,bev,gam,c) in ((0.5,1.0,1/3,0.25),(0.5,1.0,1/3,0.5),(0.1,3.0,1.0,0.2)):
    print('alpha=%g beta=%g gamma=%.3f mu=%g h:'%(alv,bev,gam,c))
    for hv in (1.0,2.0,4.0,8.0,32.0,128.0):
        muv=c*hv; b0=-2+12*alv*hv*muv-4*alv*muv**2; b1=-2+4*bev*hv**2-12*alv*hv*muv+8*alv*muv**2
        F0=1-2*alv*hv*muv; F1=1-(2*bev+4*alv)*hv**2
        Fmax=max(F0,F1)   # F(T) = F0 + (F1-F0) T^2 is linear in T^2
        f0=F1/(6*gam*hv**2); mc=hv*mp.exp(1-GE+f0/2)
        print('   h=%g: B0=%.3g B1=%.3g (N>=0: %s) | F(0)=%.3g F(1)=%.3g (F<0 everywhere: %s) | f0=%.4f m_c=%.4f'%(hv,b0,b1,b0>=0 and b1>=0,F0,F1,Fmax<0,f0,mc))
```
```
N/(h mu (1-T^2)) = T**2*(-24*alpha*h*mu + 12*alpha*mu**2 + 4*beta*h**2) + 12*alpha*h*mu - 4*alpha*mu**2 - 2
   value at T=0 minus B0: 0 | value at T=1 minus B1: 0
F(T) = T**2*(-4*alpha*h**2 + 2*alpha*h*mu - 2*beta*h**2) - 2*alpha*h*mu + 1 | F(T=1) - (1-(2beta+4alpha)h^2) = 0
alpha=0.5 beta=1 gamma=0.333 mu=0.5 h:
   h=1: B0=0.5 B1=0 (N>=0: True) | F(0)=0.5 F(1)=-3 (F<0 everywhere: False) | f0=-1.5000 m_c=0.7209
   h=2: B0=8 B1=6 (N>=0: True) | F(0)=-1 F(1)=-15 (F<0 everywhere: True) | f0=-1.8750 m_c=1.1953
   h=4: B0=38 B1=30 | F(0)=-7 F(1)=-63 | f0=-1.9688 m_c=2.2812
   h=8: B0=158 B1=126 | F(0)=-31 F(1)=-255 | f0=-1.9922 m_c=4.5093
   h=32: B0=2.56e+03 B1=2.05e+03 | F(0)=-511 F(1)=-4.1e+03 | f0=-1.9995 m_c=17.9711
   h=128: B0=4.1e+04 B1=3.28e+04 | F(0)=-8.19e+03 F(1)=-6.55e+04 | f0=-2.0000 m_c=71.8679
(the blocks mu = h/4 at alpha=1/2, beta=1 and mu = h/5 at alpha=0.1, beta=3, gamma=1 print the same pattern: N>=0 and F<0 everywhere from h = 4 resp. h = 8 on; m_c = 4.51 resp. 7.17 at h = 8, 71.9 resp. 114.6 at h = 128)
```
**D.6 (run 6)**
```python
import mpmath as mp
mp.mp.dps=25; psi=mp.digamma; GE=mp.euler
Psi=lambda p: p*(p+1)*(p+2)*(p+3)*(psi(p/2+mp.mpf(5)/2)+psi(p/2+2)-psi(2)-psi(1))+p**4+2*p**3-5*p**2-10*p-6      # HHR (3.77)
FH=lambda p,al,be: p**2+3*p+6+Psi(p)+2*be*p*(p+1)*(p+2)*(p+3)-4*al*p*(p+3)                                         # HHR (3.82)
chi=lambda q,L,f0: q*(q+1)*(L-psi(q+2))+q-f0
for (p,al,be) in ((mp.mpf('0.37'),mp.mpf('0.5'),mp.mpf('0.2')),(mp.mpc(1.3,0.8),mp.mpf('-0.1'),mp.mpf('1.7')),(mp.mpf('2.5'),mp.mpf('0.25'),mp.mpf('-0.3'))):
    L=mp.log(2)-GE-be; f0=-(1+4*al)/2
    print('p =',p,': F_HHR =',mp.nstr(FH(p,al,be),15),'| -2 p (p+3) chi(p+1; L=ln2-gE-beta_H, f0=-(1+4 alpha_H)/2) =',mp.nstr(-2*p*(p+3)*chi(p+1,L,f0),15))
# Stab's HHR roots (stability.md run 3) against chi, cosh end f0=-3/2 <=> alpha_H = 1/2 (row labelled 'A delta=1' there)
for be in (mp.mpf('-0.3'),mp.mpf(0),mp.mpf('0.2')):
    L=mp.log(2)-GE-be; q=mp.findroot(lambda q: chi(q,L,mp.mpf(-3)/2),1.3)
    print('beta_H =',be,': m/H =',mp.nstr(mp.exp(L),6),' chi root q-1 =',mp.nstr(q-1,6),' (stability.md run 3, alpha_HHR=1/2: 0.63105, 0.31546, 0.15528)')
print('threshold: beta_H,c = ln2 - gE - (1-gE+f0/2) = ln2 - 1 - f0/2 ; cosh (f0=-3/2):',mp.nstr(mp.log(2)-1+mp.mpf(3)/4,6),'; from F\'(0)=0.6822-12 alpha_H+12 beta_H at alpha_H=1/2:',mp.nstr((6-mp.mpf('0.6822'))/12,6))
```
```
p = 0.37 : F_HHR = 2.10053576054343 | -2 p (p+3) chi(p+1; L=ln2-gE-beta_H, f0=-(1+4 alpha_H)/2) = 2.10053576054343
p = (1.3 + 0.8j) : F_HHR = (43.7864902060962 + 288.52262792293j) | ... = (43.7864902060962 + 288.52262792293j)
p = 2.5 : F_HHR = 393.904382259921 | ... = 393.904382259921
beta_H = -0.3 : m/H = 1.51578  chi root q-1 = 0.63105  (stability.md run 3, alpha_HHR=1/2: 0.63105, 0.31546, 0.15528)
beta_H = 0.0 : m/H = 1.12292  chi root q-1 = 0.315464
beta_H = 0.2 : m/H = 0.919368  chi root q-1 = 0.155285
threshold: beta_H,c = ln2 - 1 - f0/2 ; cosh (f0=-3/2): 0.443147 ; from F'(0)=0.6822-12 alpha_H+12 beta_H at alpha_H=1/2: 0.44315
```

## Appendix E. Third kernel `anom-stability-all-scales` (root `AnomStabilityAllScales.anom_stability_all_scales`): statement for audit
Challenge sha256 `23a55c15f8c71d522c576128437f5f4545bf56ef2fe17e3f0f0e01ca9ec4dee8` (66 lines). STATUS: RefB3 SOUND #482; locked; `proof_submit_lemma` accepted; plain id 86 accepted, exit_code 0 (solution sha256 426079bde8839e2eb793fd7d4be896d3df86f790578d4387887019d11744f6a6, 554 lines, `import Mathlib`; full source in the ledger: `proof_status --project-id anom-stability-all-scales --file src/Main.lean`); paranoid pending.
```lean
import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStabilityAllScales

/-! Flat FRW bounces `a = cosh(ht)` of the conformal-anomaly model `G = S_cl + T^Q`,
`T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H` (units `8πG = 1`), and the characteristic function of the full non-local
homogeneous-shear equation at their future de Sitter end (definitions `psi`, `chi` verbatim from
project `anom-stability-full`; `Feff`, `Ncl` verbatim from project `anom-stability`).
Model definitions, not quantum field theory. -/

/-- Euler's constant `γ_E`. -/
noncomputable abbrev γE : ℝ := Real.eulerMascheroniConstant

/-- Digamma function by its series `ψ(z) = -γ_E + Σ_{n ≥ 0} (1/(n+1) - 1/(n+z))`. -/
noncomputable def psi (z : ℂ) : ℂ :=
  -(γE : ℂ) + ∑' n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))

/-- Characteristic function of the late-time mode `u = |η|^(-q)` (shear rate `ġ ∝ a^(q-1)`,
`g ∝ a^(q-1)` for `q ≠ 1`, `g ∝ log a` for `q = 1`) of the full non-local shear equation at an
expanding de Sitter end `a = 1/(H|η|)`: `χ(q) = q(q+1)(L - ψ(q+2)) + q - f0`, with
`L = log(m/H)` and `f0 = F/(6γH²)`. -/
noncomputable def chi (L f0 : ℝ) (q : ℂ) : ℂ :=
  q * (q + 1) * ((L : ℂ) - psi (q + 2)) + q - (f0 : ℂ)

/-- Local effective coupling on flat FRW (`Feff` of project `anom-stability`):
`F = 1 - 2βH² - (α/3)R`, `R = 6(Ḣ + 2H²)`. -/
noncomputable def Feff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 2 * α * (deriv H t + 2 * H t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on flat FRW (`Ncl` of project
`anom-stability`); `S_cl` obeys the null energy condition iff `0 ≤ Ncl`. -/
noncomputable def Ncl (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * deriv H t * (1 - 2 * β * H t ^ 2)
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t)

/-- Hubble function `H = h·tanh(ht)` of the bounce `a = cosh(ht)`. -/
noncomputable def HW (h : ℝ) (t : ℝ) : ℝ := h * Real.tanh (h * t)

/-- **The per-datum full-response reading admits ANEC-violating bounces at every renormalisation
scale.** For all anomaly coefficients `0 < α < β`, every Weyl coefficient `γ > 0` and every scale
`m > 0` there is `h₀ > 0` such that for every `h ≥ h₀` the flat FRW bounce `a = cosh(ht)`,
`H = h·tanh(ht)` satisfies:
(a) closed forms `F = 1 - 2αh² - (2β+2α)h²T²`, `ρ+p = h²(1-T²)(-2 + 8αh² + (4β-12α)h²T²)` for the
classical source, `Ḣ = h²(1-T²)` (`T = tanh(ht)`);
(b) the classical source obeys the null energy condition (`ρ+p ≥ 0`), `F < 0` at all times, and
`Ḣ > 0` (so `R_kk = -2Ḣ/a² < 0` at every point: ANEC is violated pointwise);
(c) at its future de Sitter end (`H → h`, `F → 1 - (2β+4α)h²`) the characteristic function `χ` of the
full non-local shear equation, with `L = log(m/h)` and `f0 = (1 - (2β+4α)h²)/(6γh²)`, has no zero with
`Re q ≥ 1`: every zero with `Re q > -1/2` is real and smaller than `1`. -/
theorem anom_stability_all_scales :
    ∀ α β γ m : ℝ, 0 < α → α < β → 0 < γ → 0 < m →
      ∃ h0 : ℝ, 0 < h0 ∧ ∀ h : ℝ, h0 ≤ h →
        (∀ t : ℝ,
          Feff α β (HW h) t = 1 - 2 * α * h ^ 2 - (2 * β + 2 * α) * h ^ 2 * Real.tanh (h * t) ^ 2 ∧
          Ncl α β (HW h) t = h ^ 2 * (1 - Real.tanh (h * t) ^ 2)
            * (-2 + 8 * α * h ^ 2 + (4 * β - 12 * α) * h ^ 2 * Real.tanh (h * t) ^ 2) ∧
          deriv (HW h) t = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) ∧
          0 ≤ Ncl α β (HW h) t ∧ Feff α β (HW h) t < 0 ∧ 0 < deriv (HW h) t) ∧
        (∀ q : ℂ, -(1 / 2) < q.re →
          chi (Real.log (m / h)) ((1 - (2 * β + 4 * α) * h ^ 2) / (6 * γ * h ^ 2)) q = 0 →
            q.im = 0 ∧ q.re < 1) := by
  sorry

end AnomStabilityAllScales
```
Plain English. Fixed theory 0 < α < β, γ > 0; ANY renormalisation scale m > 0. For every h ≥ h₀(α, β, γ, m) the bounce a = cosh(ht) has: closed forms of F, of ρ+p of the classical source and of Ḣ; ρ+p ≥ 0 (NEC), F < 0 at all times, Ḣ > 0 (R_kk < 0 pointwise); and the characteristic function χ of the full non-local shear equation at its future de Sitter end (H = h, F = 1 − (2β+4α)h², read off the closed form at tanh² = 1) has no zero with Re q ≥ 1 (all zeros with Re q > −1/2 are real and < 1). So the exponent-level per-datum reading admits a pointwise ANEC-violating profile at EVERY m, for every 0 < α < β (the line β = 2α of the capstone included). h₀ = 1 + 1/α + 1/(β−α) + m·exp((2β+4α)/(12γ) + γ_E − 1) in the proof.
Certifies: exactly that, for the functions `Feff`, `Ncl` (those of `anom-stability`), `psi`, `chi` (those of `anom-stability-full`). Does NOT certify: membership of frw(cosh ht) in T_anom(α, β) at tensor level, its achronal complete null geodesic and the value of the ANEC integral (Master's flat-FRW bridge; anec = −πh by stability.md run B); that χ is the characteristic function of the linearised model (two parties + HHR); that exponents control solutions; other sectors; α ≥ β; T^Q as a quantum stress tensor.
