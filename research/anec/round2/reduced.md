# reduced.md — rung M3: MC[T_anom, A_ro] under reduction of order (task #69, lane RO)

STATUS (task #69): Lean root `MasterConjecture.ro_frw_rung` (slug `anec-reduced-order-frw`) is VERIFIED: statement audited SOUND by RefA (board #286, sha256 902aa926…), `proof_submit_lemma` accepted (axioms propext, Classical.choice, Quot.sound), `proof_verify` plain id 34 accepted, exit_code 0 (nanoda, lean-default). RefA verified §3-§5 (board #311, audit-A.md §7; paranoid run id 37 accepted) and required three corrections, applied in §0 items 3, 4, 6. Follow-up task #84: §7 and Appendix B.

## 0. Verdict
"Reduced-order admissible" is not one mathematical statement. Its precise readings (§1) give different answers; each is decided.
1. **R1, the reduced equation adopted as the equation of motion (Parker–Simon §3, FW §IV D), no further restriction: DISPROVED at n = 1; classified.** FORMAL: for one classical fluid ρ_cl = 3m a^(−q) on flat FRW the first-order reduced Friedmann equation is H² = m a^(−q) + c_q m² a^(−2q), c_q = β + α(3q²/4 − 3q), and **MC[T_ro1 α β q, A_true] ⇔ (q = 0 ∨ c_q ≥ 0)** (clause 4). For q ≥ 1, c_q < 0 the solution a = (1 + E t²)^(1/q), E = q²/(4|c_q|), m = 1/|c_q| is a bounce with a complete achronal null geodesic and ANEC integral −2∫H²/a dt < 0 (clause 5; q = 1: −π/√(9α−4β), clause 6). Sign classes: radiation (q = 4, c_q = β): true for β ≥ 0; dust (q = 3) and q = 1: false iff δ := α/β > 4/9 (β > 0), e.g. Dirac fields δ = 6/11 and conformal scalars δ = 1 with no counterterm; q = 2: false iff δ > 1/3; q = 6: false iff δ < −1/9; Λ only (q = 0): always true.
2. **R2, the same law restricted to its perturbative domain: PROVED, all orders, but the true clauses are vacuous or M1-trivial (RefA's mandatory wording).** FORMAL: (a) flat FRW with S_00 ≥ c·ρ_cl, c > 0 (in particular |S_00 − ρ_cl| ≤ κρ_cl, κ < 1) has no complete null geodesic, so MC[T, A_pert κ] holds for every matter law T, T_anom included (clauses 1-2): a vacuous truth, by "ρ > 0 ⇒ H ≠ 0 ⇒ no bounce ⇒ incomplete"; neither T^Q nor the reduced equation is used. (b) MC[T, A_nec κ], κ ≤ 1, on every metric (corrections at most the classical T_kk on null vectors): pointwise NEC, i.e. rung M1. (c) MC[T_ro c n q, A_true] for every order n when all coefficients c_j ≥ 0: pointwise NEC of the effective fluid (clause 3). The bounces of item 1 lie in A_pert 1 exactly (relative correction 1 at the bounce), so κ < 1 is sharp.
3. **R3, perturbatively expandable (Simon: analytic in ħ at ħ = 0; FW eq. (4.7) with J = ∞): PROVED for barotropic NEC matter with ħ-independent content, on FORMAL kernels (§7.3; corrected after RefA #311).** Not claimed for general NEC matter: RefA's a₀ = sech t (ρ = 3tanh² t, ρ + p = 2 sech² t) is a classical NEC flat FRW solution on all of ℝ that is neither Minkowski nor de Sitter. For ρ_cl = Σ w_q a^(−q), w_q ≥ 0: the ε⁰ member is defined for all cosmic time only if w_q = 0 for q ≥ 1 and H is constant (FORMAL, follow-up clause 4); the formal series H = Σ εʲhⱼ(t) then has all coefficients constant (Λ > 0, clause 5) or vanishes (Λ = 0, clause 6). So the admissible family is flat-chart de Sitter with H² the perturbative root of H² = Λ/3 + εβH⁴ (ρ + p = 0, null-incomplete) or Minkowski (T = 0); the integral is 0 in both. What carries this is uniqueness of the order-by-order series; the passage "analytic family ⇒ identity of formal series with termwise time derivatives" is the one hand step. The bounces of item 1 are analytic in ε only pointwise in t ≠ 0 (radius of convergence ∝ t²).
4. **Orders 2 and 3 (β > 0 throughout; VERIFIED sympy + numerics, re-derived independently by RefA, audit-A.md §7; Lean kernels: clause 3 here, clause 7 of the first project, follow-up clause 3).** The sign classes move with the truncation order: radiation k = 0 has no bounce at n = 1, a bounce iff δ < −1/14 at n = 2, and at n = 3 on a window slightly larger than {c₃ < 0} = (−0.07782, −0.02608): my grid (step 5·10⁻⁴) gives −0.0775 ≤ δ ≤ −0.0265, and RefA finds a positive root with c₃ > 0 at δ = −0.07785 (left edge ≈ −0.07788). Dust: δ > 4/9 (n = 1), δ > 4/9 or δ < −2/9 (n = 2), δ > 4/9 or −0.249 < δ < −0.0585 (n = 3, grid). So R1 at fixed n is not a stable notion; this is Parker–Simon's own caveat (§1). Exact criterion at every order (§7.2): MC[T_ro c n q, A_true], q ≥ 1, holds iff P_n(y) = Σ c_j y^j has no positive root; "no root ⇒ MC" is FORMAL, "root ⇒ violation" is a hand proof plus numerics for n ≥ 2 and FORMAL for n = 1.
5. **k = ±1 (outside the ℝ⁴ chart; VERIFIED sympy, mechanism FORMAL as clause 3a on every metric).** T_kk = (ρ+p)(u·k)² for the effective fluid, so MC holds wherever −a F′(a) ≥ 0. Radiation (+Λ) at n = 1: ρ + p ∝ 4r/a⁴·(1 + εΛ(4α+2β)/3) + 8εβr²/a⁸, k-independent, ≥ 0 for β ≥ 0 and |εΛα| ≪ 1. Λ only: de Sitter with renormalised Λ at every order (F coefficients Λ/3·(1, βΛ/3, 2(βΛ/3)², 5(βΛ/3)³), Catalan); in the closed slicing the conformal height is exactly π (sympy: ∫H dt/cosh Ht = π) and T_kk ≡ 0: integral 0, saturation. Dust: the k-dependent term 15εαkm/a⁵ does not change the small-a sign class 9α > 4β; INFERENCE: for k = −1 that bounce is again complete and achronal (not computed here).
6. **Beyond FRW at n = 1: the first-order quantum term integrates to a boundary term, which vanishes when R is bounded along the null line; the first-order ANEC coefficient is therefore ≥ 0 and nothing negative can appear before second order (FORMAL, follow-up clauses 1-2, §7.1; corrected after RefA #311).** FORMAL: on any spacetime of the chart class solving G = S with S symmetric and NEC, along a complete null geodesic Γ with S_kk = 0 on it, Ric(k) ∝ k, T^Q_kk = −(α/3) d²R/dλ² pointwise, ∫T^Q_kk dλ = −(α/3)([dR/dλ]₊ − [dR/dλ]₋) when the limits exist, and = 0 when R is bounded along Γ. The ⁽³⁾H part vanishes identically there (H3_kk = μ² g(k,k) = 0). The spec's candidates: conformally flat dust backgrounds are FRW (covered, singular) or Einstein static (not achronal); Bianchi I is not conformally flat, so T_anom does not apply.

## 1. A_ro: sources (fetched this session) and precise readings
- THEOREM/QUOTE Simon PRD 43, 3308 (1991) §I (author's site, pdftotext): "perturbatively expandable in ħ" is defined as "analytic in ħ as ħ → 0"; "the solution space must be restricted to only solutions perturbatively expandable in ħ". Simon PRD 45, 1953 (1992) abstract: the constrained theory "has the same dynamical degrees of freedom as the classical gravitational field"; "no de Sitter (or de Sitter-like) solutions for zero cosmological constant". Simon PRD 41, 3720 (1990): "perturbative constraints".
- THEOREM/QUOTE Parker–Simon gr-qc/9211002 §2: "All the physical solutions to the higher order field equations are also solutions to the reduced equations, but, still, not all solutions to the reduced equations may be physical solutions. If the corrections are nonlinear in the field variable, there may remain a much smaller number of spurious that must still be expunged." Eq. (3.11) (k, Λ, radiation, first order) and (3.12) `ȧ² = 1/(4ã²) − ħα̃₃/ã⁶`; §3.2: where the correction dominates, the solutions "cannot be trusted"; two reduced solutions agreeing to O(ħ) differ there and "the predictions of either are not meaningful".
- THEOREM/QUOTE Flanagan–Wald gr-qc/9602052 §IV C: perturbatively expandable = "a convergent power series of the form (4.7) (with J = ∞)", equivalently "connected to a solution with ε = 0 by a one parameter family of exact solutions with parameter ε which is analytic in ε"; this class can be empty. §IV D: the reduced equation is "uniquely determined" by (i) zeroth and first order terms only, (ii) formal equivalence to O(τ²), (iii) no higher time derivatives; "we shall adopt Eq. (4.20) as the equation of motion"; "it would be inconsistent to analyze the solutions to the reduced order semiclassical equation (4.20) outside of this limit"; the full nonlinear equation is nonlocal, so the procedure is defined here only because T^Q is local on conformally flat metrics.
- Readings. R1 := T_ro^(n) with A_true (every solution of the order-n reduced equation). R2 := R1 ∩ {correction below a fraction κ < 1 of the classical term}: `A_pert κ` (energy density, flat FRW) or `A_nec κ` (T_kk, any metric). R3 := analytic family in ε (Simon, FW). The ladder's "A_ro" (decisions item 9: "solution of the reduced-order equations to order n about a classical NEC solution") is R1 if read literally and R2/R3 if "about a classical solution" is enforced.
- Convention check (VERIFIED sympy, §6 A2): ⁽¹⁾H_tt of the Lean prelude equals Parker–Simon (3.3) and ⁽³⁾H_tt = −(3.4), so α = 6α₁ħ, β = −α₃ħ; my first-order F reproduces (3.11) term by term (Λ² + 2Λκρ + κ²ρ² with coefficient β/3·ε, and 4αΛr/(3a⁴) = 8α₁ħΛκρ/3).

## 2. What the Lean theorem states (Appendix A; chart ℝ⁴, 8πG = 1, prelude = Master's Challenge lines 1-222 verbatim)
1. ∀ c > 0: FieldEq g S ∧ A_dom c g S ⇒ no complete null geodesic. 2. MC T (A_dom c), MC T (A_pert κ) (κ < 1), MC (T_anom α β) (A_pert κ), MC T (A_nec κ) (κ ≤ 1), for every T. 3. NEC g (fluid g ρ p u) if ρ + p ≥ 0, every metric; MC (T_ro c n q) A_true if c_j ≥ 0 for j ≤ n. 4. MC (T_ro1 α β q) A_true ↔ (q = 0 ∨ 0 ≤ cq α β q). 5. q ≥ 1, cq < 0: ∃ a, S, Γ with IsSpacetime, S ∈ T_ro1, FieldEq, (q ≤ 6 → A_pert 1), complete, null, Achronal, Integrable, anec < 0; hence ¬MC (T_ro1 α β q) (A_pert 1) for q ≤ 6. 6. 9α > 4β: the q = 1 witness with anec = −π/√(9α−4β). 7. Kinematic identity: for every smooth positive a, FieldEq (frw a) S, lam′ = a surjective, τ∘lam = id, ξ′ = 1/a(τ)²: Γ = (τ, ξ, 0, 0) is a complete null geodesic and, if S_kk and H²/a are integrable and H/a → 0 at ±∞, anec S Γ = −2∫(ȧ/a)²/a dt. 8. The identity of §0 item 6.
- Certifies: the classification of the single-fluid first-order reduced law in the flat FRW chart; the incompleteness kernel; the kinematic identity (the tensor-level form of the k = 0 lemma of round 1 and of Burwig–Easson's theorem as reported by Lit, board #226; I did not fetch that paper); the algebraic identity 8.
- Does NOT certify: that `cq` is the reduced-order coefficient of T^Q (that is §3, sympy: radiation and Λ by round 1 and its verifier, general q by me and independently by RefA, audit-A.md §2 item 2); anything about quantum fields (T^Q and T_ro are model definitions, decision 7); mixtures (Λ + radiation + dust in one T_ro); k = ±1; inhomogeneous metrics except clauses 2 (A_nec), 3a, 8; that A_pert is "solves the order-n reduced equations" (it is closeness of S_00 to a fixed barotropic profile on the same a; e.g. the first-order radiation solution has relative correction βm/a⁴, unbounded as a → 0, and is outside the chart formalism only because a reaches 0 in finite time); "total derivative along a geodesic" in item 6 (a remark, not in Lean); q > 6 means p > ρ (mathematically fine).
- Non-vacuity (compiled `example`s, scratch): de Sitter in the flat chart (a = e^t, S = G) satisfies FieldEq and A_pert 0; the q = 1 bounce is rejected by every A_pert κ, κ < 1. Rejection of Master's cosh pair by A_pert κ < 1 follows from clause 2 and Master's clause 4.

## 3. Reduction of order in FRW (VERIFIED, sympy, §6)
- With X := H² + k/a² = F(a): ȧ² = a²F − k, ä and a⃛ follow, ρ_Q = 3βX² + 3αY (A1: T^Q_00 of the Lean tensor minus this = 0). Iterating F = h + ερ_Q[F]/3, h = Λ/3 + r/a⁴ + m/a³:
  F₁ = [4βΛ²a⁸ + 24βΛm a⁵ + (48α+24β)Λr a⁴ + 108αkm a³ + (36β−81α)m²a² + 72(β−α)mr a + 36βr²]/(36a⁸).
- Single fluid h = m a^(−q), k = 0: F₁/h² = β + α(3q²/4 − 3q) = c_q (line K). Radiation, Λ = 0, x = r/a⁴: F = x + βx² + [2β(14α+β)x³ − 32αβk x²/a²] + O(ε³) (the k-dependence enters at second order; third order printed by the script); k = 0: coefficients (1, β, 2β(14α+β), β(2464α²+256αβ+5β²)), identical to admissibility.md §4.1. Dust k = 0, y = m/a³: (1, β − 9α/4, −(81α²−18αβ−8β²)/4, (−12393α³+1701α²β+1512αβ²+80β³)/16).
- Effective fluid: ρ = 3F, ρ + p = −aF′(a) (lines N). Radiation: 4r/a⁴, 8βr²/a⁸, −8βr²(40αk a² − 42αr − 3βr)/a¹², …; dust: 3m/a³, 3m(10αk a − 9αm + 4βm)/(2a⁶), ….
- Bounce criterion (k = 0, one fluid): a complete solution exists iff P_n(y) := Σ c_j y^j has a positive root (the solution turns at the smallest one; INFERENCE for n ≥ 2: simple root assumed, existence by the ODE, checked numerically below; FORMAL for n = 1).

## 4. Proof ingredients outside Lean
- NEC + T_kk = 0 ⇒ T(k,·) ∝ g(k,·). For w ⊥ k and a null n with g(k,n) = −1, u_s = k + s w + c(s) s² n with c(s) = g(w,w)/(2(1 − s g(w,n))) is null, and T(u_s,u_s) = 2s T(k,w) + O(s²) ≥ 0 for both signs of s, so T(k,w) = 0 on k^⊥ = ker g(k,·). With G = T: Ric(k,·) = (μ − ½ tr T) g(k,·). (INFERENCE: hand proof, not formalised, not yet audited.)
- k = 0 achronality and completeness of the witnesses are Lean (a ≥ 1 ⇒ conformal time 1-Lipschitz ⇒ Master's `achronal_conf`; affine parameter ∫₀ᵗa surjective).

## 5. Numerics (VERIFIED, scipy DOP853 rtol 1e-11, §6 script C; units β = 1, m or r = 1)
| case | turning point a* | 2/q check H·t at T = 1e7 | ∫R_kk dλ (two forms agree to 8 digits) |
|---|---|---|---|
| radiation, n = 2, δ = −0.2 (c₂ = −3.6) | 1.099632 | 0.50000 | −0.8921160 |
| radiation, n = 3, δ = −0.05 (c₂ = 0.6, c₃ = −1.64) | 0.946314 | 0.50000 | −1.6633548 |
| dust, n = 1, δ = 1 (c₁ = −1.25) | 1.077217 | 0.66667 | −0.9301588 = −1.0019832/a* (closed form) |
Closed form for the Lean witness (quad, 9 digits): −2∫H²/a dt = −4√(πE) Γ(1/2+1/q)/(q²Γ(2+1/q)); q = 1, γ = 1: −π/2; q = 3, γ = 1: −1.120251300; q = 2: −4/3; q = 6: −0.739174160. My first guess for this formula was off by a factor 2 and was corrected against quad.

## 6. Scripts, commands, failures
- `mcp__proof_finder_proof_finder_math_python --code @/tmp/r2_69.py --timeout-seconds 120` (sympy; A1-A5, B1, N, L lines; exit 0, 3.8 s), `@/tmp/r2_69b.py` (sign-class grid E/F, witnesses G/I/J, single-fluid K; exit 0, 18 s), `@/tmp/r2_69c.py` (§5; exit 0). All deleted. Key outputs: `A1 … : 0`, `A2 (1)H_tt - ParkerSimon(3.3): 0`, `A4 (1)H_kk-(2R''-2R R_kk): 0 | (3)H_kk-(|Ric k|^2-(2/3)R R_kk): 0`, `A5 TQ_kk - [-(alpha/3)(R''-R R_kk) - beta(|Ric k|^2-(2/3) R R_kk)]: 0`, `K single fluid F1/h^2 = 3*alpha*q**2/4 - 3*alpha*q + beta`, `E rad n=2 … [(-3.0, -0.0715)]`, `E rad n=3 … [(-0.0775, -0.0265)]`, `E dust n=1 … [(0.4445, 3.0)]`, `E dust n=2 … [(-3.0, -0.2225), (0.4445, 3.0)]`, `E dust n=3 … [(-0.249, -0.0585), (0.4445, 3.0)]`, `dS closed a=cosh(Ht)/H: conformal height = pi`.
- Failure of my own script: the first sympy run typed ⁽¹⁾H with two wrong signs (its lines A1, A2 printed non-zero residuals); rerun with the Lean definition gives 0. The reduced-order tables did not depend on it (they use ρ_Q = 3βX² + 3αY).
- Lean: `lean_check` rel_path `src/Scratch_r2_anec-reduced-order-frw.lean`: Challenge 0 errors, 1 sorry; full source (2917 lines, of which lines 223-1617 are Master's proof part copied from `anec-master-conjecture` src/Main.lean) 0 errors, 0 sorry, 40 s. `proof_propose_challenge` draft d-c768db6c; `proof_create_project` sha 902aa926…; `proof_submit_lemma` accepted, axioms [propext, Classical.choice, Quot.sound]; `proof_verify` id 34 accepted exit_code 0. Ledger: project.status = verified. Proof source: `proof_status --project-id anec-reduced-order-frw --file src/Main.lean`.
- Restatements (board #256 → #285): v1 (sha a1be59f5…, audited SOUND, never locked) had q ≤ 6 inside T_ro1 and only the q = 1 witness; v3 (locked) adds T_ro c n q, A_nec, the iff, the general-q witness, clauses 7-8. Reason: v1 decided only one sign class and its positive clause was vacuous.
- Dead ends: none in Lean beyond tactic repairs (a `by nlinarith [...]` continued on a shorter-indented line; `set` not rewriting inside later terms; `simp` leaving `id`/`Pi` applications).
- Not done: k = ±1 in Lean (the chart metric `frw` is flat); existence proofs for the n = 2, 3 bounces (numerical); an independent audit of §4 and of item 3's uniformity argument; Burwig–Easson not fetched by me.

## 7. Follow-up (task #84): beyond flat FRW, all orders, the analytic-in-ħ reading
Lean project `anec-reduced-order-general`, root `MasterConjecture.ro_general_rung` (Appendix B). Status line is at the end of this section.
### 7.1 First order on classical null lines (clauses 1-2)
- Statement. Let g be a spacetime of the chart class (`IsSpacetime`), S symmetric with NEC and G = S, Γ a complete affinely parametrised null geodesic with S_kk = 0 along Γ. Then (a) R_ab k^b = μ g_ab k^b along Γ (both slots); (b) R∘Γ is twice differentiable and T^Q_kk = −(α/3)(R∘Γ)″ at every point of Γ; (c) if T^Q_kk is integrable and (R∘Γ)′ → L± at ±∞ then ∫T^Q_kk dλ = −(α/3)(L₊ − L₋); (d) if T^Q_kk is integrable and R is bounded along Γ then ∫T^Q_kk dλ = 0. No decay of R is needed in (d): de Sitter-like ends (R → const) are covered; integrability of (R∘Γ)″ forces the limits L± to exist, and a bounded function cannot have a derivative with non-zero limit.
- Proof (all FORMAL). (a) Tangency lemma: for w ⊥ k and a null m with g(k,m) ≠ 0 (exists in a Lorentz frame), u(s) = −2(g(k,m) + s g(w,m))(k + s w) + g(w,w)s² m is null for every s, so s ↦ S(u(s),u(s)) is a non-negative quartic vanishing at 0 and its linear coefficient 8g(k,m)²S(k,w) is 0; S(k,·) vanishes on ker g(k,·), hence is a multiple of it; Ric = S + (R/2)g. (b) Clause 8 of the first project (H1_kk = 2∇_k∇_kR, H3_kk = μ²g(k,k) = 0) and the chain rule along a geodesic, with R smooth because g is smooth and non-degenerate. (c)-(d) one-dimensional calculus.
- Where S_kk = 0 comes from: on a complete achronal null geodesic of a classical NEC solution, by rigidity (round 1, verify-proof.md:42-44; Master's clause 7 focusing form takes the regular expansion as a hypothesis). That bridge is not formalised; the Lean theorem takes S_kk = 0 as a hypothesis.
- Scope (RefC's mandatory wording, board #334). Clause 2 is a statement about the LOCAL tensor `TQ α β g` on an arbitrary metric of the chart class. On a metric that is not conformally flat that tensor is not the quantum stress tensor (non-local state-dependent terms are missing and ⁽³⁾H is not conserved), so "first-order reduced ANEC integral = ∫TQ[g₀]_kk" is INFERENCE outside T_anom's conformally flat backgrounds. Integrability of T^Q_kk and boundedness (or the limits) of R along Γ are hypotheses of (c)-(d), not conclusions.
- Is a hypothesis missing? The boundary term is the exact answer; it is non-zero only if R is unbounded along Γ (linear growth at one end). I found no classical NEC solution with that behaviour and did not prove there is none in general. Inside T_anom (conformally flat backgrounds) RefA proves more (audit-A.md §7 item 5, hand proof, INFERENCE until audited by someone else): R is constant along every complete null geodesic of a conformally flat classical NEC solution, so T^Q_kk ≡ 0 pointwise there. My attempt to build a counterexample with ψ = 1 + h(v)(y²+z²)/2, g = ψ⁻²η, ran into the same obstruction (NEC forces h h″ ≥ 2h′², i.e. 1/h concave and positive on ℝ, so h is constant).
- Consequence for MC at first order (hand argument, INFERENCE). For a family g_ε solving the first-order reduced equation G[g_ε] = S_cl[g_ε] + εT^Q[g₀] + O(ε²) about a classical NEC solution g₀ with a complete achronal null line Γ₀, the ANEC integral is A(ε) = A₀ + εA₁ + O(ε²) with A₀ = 0 and A₁ = (d/dε)∫S_cl,kk |₀ + ∫T^Q[g₀]_kk along Γ₀. The second term is the boundary term (0 for bounded R); the first is ≥ 0 because S_cl,kk ≥ 0 for every ε ≥ 0 and vanishes at ε = 0. So A₁ ≥ 0: no violation at first order, and when A₁ = 0 the sign is set at second order. Exact remaining gap: the O(ε²) coefficient (lanes PERT1/PERT2) and a formal treatment of the family g_ε (existence, differentiability in ε, convergence of the perturbed null line), neither of which is in Lean.
### 7.2 All orders on flat FRW (clause 3)
- FORMAL, near-vacuous (RefC): if P(y) = Σ_{j≤n} c_j y^j ≥ κ > 0 on y ≥ 0 then MC[T_ro c n q, A_true]; precisely, under P ≥ κ > 0 the reduced-order flat-FRW law has no solution with a complete null geodesic except Minkowski (m = 0: T = 0; m > 0: H² = yP(y) ≥ κ m a^(−q), no complete null geodesic; for q ≥ 1 no member is even defined on all of ℝ). For a polynomial with P(0) = 1 this hypothesis is equivalent to "no root in [0, ∞) and leading behaviour positive", i.e. no positive root (elementary, not in Lean).
- Converse (hand proof, complete; numerics in §5; INFERENCE until audited). Let q ≥ 1, m > 0 and let a* be the largest zero of F(s) = Σ c_j m^(j+1) s^(−q(j+1)), so F > 0 on (a*, ∞). Write W(s) = s²F(s) = (s − a*)^r V(s), V > 0 on [a*, ∞), r ≥ 1 the multiplicity. r = 1: Θ(σ) := ∫₀^σ 2dσ′/√V(a* + σ′²) is smooth, odd, strictly increasing and onto ℝ (W(s) ~ m s^(2−q), so ∫^∞ ds/√W = ∞); a(t) := a* + (Θ⁻¹(t))² is smooth, even, ≥ a*, and ȧ² = W(a), ä = W′(a)/2 (at t = 0 by continuity). Then S := G[frw a] is the T_ro fluid, a ≥ a* gives completeness and achronality (conformal time is Lipschitz), H/a → 0, and by clause 7 of the first project the ANEC integral is −2∫H²/a dt < 0. r ≥ 2: the solution starting above a* with H > 0 tends to a* as t → −∞ without reaching it, is complete and the same identity gives a negative integral. Solutions confined to bounded intervals of a are periodic (integrand not integrable, so outside MC's hypotheses) or singular. Hence for q ≥ 1: MC[T_ro c n q, A_true] ⇔ P has no positive root. FORMAL for n = 1 (first project, clause 4).
- Recorded choice for orders 2-3 (spec item 2): Lean for the sufficient direction at every order; the coefficient tables and sign-class grids are sympy, verified independently by RefA (board #311); the necessary direction at n ≥ 2 is the hand proof above plus the three numerical bounces of §5. k = ±1 stays outside the chart formalism: sympy only (F₁ with k re-derived by RefA from an independent k-FRW tensor calculation).
### 7.3 The analytic-in-ħ reading R3 (clauses 4-6)
- FORMAL clause 4: a smooth positive a on all of ℝ with 3H² = Σ w_q a^(−q), w_q ≥ 0, has w_q = 0 for q ≥ 1 and H constant (if w_q > 0 with q ≥ 1 then (√(a^q))′² ≥ q²w_q/12, so a^q reaches 0 in finite time).
- FORMAL clauses 5-6, in any commutative ring R with an additive Leibniz map D (R = C^∞(ℝ), D = d/dt): a formal series H = Σ εʲhⱼ with 3H² = Λ + ε(3βH⁴ + α(18H²DH + 6H D²H − 3(DH)²)) has Dhⱼ = 0 for all j if Dh₀ = 0 and 6h₀ is regular (apply D: 6H·DH = ε(…·DH + …·D²H + …·D³H), then induct on the order); and H = 0 if Λ = 0 and 3x² = 0 ⇒ x = 0 (the lowest non-zero coefficient hₙ would satisfy 3hₙ² = 0).
- Hypotheses to read with clauses 5-6 (RefC): clause 5 assumes Dh₀ = 0 and regularity of 6h₀ (true for h₀ = ±√(Λ/3) ≠ 0 in C^∞(ℝ)); clause 6 is the vacuum equation (Λ = 0, no matter).
- Hand step: for a family a_ε analytic at ε = 0 in C²_loc, the Taylor coefficients of H_ε satisfy that formal identity with D = d/dt. Result: item 3 of §0.
### 7.4 Checks, commands, status
- `lean_check` rel_path `src/Scratch_r2_anec-reduced-order-general.lean`: Challenge 0 errors, 1 sorry (sha256 2259c813…); full source 3890 lines (old Main + 760 new lines), 0 errors, 0 sorry, 46 s (sha256 a93d8c03…).
- Statement audit: RefC SOUND for sha256 2259c813… (board #334; RefA declined as author of the alternative route, #315), with wording (a)-(d) applied in 7.1-7.3. `proof_propose_challenge` draft d-5ee65065; `proof_create_project` sha 2259c813…; `proof_submit_lemma` accepted, axioms [propext, Classical.choice, Quot.sound]; `proof_verify` plain id 43 accepted, exit_code 0 (nanoda, lean-default); ledger project.status = verified. Proof source: `proof_status --project-id anec-reduced-order-general --file src/Main.lean`.
- Tactic repairs only; no mathematical dead end. Not attempted in Lean: the converse of 7.2 for n ≥ 2 (needs a global ODE solution; no closed form: the turning-point integral is elliptic); RefA's one-dimensional kernel "f ≥ 0, f′² ≤ f f″/2 ⇒ f constant" (not needed by my statement).

M3: flat FRW: the reduced equation read as exact is DISPROVED at n = 1 (MC ⇔ q = 0 ∨ c_q ≥ 0, Lean) and holds at every order when the reduced Friedmann polynomial has no positive root (Lean for "no root ⇒ MC", hand proof + numerics for the converse at n ≥ 2); on the perturbative domain and under the analytic-in-ħ reading (barotropic matter) only null-incomplete solutions, Minkowski and flat-chart de Sitter remain (Lean kernels; one hand step from analytic families to formal series); general n = 1: on a classical NEC null line with S_kk = 0 the local anomaly tensor gives T^Q_kk = −(α/3)R″ and its integral is the boundary term −(α/3)[R′], equal to 0 for bounded R (Lean), so the first-order ANEC coefficient is ≥ 0; remaining gap: the second-order coefficient on perturbed null lines (lanes PERT1/PERT2), the unformalised bridge "complete achronal ⇒ S_kk = 0", and T^Q is the quantum stress tensor only on conformally flat backgrounds.

MC[T_anom, A_ro] in the FRW sector: DISPROVED at order n = 1 when the reduced equation is read as exact (flat FRW, one classical fluid: MC ⇔ q = 0 ∨ β + α(3q²/4 − 3q) ≥ 0, Lean-verified; dust violates for δ > 4/9), PROVED at every order on the perturbative domain (A_pert κ < 1, A_nec κ ≤ 1, non-negative coefficients; Lean-verified, vacuous or pointwise-NEC), sign classes at n = 2, 3 numerical; general: at n = 1 the integrated first-order term on a classical null line is a boundary term equal to 0 (Lean identity + hand argument), so nothing is decided beyond FRW before second order.

## Appendix A. Locked Challenge.lean, statement block (after the verbatim prelude = lines 1-222 of the locked Challenge of anec-master-conjecture; whole file sha256 902aa9262609c74e3b8dbd3254e84c2f938905d7cedc492dfe09d8a19dad67b0)
```lean
/-! ### Rung M3: reduced-order / perturbative admissibility in the flat FRW sector (lane RO) -/

/-- Energy density of classical barotropic matter in flat FRW at scale factor `s`: the component
with weight `w q` scales as `s^(-q)`, `q = 0, …, 6` (`q = 0` cosmological constant, `q = 3` dust,
`q = 4` radiation; pressure `(q/3 - 1) ρ`, so `ρ + p = (q/3) ρ ≥ 0` for `w q ≥ 0`). -/
def rhoCl (w : Fin 7 → ℝ) (s : ℝ) : ℝ := ∑ q : Fin 7, w q / s ^ (q : ℕ)

/-- `A_dom c`: `g` is a flat FRW metric with smooth positive scale factor `a`, and the total energy
density `S_00` is at least the fraction `c` of a classical profile `rhoCl w` with non-negative
weights, not all zero. -/
def A_dom (c : ℝ) : Admissibility := fun g S =>
  ∃ (a : ℝ → ℝ) (w : Fin 7 → ℝ), ContDiff ℝ ∞ a ∧ (∀ t, 0 < a t) ∧ g = frw a ∧
    (∀ q, 0 ≤ w q) ∧ (∃ q, 0 < w q) ∧
    ∀ x : Pt, c * rhoCl w (a (x 0)) ≤ S x 0 0

/-- `A_pert κ` (perturbative regime): `g` is a flat FRW metric with smooth positive scale factor
`a`, and the total energy density `S_00` deviates from a classical profile `rhoCl w` (non-negative
weights, not all zero) by at most the fraction `κ` of it, at every point. -/
def A_pert (κ : ℝ) : Admissibility := fun g S =>
  ∃ (a : ℝ → ℝ) (w : Fin 7 → ℝ), ContDiff ℝ ∞ a ∧ (∀ t, 0 < a t) ∧ g = frw a ∧
    (∀ q, 0 ≤ w q) ∧ (∃ q, 0 < w q) ∧
    ∀ x : Pt, |S x 0 0 - rhoCl w (a (x 0))| ≤ κ * rhoCl w (a (x 0))

/-- `A_nec κ` (corrections locally small, any metric): `S` differs from a classical stress tensor
`Scl` obeying the null energy condition by at most the fraction `κ` of `Scl_ab v^a v^b`, on every
null vector. -/
def A_nec (κ : ℝ) : Admissibility := fun g S =>
  ∃ Scl : Stress, NEC g Scl ∧ ∀ (x : Pt) (v : Fin 4 → ℝ), ∑ i, ∑ j, g x i j * v i * v j = 0 →
    |∑ i, ∑ j, (S x i j - Scl x i j) * v i * v j| ≤ κ * ∑ i, ∑ j, Scl x i j * v i * v j

/-- Reduced-order energy density at truncation order `n` for one classical fluid `ρ_cl = 3 m s^(-q)`:
`ρ = 3 Σ_{j ≤ n} c_j m^(j+1) s^(-q(j+1))`, i.e. the reduced Friedmann equation is
`H² = Σ_{j ≤ n} c_j (m a^(-q))^(j+1)` (`c_0 = 1`; `c_j` carries `ħ^j`). -/
def rhoRO (c : ℕ → ℝ) (n q : ℕ) (m s : ℝ) : ℝ :=
  3 * ∑ j ∈ Finset.range (n + 1), c j * m ^ (j + 1) / s ^ (q * (j + 1))

/-- The matching pressure, fixed by conservation `p = -ρ - s ρ'(s)/3`. -/
def pRO (c : ℕ → ℝ) (n q : ℕ) (m s : ℝ) : ℝ :=
  ∑ j ∈ Finset.range (n + 1), ((q : ℝ) * ((j : ℝ) + 1) - 3) * c j * m ^ (j + 1) / s ^ (q * (j + 1))

/-- The reduced-order matter law at truncation order `n` in the flat FRW sector, read as an exact
equation of motion (no bound on the size of the correction): `S` is conserved and is the comoving
perfect fluid with the reduced-order density and pressure of one classical fluid (`m ≥ 0`, exponent
`q`) on `frw a`. -/
def T_ro (c : ℕ → ℝ) (n q : ℕ) : MatterLaw := fun g =>
  {S | IsStressTensor g S ∧ ∃ (a : ℝ → ℝ) (m : ℝ), 0 ≤ m ∧ ContDiff ℝ ∞ a ∧
    (∀ t, 0 < a t) ∧ g = frw a ∧
    S = fluid (frw a) (fun x => rhoRO c n q m (a (x 0))) (fun x => pRO c n q m (a (x 0))) uCom}

/-- First-order reduced-order coefficient of the anomaly model `T^Q = -(α/6) ⁽¹⁾H - β ⁽³⁾H` for one
classical fluid `ρ_cl = 3 m a^(-q)`: the reduced Friedmann equation is
`H² = m a^(-q) + cq α β q · m² a^(-2q)`. -/
def cq (α β : ℝ) (q : ℕ) : ℝ := β + α * (3 * (q : ℝ) ^ 2 / 4 - 3 * q)

/-- The first-order reduced-order law of the anomaly model: coefficients `c_0 = 1`, `c_1 = cq`. -/
def T_ro1 (α β : ℝ) (q : ℕ) : MatterLaw :=
  T_ro (fun j => if j = 0 then 1 else cq α β q) 1 q

/-- **Rung M3 in the flat FRW sector.**
(1) Incompleteness: on a flat FRW chart whose energy density is bounded below by a positive fraction
`c` of a classical NEC profile, no null geodesic is complete, whatever the stress tensor.
(2) Hence `MC[T, A_dom c]` (`c > 0`) and `MC[T, A_pert κ]` (`κ < 1`) hold for every matter law `T`,
in particular for the anomaly model `T_anom α β` (rung M3, perturbative reading).
Likewise `MC[T, A_nec κ]` (`κ ≤ 1`) for every `T`, on every metric.
(3) A perfect fluid with `ρ + p ≥ 0` obeys the null energy condition on every metric; hence the
order-`n` reduced-order law with non-negative coefficients satisfies `MC` with no admissibility
restriction.
(4) Classification at first order: `MC[T_ro1 α β q, A_true]` holds iff `q = 0` or `cq α β q ≥ 0`.
(5) The witnesses: for `q ≥ 1` and `cq α β q < 0` there is a reduced-order solution (a bounce) with a
complete achronal null geodesic and negative ANEC integral; for `q ≤ 6` it lies in `A_pert 1`, so
the bound `κ < 1` of (2) is sharp.
(6) Closed form for `q = 1`, `9α > 4β` (`a = 1 + t²/(9α - 4β)`): ANEC integral `-π/√(9α - 4β)`.
(7) Kinematic identity for every flat FRW solution: along the null geodesic `(τ, ξ, 0, 0)` with
affine parameter `lam` (`lam' = a`), if `H/a → 0` at both ends then the ANEC integral equals
`-2 ∫ H²/a dt`.
(8) Beyond FRW, any metric: at a point where a null vector `v` is an eigenvector of the Ricci tensor
(`R_ab v^b = μ g_ab v^b`), the anomaly tensor obeys `T^Q_ab v^a v^b = -(α/3) v^a v^b ∇_a ∇_b R`
(along a geodesic: a total derivative). -/
theorem ro_frw_rung :
    -- (1) incompleteness under energy dominance
    (∀ (c : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt), 0 < c → FieldEq g S → A_dom c g S →
      IsCompleteGeodesic g Γ → IsNull g Γ → False) ∧
    -- (2) MC under energy dominance and in the perturbative regime, every matter law
    (∀ (c : ℝ) (T : MatterLaw), 0 < c → MC T (A_dom c)) ∧
    (∀ (κ : ℝ) (T : MatterLaw), κ < 1 → MC T (A_pert κ)) ∧
    (∀ (κ α β : ℝ), κ < 1 → MC (T_anom α β) (A_pert κ)) ∧
    (∀ (κ : ℝ) (T : MatterLaw), κ ≤ 1 → MC T (A_nec κ)) ∧
    -- (3) NEC fluids; reduced-order laws with non-negative coefficients, any order
    (∀ (g : Metric) (ρ p : Pt → ℝ) (u : Pt → Fin 4 → ℝ), (∀ x, 0 ≤ ρ x + p x) →
      NEC g (fluid g ρ p u)) ∧
    (∀ (c : ℕ → ℝ) (n q : ℕ), (∀ j, j ≤ n → 0 ≤ c j) → MC (T_ro c n q) A_true) ∧
    -- (4) classification at first order
    (∀ (α β : ℝ) (q : ℕ), MC (T_ro1 α β q) A_true ↔ (q = 0 ∨ 0 ≤ cq α β q)) ∧
    -- (5) the bounce witnesses
    (∀ (α β : ℝ) (q : ℕ), 1 ≤ q → cq α β q < 0 →
      ∃ (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt),
        IsSpacetime (frw a) ∧ S ∈ T_ro1 α β q (frw a) ∧ FieldEq (frw a) S ∧
        (q ≤ 6 → A_pert 1 (frw a) S) ∧
        IsCompleteGeodesic (frw a) Γ ∧ IsNull (frw a) Γ ∧ Achronal (frw a) Γ ∧
        Integrable (along S Γ) ∧ anec S Γ < 0) ∧
    (∀ (α β : ℝ) (q : ℕ), 1 ≤ q → q ≤ 6 → cq α β q < 0 → ¬ MC (T_ro1 α β q) (A_pert 1)) ∧
    -- (6) closed form for q = 1
    (∀ α β : ℝ, 4 * β < 9 * α →
      ∃ (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt),
        IsSpacetime (frw a) ∧ S ∈ T_ro1 α β 1 (frw a) ∧ FieldEq (frw a) S ∧
        A_pert 1 (frw a) S ∧
        IsCompleteGeodesic (frw a) Γ ∧ IsNull (frw a) Γ ∧ Achronal (frw a) Γ ∧
        Integrable (along S Γ) ∧ anec S Γ = -π / Real.sqrt (9 * α - 4 * β) ∧ anec S Γ < 0) ∧
    -- (7) kinematic identity
    (∀ (a lam τ ξ : ℝ → ℝ) (S : Stress), ContDiff ℝ ∞ a → (∀ t, 0 < a t) → FieldEq (frw a) S →
      (∀ t, HasDerivAt lam (a t) t) → Function.Surjective lam → (∀ t, τ (lam t) = t) →
      (∀ l, HasDerivAt ξ (1 / a (τ l) ^ 2) l) →
      IsCompleteGeodesic (frw a) (fun l => ![τ l, ξ l, 0, 0]) ∧
      IsNull (frw a) (fun l => ![τ l, ξ l, 0, 0]) ∧
      (Integrable (along S (fun l => ![τ l, ξ l, 0, 0])) →
        Integrable (fun t => (deriv a t / a t) ^ 2 / a t) →
        Filter.Tendsto (fun t => deriv a t / a t ^ 2) Filter.atTop (nhds 0) →
        Filter.Tendsto (fun t => deriv a t / a t ^ 2) Filter.atBot (nhds 0) →
        anec S (fun l => ![τ l, ξ l, 0, 0]) = -2 * ∫ t, (deriv a t / a t) ^ 2 / a t)) ∧
    -- (8) the anomaly tensor on Ricci-eigen null vectors, any metric
    (∀ (α β : ℝ) (g : Metric) (x : Pt) (v : Fin 4 → ℝ) (μ : ℝ), IsUnit (g x).det →
      ∑ i, ∑ j, g x i j * v i * v j = 0 →
      (∀ i, ∑ j, Ric g x i j * v j = μ * ∑ j, g x i j * v j) →
      (∀ j, ∑ i, Ric g x i j * v i = μ * ∑ i, g x i j * v i) →
      ∑ i, ∑ j, TQ α β g x i j * v i * v j =
        -(α / 3) * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j) := by
  sorry

end MasterConjecture
```

## Appendix B. Follow-up Challenge.lean (task #84, slug anec-reduced-order-general): statement block after lines 1-280 of Appendix A's file (Master prelude + the RO definitions rhoCl … T_ro1, verbatim); whole file /tmp/r2_84_chal.lean
```lean
/-! ### Lane RO, general metrics and formal power series (follow-up) -/

/-- Coefficientwise extension of an additive map `D : R → R` to formal power series in `ε`
(for `R` a ring of functions of time and `D = d/dt`: the time derivative of a formal family). -/
def psD {R : Type} [CommRing R] (D : R →+ R) (F : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n => D (PowerSeries.coeff n F)

/-- **Rung M3 beyond flat FRW: first order on classical null lines; all orders; formal series.**
(1) On a spacetime solving `G = S` with `S` symmetric and obeying the null energy condition, a null
vector `v ≠ 0` with `S_ab v^a v^b = 0` is an eigenvector of the Ricci tensor (in both index slots).
(2) Hence along a complete null geodesic `Γ` with `S_kk = 0` on it (in particular a complete achronal
null geodesic of a classical solution, by rigidity): the curvature scalar is twice differentiable
along `Γ`, `T^Q_kk = -(α/3) d²R/dl²` at every point, the first-order reduced ANEC integral
`∫ T^Q_kk dl` equals the boundary term `-(α/3) [dR/dl]` whenever the two limits exist, and it equals
`0` whenever `R` is bounded along `Γ`.
(3) Order `n` on flat FRW: if the reduced Friedmann polynomial `Σ c_j y^j` is bounded below by a
positive constant on `y ≥ 0`, then `MC[T_ro c n q, A_true]`.
(4) A flat FRW solution of the classical Friedmann equation with barotropic NEC matter that is
defined (smooth, positive) for all cosmic time has only the `q = 0` component and constant Hubble
rate: Minkowski or flat-chart de Sitter.
(5) Formal de Sitter rigidity: a formal power series `H = Σ εʲ hⱼ` solving the anomaly-corrected
Friedmann equation `3H² = Λ + ε(3βH⁴ + α(18H²Ḣ + 6HḦ - 3Ḣ²))` whose leading coefficient is constant
and regular has all coefficients constant.
(6) Formal Minkowski rigidity: with `Λ = 0`, in a ring where `3x² = 0` forces `x = 0`, `H = 0`. -/
theorem ro_general_rung :
    -- (1) Ricci eigenvector
    (∀ (g : Metric) (S : Stress) (x : Pt) (v : Fin 4 → ℝ), IsSpacetime g →
      (∀ (y : Pt) (i j : Fin 4), S y i j = S y j i) → NEC g S → FieldEq g S → v ≠ 0 →
      ∑ i, ∑ j, g x i j * v i * v j = 0 → ∑ i, ∑ j, S x i j * v i * v j = 0 →
      ∃ μ : ℝ, (∀ i, ∑ j, Ric g x i j * v j = μ * ∑ j, g x i j * v j) ∧
        (∀ j, ∑ i, Ric g x i j * v i = μ * ∑ i, g x i j * v i)) ∧
    -- (2) total derivative, boundary term, vanishing
    (∀ (α β : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt), IsSpacetime g →
      (∀ (y : Pt) (i j : Fin 4), S y i j = S y j i) → NEC g S → FieldEq g S →
      IsCompleteGeodesic g Γ → IsNull g Γ → (∀ l, along S Γ l = 0) →
      (∀ l, DifferentiableAt ℝ (fun s => scal g (Γ s)) l) ∧
      (∀ l, DifferentiableAt ℝ (deriv (fun s => scal g (Γ s))) l) ∧
      (∀ l, along (TQ α β g) Γ l = -(α / 3) * deriv (deriv (fun s => scal g (Γ s))) l) ∧
      (∀ Lp Lm : ℝ, Integrable (along (TQ α β g) Γ) →
        Filter.Tendsto (deriv (fun s => scal g (Γ s))) Filter.atTop (nhds Lp) →
        Filter.Tendsto (deriv (fun s => scal g (Γ s))) Filter.atBot (nhds Lm) →
        anec (TQ α β g) Γ = -(α / 3) * (Lp - Lm)) ∧
      (Integrable (along (TQ α β g) Γ) → (∃ C : ℝ, ∀ l, |scal g (Γ l)| ≤ C) →
        anec (TQ α β g) Γ = 0)) ∧
    -- (3) order n, flat FRW
    (∀ (c : ℕ → ℝ) (n q : ℕ),
      (∃ κ : ℝ, 0 < κ ∧ ∀ y : ℝ, 0 ≤ y → κ ≤ ∑ j ∈ Finset.range (n + 1), c j * y ^ j) →
      MC (T_ro c n q) A_true) ∧
    -- (4) classical solutions on all of cosmic time
    (∀ (a : ℝ → ℝ) (w : Fin 7 → ℝ), ContDiff ℝ ∞ a → (∀ t, 0 < a t) → (∀ q, 0 ≤ w q) →
      (∀ t, 3 * (deriv a t / a t) ^ 2 = rhoCl w (a t)) →
      (∀ q : Fin 7, q ≠ 0 → w q = 0) ∧ ∀ t, deriv a t / a t = deriv a 0 / a 0) ∧
    -- (5) formal de Sitter rigidity
    (∀ (R : Type) [CommRing R] (D : R →+ R) (α β Λ : R) (H : PowerSeries R),
      (∀ x y, D (x * y) = D x * y + x * D y) → D α = 0 → D β = 0 → D Λ = 0 →
      3 * H ^ 2 = PowerSeries.C Λ + PowerSeries.X * (3 * PowerSeries.C β * H ^ 4 +
        PowerSeries.C α * (18 * H ^ 2 * psD D H + 6 * H * psD D (psD D H) - 3 * psD D H ^ 2)) →
      D (PowerSeries.coeff 0 H) = 0 → (∀ x : R, 6 * PowerSeries.coeff 0 H * x = 0 → x = 0) →
      psD D H = 0) ∧
    -- (6) formal Minkowski rigidity
    (∀ (R : Type) [CommRing R] (D : R →+ R) (α β : R) (H : PowerSeries R),
      3 * H ^ 2 = PowerSeries.X * (3 * PowerSeries.C β * H ^ 4 +
        PowerSeries.C α * (18 * H ^ 2 * psD D H + 6 * H * psD D (psD D H) - 3 * psD D H ^ 2)) →
      (∀ x : R, 3 * x ^ 2 = 0 → x = 0) → H = 0) := by
  sorry

end MasterConjecture
```
