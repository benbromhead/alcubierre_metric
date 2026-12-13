# r2/hadamard2.md — task #70 (HAD, rung M7 interface): Hadamard property and ⟨T_ab⟩ identification for the counterexample states

## 0. Verdict
**FORMAL (kernel-verified).** Project `conformal-wavefront-transfer`, root `ConformalTransfer.conformal_wavefront_transfer`, Challenge sha256 ce50e52de765ed0c5e6d431ad0bb87b1d00c4514756e416fe8f433bae0abc5fd (statement audit RefB: SOUND, board #259; text = Appendix A). `proof_submit_lemma` accepted, axioms [propext, Classical.choice, Quot.sound]; `proof_verify` plain id 26 **accepted, exit_code 0** (nanoda, lean-default); paranoid id 28 **accepted, exit_code 0** (nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron). Solution sha256 8777e80a4bcfbf8cf0b7ac242da9518f8c29d11ea0f251f86f01ccf90bbbd586 (Appendix B).
Per background, check (ii) = "the state is Hadamard and its renormalised ⟨T_ab⟩ is the T^Q (+ state radiation) used in the solution". Realisation: N_F massless Dirac fields, R² coefficient α shifted by a finite counterterm (α is a free renormalisation parameter: THEOREM, §3 (W)); β fixed by field content.
| background | state | Hadamard | ⟨T_ab⟩ = model tensor | level |
|---|---|---|---|---|
| **cosh** (k=0, δ=1/2) | conformal vacuum on slab \|η\|<π/2h | D1–D4 (§1) | exactly T^Q (§3, F≡0) | THEOREM chain + FORMAL kernel; 2 PROVED-HERE steps (§3 Loc, Sym) |
| **B** (k=+1, δ=−1/5) | pull-back of ℝ×S³ ground state to slab L<π | D1–D4; S³ spectral gap 3/2 | T^Q, static term K=0 (§3) | THEOREM chain + FORMAL kernel; same 2 PROVED-HERE steps |
| **K** (k=−1, δ<−1) | Minkowski vacuum on cone I⁺(0) | D1–D4 (base = Minkowski) | exactly T^Q (§3, Milne reference) | as cosh |
| **K′** (k=−1, ℝ×H³ ground state) | ground state of ℝ×H³, whole chart | D1–D3; Ker H_Σ={0} by Camporesi–Higuchi §5.4 (§1) | T^Q + c/a⁴, c=−17/11 Dirac (Mamaev–Mostepanenko via Lit #242) | THEOREM chain + FORMAL kernel; (Sym), (Loc) PROVED-HERE; c quoted via Lit |
| Maxwell content (cosh, B, K) | conformal vacuum | **gap of verify-hadamard.md §3 repaired** (§2): FP-sense Hadamard (□_g-bisolution) | trace THEOREM (BF eq. (130)) | PROVED-HERE (M1, M3), re-derived by RefB (#273): PASS |
| Maxwell, K′ | ℝ×H³ ground state | NOT claimed (no fetched base-state theorem on ℝ×H³) | — | OPEN, not needed (K′ is realised with Dirac only) |
Final lines: cosh, K: check (ii) PASS at THEOREM-chain level for Dirac content (and for Maxwell content; §2's PROVED-HERE steps passed RefB's part-2 audit, board #273). B: PASS (same). K′: PASS for Dirac (same level; the state coefficient c is quoted from Mamaev–Mostepanenko through Lit's post #242, not fetched by me). No background fails check (ii). M7 interface: §4. What remains physics, not Lean: everything in §1–§3 except the four kernel clauses (decision 7).

## 1. Dirac chain (all sources fetched this session as arXiv PDF → pdftotext)
- **D1 base state.** Ground state ω of the massless Dirac field on ultrastatic ℝ×Σ, Σ ∈ {ℝ³, S³, H³}: WF(ω₂) ⊂ R. THEOREM Sahlmann–Verch math-ph/0002021 Thm 5.1 ("Let ω ∈ P … Suppose that WF(ω₂^(P)) = ∅ = WF(ω₂(P)) … and … the symmetric part ω₂^(+) or the anti-symmetric part ω₂^(−) … is smooth at causal separation. Then WF(ω₂) ⊂ R"). Hypotheses (VERIFIED by reading): globally hyperbolic stationary (ultrastatic, Σ complete); vector bundle with conjugation Γ (charge conjugation); isometry flow lifted to the spinor bundle commuting with Γ and the Dirac operator (D'Antoni–Hollands math-ph/0106028 §II.2 and footnote 10); wave operator P = D̸² = ∇^a∇_a − R/4 with metric principal part (DHP 0904.0612 §2 "∇̸² = ∇_a∇^a − R/4"; D'Antoni–Hollands eq. (66)); ω a ground state (D'Antoni–Hollands eqs. (24)–(27): Fock state of the positive spectral projection of h, "That Fock state is, in fact, the ground state"); WF(ω₂^(P)) = ∅ because ω₂ is a D̸-bisolution, hence a P-bisolution; anticommutator = causal propagator, which vanishes at causal separation. Existence needs Ker H_Σ = {0} (Gérard–Stoskopf 2108.11955 Def. 2.6/2.7): ℝ³ (Fourier: H_Σ² = −Δ); S³: spectrum ±(n+3/2) (Camporesi–Higuchi gr-qc/9505009 §3, "λ = ±(n + N/2)"); H³: THEOREM ibid. §5.4 Case 2: "N odd. In this case the group G = Spin(N, 1) has no discrete series and the Plancherel measure is purely continuous", dμ = |C(λ)|⁻²dλ (5.120), ∇̸² = −λ² (5.123); so L²(H³; spinors) is a direct integral with an absolutely continuous measure and λ = 0 carries no L² eigenspinor. Independent corroboration: Gérard–Stoskopf 2108.11630 §7.1 ("By [SV2, Thm. 5.1] we know that the vacuum state ω^vac is a Hadamard state", Dirac, ultrastatic, there with m>0; their direct proof needs 0 ∉ σ(H_Σ), S–V's does not); **direct published statement of D1** (RefB upgrade): D'Antoni–Hollands §V "(i) The ground state on an ultrastatic spacetime is of Hadamard form. … Statement (i) is a corollary of the results obtained in [24]" ([24] = Sahlmann–Verch 0002021; Σ not assumed compact), plus an alternative direct proof for compact Σ (so S³) via Junker's Thm 3.12.
- **D2 WF ⇒ Hadamard.** THEOREM Sahlmann–Verch math-ph/0008029 Thm 5.8(b) and Remark (ii): for a state on the CAR algebra of a Dirac operator, WF(ω₂) ⊂ R ⇒ global Hadamard state. (D'Antoni–Hollands Def. II.1 uses WF ⊂ C⁺ as the definition.)
- **D3 conformal transfer.** THEOREM Hack 1008.1776 Lemma II.4.1.1: for g̃ = Ω²g, D̃ = Ω^{−5/2} D Ω^{3/2} (m=0), S̃^± = Ω^{−3/2} S^± Ω^{5/2}, S̃ = Ω^{−3/2} S Ω^{5/2} (global Lorentz frame: exists on all four charts). Hence ω̃₂(x,y) = Ω^{−3/2}(x) ω₂(x,y) Ω^{−3/2}(y) (as kernels w.r.t. the respective volume forms) is positive, a D̃-bisolution with anticommutator S̃: a quasifree state. WF is unchanged by smooth non-vanishing factors; the set R of g and of Ω²g coincide: **FORMAL** clause (2) (null bicharacteristic strips with their covectors are conformally invariant; converse inclusion = clause (2) applied to (Ω²g, Ω⁻¹), RefB note (i); the reparametrisation φ is the inverse of l ↦ ∫Ω(γ)² dl, elementary ODE, not in Lean). Clause (1) is the Christoffel law used in clause (2).
- **D4 restriction.** Slabs I×Σ (η a time function) and the cone I⁺(0) are open, causally convex, globally hyperbolic; WF restricts; ∼ is unchanged (verify-hadamard.md §2 (1),(4), passed in round 1).
- Charts: cosh = slab of Minkowski; B = slab I×S³ of ℝ×S³ (L<π); K = cone I⁺(0) with factor a·e^{−η} (verify-famK.md:11); K′ = all of ℝ×H³ (η-span infinite, verify-famKp.md:10), so D4 is not needed there.

## 2. Maxwell (repair of verify-hadamard.md §3)
Definition (THEOREM Fewster–Pfenning gr-qc/0303106 §III C, eq. (36)): ω is Hadamard iff ∃ Hadamard-form □_g-bisolution W on one-forms with ω([A](f₁)[A](f₂)) = W(f₁,f₂) for all co-closed f_i. Local-to-global: FP Thm A.1 (THEOREM): it suffices that this holds for f_i supported in a causal normal neighbourhood N of one Cauchy surface.
- **M1 base.** k=+1: Fock vacuum of ℝ×S³ is Hadamard (THEOREM FP §IV: Σ compact, H₁(S³) = 0). Minkowski (cosh, K): PROVED-HERE: W := η_ab W₀ (W₀ the massless scalar vacuum two-point function, exactly of Hadamard form with V=0) is a □_η-bisolution of Hadamard form; on co-closed f (k·f̂(k)=0 on the null cone) η(f̂*, f̂) is the norm of the component of f̂ transverse to k (≥ 0); this is the Poincaré-invariant Maxwell vacuum (D–S 1106.5575 Thm 4.8(c)).
- **M2 weight-0 transport.** For g = Ω²ĝ: δ_g f = Ω⁻⁴ δ_ĝ(Ω² f) (VERIFIED identity in d=4 for one-forms, standard); ω([A](f₁)[A](f₂)) := ω̂([A](Ω²f₁)[A](Ω²f₂)) is the conformal vacuum (D–S Cor. 3.5: Maxwell's equation conformally invariant on weight-0 one-forms). Its restriction to a region uses Ω only there.
- **M3 deformation.** Slab (I×Σ, a(η)²ĝ), η₁ ∈ I: on M′ = (−∞, sup I)×Σ put g′ = ã²ĝ with ã = a on [η₁, sup I), ã ≡ 1 on (−∞, η₁−1], smooth positive. Below η₁−1, g′ = ĝ and the state is ω̂ ⇒ FP (A2) holds there with Ŵ (M1) ⇒ FP Thm A.1: ω′ Hadamard on M′ with a global □_{g′}-bisolution W′. On (η₁, sup I)×Σ, g′ = g and ω′ = ω (M2), so (A2) holds for ω near a Cauchy surface of the slab ⇒ FP Thm A.1 on the slab. Cone (K): same in Milne time. This bypasses the failure exhibited in verify-hadamard.md §3 (the transported Ŵ is not a □_g-bisolution; W′ is a different bisolution agreeing on co-closed forms). Hypotheses of Thm A.1: H³_c(M) ≅ H₁(Σ) = 0 for Σ = ℝ³, S³. FP assume Σ compact ("this condition can probably be dropped"); compactness enters only in Prop. A.3(b), which cites Dimock. PROVED-HERE for any globally hyperbolic M: f co-closed, u = E₀f (□u = 0, δu = 0), f̃ := −δd(χ₊u) ∈ Ω¹₀(N), co-closed; −δd v = □v + dδv for v = χ₊u. With FP's convention E = E⁻ − E⁺ (their eq. (23), supp E^± ⊂ J^±): E⁺□v = v (past-compact), E⁻□v = v − u = −χ₋u (future-compact), so E₀□v = −u; ζ := δv = −⟨dχ₊, u⟩ ∈ Ω⁰₀(N); hence E₀f̃ = −E₀f + dE₀ζ, i.e. f̃ = −f − δdg (CORRECTED after RefB #273: my first version and FP's own (A5)/A.3(b) had the opposite sign; RefB VERIFIED the sign numerically on d²/dt²+1). Harmless: −f̃ is the required representative, and (A11) is bilinear in f̃, so W(f̃₁, f̃₂) = W(f₁, f₂) and Thm A.1 are unaffected. Lemma A.4(b) and Prop. A.5 use no compactness. Independent re-derivation: RefB, board #273 / audit-B.md §2: PASS.
- Stress tensor: Belokogne–Folacci 1512.06326 eqs. (129)–(130) (THEOREM): renormalised Maxwell ⟨T⟩ (Hadamard renormalisation, conserved) with trace (1/8π²)[−(1/20)□R − (5/72)R² + (11/45)R_pqR^pq − (13/360)R_pqrsR^pqrs]; on C=0 this is (1/2880π²)[62(Ric² − R²/3) − 18□R] (VERIFIED, math_python exact fractions: Ric² 62, R² −62/3, □R −18). That BF's gauge-fixed Hadamard notion coincides with FP's is INFERENCE.

## 3. Identification ⟨T_ab⟩_state = T^Q_ab + (state radiation)
- **(W) THEOREM** DHP 0904.0612 Thm 4.1 (Dirac): point-split ⟨:T_μν:⟩ fulfils the reduced Wald axioms (conservation, local covariance, vanishing in Minkowski vacuum); trace (35) at m=0: (1/2880π²)[(7/2)C² + 11(R_μνR^μν − R²/3) − 6□R]; Remark after Thm 4.1: multiples of I_μν (∝ ⁽¹⁾H) "without spoiling the validity of the first four of Wald's axioms, though possibly modifying the R term in the trace anomaly" ⇒ α is a free renormalisation parameter, β = 8πG·11/2880π² per Dirac (= round-1 N_β = 11N_F). (The □R sign differs from HHR's "+6, zeta or point-splitting": prescription/convention dependence; immaterial since α is free.)
- **(Tr) VERIFIED** (math_python, sympy, this session; FRW in isotropic coordinates, k = 0, +1, −1, arbitrary a(t)): tr T^Q − [α□R + β(R_abR^ab − R²/3)] = 0; ∇^a T^Q_ab = 0 (all four components); T^Q diagonal and isotropic. So matching the anomaly fixes the T^Q coefficients, and ⟨T⟩ − T^Q is conserved and traceless.
- **(Sym)** PROVED-HERE: the state is invariant under the spatial isometries of the slice (Minkowski vacuum: Euclidean group; S³, H³ ground states: isometry groups), local covariance ⇒ ⟨T⟩ is a homogeneous isotropic perfect fluid (ρ(t), p(t)).
- **(Loc)** PROVED-HERE (RefB note (ii) honoured): in cosmic time t. If scale factors a, b agree near t₀, the two FRW charts are isometric near the slice t₀; the base state is invariant under conformal-time translation (Minkowski time translation; ℝ×S³, ℝ×H³ static), so the two transported states agree there; Wald locality (W) ⇒ ⟨T⟩_a(t₀) = ⟨T⟩_b(t₀). Cone state: dilation invariance of the Minkowski vacuum plays the same role.
- **Chain.** FORMAL clause (3) (two conserved perfect fluids with equal trace differ by C/a⁴ radiation) ⇒ F[a] := a⁴(ρ_⟨T⟩ − ρ_Q) is constant in t; (Loc) ⇒ F is germ-local; FORMAL clause (4) ⇒ F ≡ F[r] for any reference r. k=0: r ≡ 1, Minkowski vacuum, ⟨T⟩ = 0 = T^Q ⇒ **F ≡ 0: cosh is exactly G = T^rad + T^Q**. Cone (K): r = any smooth positive scale factor with r(t) = t on (1,2); there the metric is Milne (flat), the state is the Minkowski vacuum, ⟨T⟩ = 0 = T^Q, so F[r] = 0 on (1,2), hence everywhere by constancy ⇒ F ≡ 0 (η-shift = dilation; e^{3η/2}e^{3η′/2}W_Mink is dilation-invariant since the Dirac W_Mink is homogeneous of degree −3). k=+1: r ≡ 1 (Einstein static) ⇒ F ≡ K, the static Casimir energy minus T^Q there; K = 0 (VERIFIED round 1, verify-hadamard.md §4: mode-sum Casimir energies 17/480 Dirac = T^Q value; Mamaev–Mostepanenko 1980 eqs. (4),(5): state term δ_{κ,−1} only, via Lit #242). A counterterm shift Δα adds −(Δα/6)⁽¹⁾H to both sides, so K is prescription-independent. Status of K = 0: it rests on the zeta/mode-sum match (RefB re-derived it independently: Hurwitz-zeta Casimir energy 17/480 per Dirac field = 2π²·T^Q_static, audit-B.md §2) or on Mamaev–Mostepanenko's n-wave prescription satisfying Wald's axioms (INFERENCE); RefB fetched M–M eq. (4) at source (γ₀ = −6, γ_{1/2} = −51/2, state term δ_{κ,−1} only) and re-derived c as the T = 1/2π thermal energy on ℝ×H³, ρa⁴ = 17/(960π²) = −c per Dirac field. k=−1 ground state: F ≡ c = γ_{1/2}/(3α_{1/2}) = −17/11 (Mamaev–Mostepanenko, Lit #242) = round-1's −(1+δ_ps).

## 4. Rung M7 interface (for all lanes; literature theorems a quantum ⟨T_ab⟩ may be assumed to satisfy)
| property | statement | source (fetched) | scope |
|---|---|---|---|
| I1 conservation, symmetry | ∇^a⟨T_ab⟩ = 0 | Hollands–Wald gr-qc/0404074 (§5, conservation compatible with T1–T10); Moretti gr-qc/0109048 Thm 2.1(a); DHP 0904.0612 Thm 4.1 (Dirac); BF 1512.06326 (Maxwell) | Hadamard states, any globally hyperbolic g |
| I2 trace anomaly | g^{ab}⟨T_ab⟩ = α□R + β(Ric² − R²/3) + c_W C², state-independent, α free, β = 8πG(N_S+11N_F+62N_V)/2880π² | DHP Thm 4.1 eq. (35); BF eq. (130); HHR hep-th/0010232 eqs. (2.6)–(2.8) | massless free fields |
| I3 conformally flat closed form | ⟨T⟩ = T^Q + (state radiation C/a⁴) on FRW conformal vacua | §3 of this file (FORMAL kernels (3),(4) + (W)) | FRW, k=0,±1 |
| I3′ general conformally flat closed form (non-FRW) | conformal vacuum on any g = e^{2σ}η, normalised to 0 in flat space: ⟨T^μν⟩ = −(a₄/(4π)²)[g^μν(R²/2 − R_λρR^λρ) + 2R^μλR^ν_λ − (4/3)RR^μν] = −(2a₄/16π²)·⁽³⁾H^μν (bracket = 2·⁽³⁾H, checked term by term), plus the R² counterterm freedom ∝ ⁽¹⁾H; so ⟨T⟩ = T^Q[α, β] with β = 8πG·2a₄/16π² | THEOREM Herzog–Huang 1301.5002 eq. (23) and Discussion (fetched after task close, for RefD #489); Urban–Olum 0910.5925 eq. (28) (scalar, citing Page 1982, not fetched) | derived from the anomaly effective action (formal), NOT from Hadamard point-splitting; my rigorous FRW route (Sym)+(Loc)+kernel (3),(4) does not extend to non-FRW metrics |
| I4 locality/covariance | ⟨T⟩(x) depends on g and ω near x only | Hollands–Wald gr-qc/0103074; DHP Thm 4.1 | all |
| I5 timelike QEI | ∫⟨T_ab u^a u^b⟩ f² dτ ≥ −B(f, γ) > −∞ along any smooth timelike curve | Fewster gr-qc/9910060 Thm 4.1 (scalar); Fewster–Verch math-ph/0105027 Thm 4.1 (Dirac); Fewster–Pfenning gr-qc/0303106 Thm V.1 (Maxwell, compact Σ); null-contracted on timelike curves: Fewster–Roman gr-qc/0209036 Thm III.1 | Hadamard states |
| I6 NO null-line QEI in d=4 | ∫⟨T_ab ℓ^aℓ^b⟩ f(λ) dλ unbounded below over Hadamard states | Fewster–Roman gr-qc/0209036 Thm II.1 (Minkowski, massless scalar) | hence M6's T_QEI is NOT satisfied by free fields in d=4 unless transversely smeared |
| I7 ANEC theorems | achronal ANEC for minimally coupled fields on classical backgrounds (no uniform negative convergence) | Kontou–Olum 1507.00297 Thm 1 | test fields, not self-consistent |
| I8 QNEC / ANEC in Minkowski | QNEC ⇒ ANEC for interacting QFT in flat space | Bousso et al. 1509.02542; Balakrishnan et al. 1706.09432; Hartman et al. 1610.05308 | flat space only |
Lean form (scratch-checked after Master's locked prelude, `src/Scratch_r2_had.lean`: 0 errors, 0 sorry): `structure QFTInterface (α β : ℝ) (T : MatterLaw) : Prop` with fields `conserved : ∀ g S, S ∈ T g → IsStressTensor g S`, `trace_anomaly : ∀ g S, ConfFlat g → S ∈ T g → ∀ x, trS g S x = α * box g (scal g) x + β * (ricSq g x - scal g x ^ 2 / 3)`, `vacuum : (0 : Stress) ∈ T minkowski`; the largest such law `T_QFT α β` and `QFTInterface α β T → T g ⊆ T_QFT α β g` (proved). Consequence via §3: on flat FRW the cosh pair has trace α□R + β(...) (Tr, VERIFIED) and is conserved, so it lies in T_QFT α (2α) up to the classical radiation part; with Master's clause 5, any QFTInterface-closed law containing the conformal vacuum + classical radiation refutes MC (INFERENCE in Lean terms: membership of the cosh pair in T_QFT needs Tr on the Lean chart, not proved in Lean here).

## 5. Lean kernel `conformal-wavefront-transfer` (Appendix A statement, Appendix B proof)
Plain reading: (1) Γ̂^i_jk = Γ^i_jk + (δ^i_k∂_jΩ + δ^i_j∂_kΩ − g_jk g^{il}∂_lΩ)/Ω for Ω²g, any C¹ invertible g; (2) an affine null geodesic γ of g on open J, reparametrised by φ′ = Ω⁻²(γ∘φ) on open I, is an affine null geodesic of Ω²g with the same cotangent covector; (3) FRW: two (ρ,p) with the same continuity equation and trace differ by C/a⁴, C/(3a⁴); (4) a time-constant, germ-local functional of smooth positive scale factors vanishing on one reference vanishes on all.
Certifies: the conformal invariance of the bicharacteristic relation ∼ (load-bearing for D3, M3, Lemma C of round 1), and the two analytic steps of the §3 identification. Does NOT certify: wavefront sets or states (no QFT in Mathlib); the converse direction and existence of φ (RefB (i)); (Sym), (Loc), (W), D1–D4, M1–M3; that conformal time is not the variable of (4) (RefB (ii): (Loc) is stated in cosmic time).
Checks: Challenge scratch 0 errors 1 sorry; proof scratch 0 errors 0 sorry (11.2 s); first-attempt errors fixed: `simpa` vs `Function.update_eq_self`, `ContDiff.differentiable` needs `one_ne_zero`, `Pi.pow_apply` in a `convert`. Dead ends: none.

## 6. Scripts and outputs (tool `mcp__proof_finder_proof_finder_math_python @/tmp/r2_70.py`, run this session, deleted after)
(a) (Tr): FRW with curvature k, g = diag(−1, a²f, a²f, a²f), f = (1 + k r²/4)⁻², a(t) arbitrary; Γ, Riemann, Ricci, R, ∇∇R, □R from coordinate formulas (same conventions as the capstone); TQ = −(α/6)H1 − βH3; printed `simplify(tr TQ − (α□R + β(Ric² − R²/3)))`, the four components of ∇^a TQ_ab, off-diagonals, isotropy. Output, for k = 0, 1, −1 each: `trace(TQ) - [alpha boxR + beta (Ric^2 - R^2/3)] = 0`, `divergence of TQ: [0, 0, 0, 0]`, `off-diagonal zero: True  isotropic: True` (5.4 s).
(b) BF eq. (130) on C=0 (Riem² = 2Ric² − R²/3), exact fractions ×360: `Ric^2 62  R^2 -62/3  boxR -18  ratio R2/Ric2 -1/3`.
(c) M2: `delta_g f - Om^-4 delta_ghat(Om^2 f) = 0` for g = Ω²ĝ, ĝ = diag(−1, A(t,x)², A²B(x,y)², C(t,z)²), generic Ω, f.
(d) Lean: `lean_check` rel_path `src/Scratch_r2_had.lean`: Challenge {e:0, s:1}; Main {e:0, s:0, 11239 ms}; interface file {e:0, s:0}. `proof_submit_lemma` → accepted true, status proved. `proof_verify` id 26 plain → accepted, exit_code 0; id 28 paranoid → accepted, exit_code 0.
Not done / limits: Radzikowski 1996, Junker's Thm 3.12, Dimock 1992 and Mamaev–Mostepanenko 1980 were not fetched by me (the last is quoted from Lit's post #242 and r2/priorart.md); Hollands' adiabatic route (gr-qc/9906076 Thm VI.1) not used; Maxwell on ℝ×H³ not treated; §2 M1/M3 and §3 (Sym)/(Loc) are PROVED-HERE; RefB's part-2 audit (board #273, local://swarm/r2/audit-B.md §2) re-derived them line by line: PASS, with the one sign correction in M3 now applied.

## Appendix A. Challenge.lean (locked, sha256 ce50e52de765ed0c5e6d431ad0bb87b1d00c4514756e416fe8f433bae0abc5fd)
```lean
import Mathlib

open Real
open scoped ContDiff

noncomputable section
namespace ConformalTransfer

/-! Coordinate calculus on the chart `ℝ⁴`, definitions copied verbatim from the locked Challenge of
`frw-cosh-tensor-counterexample` (`Pt`, `Metric`, `pd`, `Gam`, `vel`). -/

/-- Points of the coordinate chart. -/
abbrev Pt := Fin 4 → ℝ

/-- A metric field in the chart: the matrix `g_ab(x)`. -/
abbrev Metric := Pt → Matrix (Fin 4) (Fin 4) ℝ

/-- Coordinate partial derivative `∂_μ f` at `x`. -/
def pd (μ : Fin 4) (f : Pt → ℝ) (x : Pt) : ℝ :=
  deriv (fun s => f (Function.update x μ s)) (x μ)

/-- Christoffel symbols `Γ^i_{jk} = ½ g^{il} (∂_j g_{lk} + ∂_k g_{lj} - ∂_l g_{jk})`. -/
def Gam (g : Metric) (x : Pt) (i j k : Fin 4) : ℝ :=
  ∑ l, (g x)⁻¹ i l *
    (pd j (fun y => g y l k) x + pd k (fun y => g y l j) x - pd l (fun y => g y j k) x) / 2

/-- Velocity components `dΓ^i/dl` of a curve `Γ` in the chart. -/
def vel (Γ : ℝ → Pt) (l : ℝ) : Fin 4 → ℝ := fun i => deriv (fun s => Γ s i) l

/-- The conformally rescaled metric `Ω² g`. -/
def conf (Ω : Pt → ℝ) (g : Metric) : Metric := fun x => Ω x ^ 2 • g x

/-- `Γ` satisfies the affinely parametrised geodesic equation of `g` at parameter value `l`:
`d²Γ^i/dl² + Γ^i_{bc} (dΓ^b/dl) (dΓ^c/dl) = 0`. -/
def GeodAt (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Prop :=
  ∀ i : Fin 4, DifferentiableAt ℝ (fun s => Γ s i) l ∧
    HasDerivAt (fun s => vel Γ s i)
      (-(∑ b, ∑ c, Gam g (Γ l) i b c * vel Γ l b * vel Γ l c)) l

/-- The tangent of `Γ` at `l` is a non-zero null vector of `g`. -/
def NullAt (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Prop :=
  vel Γ l ≠ 0 ∧ ∑ i, ∑ j, g (Γ l) i j * vel Γ l i * vel Γ l j = 0

/-- The cotangent covector `g_ab dΓ^b/dl` of `Γ` at `l`. -/
def covel (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Fin 4 → ℝ :=
  fun i => ∑ j, g (Γ l) i j * vel Γ l j

/-- **Kernels of the conformal transfer of the Hadamard condition and of the identification of the
conformal-vacuum stress tensor.**

(1) Christoffel symbols of `Ω² g`: for a `C¹` metric field with invertible matrix at every point (no
symmetry or signature assumed) and a `C¹` positive `Ω`,
`Γ̂^i_{jk} = Γ^i_{jk} + (δ^i_k ∂_jΩ + δ^i_j ∂_kΩ - g_{jk} g^{il} ∂_lΩ) / Ω`.

(2) Conformal invariance of null bicharacteristic strips: if `γ` is an affinely parametrised null
geodesic of `g` on an open parameter set `J`, and `φ` maps an open set `I` into `J` with
`φ' = Ω⁻²∘γ∘φ` on `I`, then on `I` the curve `γ ∘ φ` is an affinely parametrised null geodesic of
`Ω² g`, and its cotangent covector `ĝ_ab d(γ∘φ)^b/ds` at `s` equals the cotangent covector
`g_ab dγ^b/dl` of `γ` at `l = φ s`.

(3) Friedmann–Robertson–Walker uniqueness: two pairs `(ρ₁, p₁)`, `(ρ₂, p₂)` obeying the same
continuity equation `ρ' + 3 (a'/a) (ρ + p) = 0` and having the same trace `-ρ + 3p = A` differ by
radiation: `ρ₁ - ρ₂ = C / a⁴`, `p₁ - p₂ = C / (3 a⁴)` for one constant `C`.

(4) Locality rigidity: a functional `F` of smooth positive scale factors that is constant in time for
every scale factor, depends at time `t` only on the germ of the scale factor at `t`, and vanishes
identically on one reference scale factor `r`, vanishes identically on every scale factor. -/
theorem conformal_wavefront_transfer :
    (∀ (g : Metric) (Ω : Pt → ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      ∀ (x : Pt) (i j k : Fin 4),
        Gam (conf Ω g) x i j k = Gam g x i j k +
          ((if i = k then pd j Ω x else 0) + (if i = j then pd k Ω x else 0)
            - g x j k * ∑ l, (g x)⁻¹ i l * pd l Ω x) / Ω x) ∧
    (∀ (g : Metric) (Ω : Pt → ℝ) (γ : ℝ → Pt) (φ : ℝ → ℝ) (I J : Set ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      IsOpen I → IsOpen J → Set.MapsTo φ I J →
      (∀ l ∈ J, GeodAt g γ l ∧ NullAt g γ l) →
      (∀ s ∈ I, HasDerivAt φ (1 / Ω (γ (φ s)) ^ 2) s) →
      ∀ s ∈ I, GeodAt (conf Ω g) (γ ∘ φ) s ∧ NullAt (conf Ω g) (γ ∘ φ) s ∧
        covel (conf Ω g) (γ ∘ φ) s = covel g γ (φ s)) ∧
    (∀ (a A ρ₁ p₁ ρ₂ p₂ : ℝ → ℝ),
      (∀ t, 0 < a t) → Differentiable ℝ a → Differentiable ℝ ρ₁ → Differentiable ℝ ρ₂ →
      (∀ t, deriv ρ₁ t + 3 * (deriv a t / a t) * (ρ₁ t + p₁ t) = 0) →
      (∀ t, deriv ρ₂ t + 3 * (deriv a t / a t) * (ρ₂ t + p₂ t) = 0) →
      (∀ t, -ρ₁ t + 3 * p₁ t = A t) → (∀ t, -ρ₂ t + 3 * p₂ t = A t) →
      ∃ C : ℝ, ∀ t, ρ₁ t - ρ₂ t = C / a t ^ 4 ∧ p₁ t - p₂ t = C / (3 * a t ^ 4)) ∧
    (∀ F : (ℝ → ℝ) → ℝ → ℝ,
      (∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t s, F a t = F a s) →
      (∀ a b : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ContDiff ℝ ∞ b → (∀ t, 0 < b t) →
        ∀ t, a =ᶠ[nhds t] b → F a t = F b t) →
      ∀ r : ℝ → ℝ, ContDiff ℝ ∞ r → (∀ t, 0 < r t) → (∀ t, F r t = 0) →
      ∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t, F a t = 0) := by
  sorry

end ConformalTransfer
```

## Appendix B. src/Main.lean (accepted, sha256 8777e80a4bcfbf8cf0b7ac242da9518f8c29d11ea0f251f86f01ccf90bbbd586)
```lean
import Mathlib

open Real
open scoped ContDiff

noncomputable section
namespace ConformalTransfer

/-! Coordinate calculus on the chart `ℝ⁴`, definitions copied verbatim from the locked Challenge of
`frw-cosh-tensor-counterexample` (`Pt`, `Metric`, `pd`, `Gam`, `vel`). -/

/-- Points of the coordinate chart. -/
abbrev Pt := Fin 4 → ℝ

/-- A metric field in the chart: the matrix `g_ab(x)`. -/
abbrev Metric := Pt → Matrix (Fin 4) (Fin 4) ℝ

/-- Coordinate partial derivative `∂_μ f` at `x`. -/
def pd (μ : Fin 4) (f : Pt → ℝ) (x : Pt) : ℝ :=
  deriv (fun s => f (Function.update x μ s)) (x μ)

/-- Christoffel symbols `Γ^i_{jk} = ½ g^{il} (∂_j g_{lk} + ∂_k g_{lj} - ∂_l g_{jk})`. -/
def Gam (g : Metric) (x : Pt) (i j k : Fin 4) : ℝ :=
  ∑ l, (g x)⁻¹ i l *
    (pd j (fun y => g y l k) x + pd k (fun y => g y l j) x - pd l (fun y => g y j k) x) / 2

/-- Velocity components `dΓ^i/dl` of a curve `Γ` in the chart. -/
def vel (Γ : ℝ → Pt) (l : ℝ) : Fin 4 → ℝ := fun i => deriv (fun s => Γ s i) l

/-- The conformally rescaled metric `Ω² g`. -/
def conf (Ω : Pt → ℝ) (g : Metric) : Metric := fun x => Ω x ^ 2 • g x

/-- `Γ` satisfies the affinely parametrised geodesic equation of `g` at parameter value `l`:
`d²Γ^i/dl² + Γ^i_{bc} (dΓ^b/dl) (dΓ^c/dl) = 0`. -/
def GeodAt (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Prop :=
  ∀ i : Fin 4, DifferentiableAt ℝ (fun s => Γ s i) l ∧
    HasDerivAt (fun s => vel Γ s i)
      (-(∑ b, ∑ c, Gam g (Γ l) i b c * vel Γ l b * vel Γ l c)) l

/-- The tangent of `Γ` at `l` is a non-zero null vector of `g`. -/
def NullAt (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Prop :=
  vel Γ l ≠ 0 ∧ ∑ i, ∑ j, g (Γ l) i j * vel Γ l i * vel Γ l j = 0

/-- The cotangent covector `g_ab dΓ^b/dl` of `Γ` at `l`. -/
def covel (g : Metric) (Γ : ℝ → Pt) (l : ℝ) : Fin 4 → ℝ :=
  fun i => ∑ j, g (Γ l) i j * vel Γ l j


lemma pd_hasDerivAt {f : Pt → ℝ} {x : Pt} (μ : Fin 4) (hf : DifferentiableAt ℝ f x) :
    HasDerivAt (fun s => f (Function.update x μ s)) (pd μ f x) (x μ) := by
  have h1 : HasDerivAt (Function.update x μ) (Pi.single μ (1 : ℝ)) (x μ) := hasDerivAt_update x μ (x μ)
  have h2 : DifferentiableAt ℝ f (Function.update x μ (x μ)) := by
    rw [Function.update_eq_self]; exact hf
  have h3 := h2.hasFDerivAt.comp_hasDerivAt (x μ) h1
  rw [Function.update_eq_self] at h3
  have h4 : HasDerivAt (fun s => f (Function.update x μ s)) (fderiv ℝ f x (Pi.single μ 1)) (x μ) := h3
  unfold pd; rw [h4.deriv]; exact h4

lemma pd_eq_fderiv {f : Pt → ℝ} {x : Pt} (μ : Fin 4) (hf : DifferentiableAt ℝ f x) :
    pd μ f x = fderiv ℝ f x (Pi.single μ 1) := by
  have h1 : HasDerivAt (Function.update x μ) (Pi.single μ (1 : ℝ)) (x μ) := hasDerivAt_update x μ (x μ)
  have h2 : DifferentiableAt ℝ f (Function.update x μ (x μ)) := by
    rw [Function.update_eq_self]; exact hf
  have h3 := h2.hasFDerivAt.comp_hasDerivAt (x μ) h1
  rw [Function.update_eq_self] at h3
  have h4 : HasDerivAt (fun s => f (Function.update x μ s)) (fderiv ℝ f x (Pi.single μ 1)) (x μ) := h3
  unfold pd; exact h4.deriv

lemma fderiv_apply_sum {f : Pt → ℝ} {x : Pt} (hf : DifferentiableAt ℝ f x) (v : Pt) :
    fderiv ℝ f x v = ∑ μ, v μ * pd μ f x := by
  conv_lhs => rw [← Finset.univ_sum_single v]
  rw [map_sum]
  refine Finset.sum_congr rfl (fun μ _ => ?_)
  rw [pd_eq_fderiv μ hf,
    show (Pi.single μ (v μ) : Pt) = v μ • (Pi.single μ (1 : ℝ) : Pt) by
      ext j; simp [Pi.single_apply], map_smul, smul_eq_mul]

theorem clause1 : ∀ (g : Metric) (Ω : Pt → ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      ∀ (x : Pt) (i j k : Fin 4),
        Gam (conf Ω g) x i j k = Gam g x i j k +
          ((if i = k then pd j Ω x else 0) + (if i = j then pd k Ω x else 0)
            - g x j k * ∑ l, (g x)⁻¹ i l * pd l Ω x) / Ω x := by
  intro g Ω hg hdet hΩ hpos x i j k
  have hgd : ∀ l k, DifferentiableAt ℝ (fun y => g y l k) x :=
    fun l k => (hg l k).differentiable one_ne_zero x
  have hΩd : DifferentiableAt ℝ Ω x := hΩ.differentiable one_ne_zero x
  have hO : Ω x ≠ 0 := (hpos x).ne'
  have hpd : ∀ μ l k, pd μ (fun y => conf Ω g y l k) x =
      2 * Ω x * pd μ Ω x * g x l k + Ω x ^ 2 * pd μ (fun y => g y l k) x := by
    intro μ l k
    have h' : HasDerivAt (fun s => (fun y => conf Ω g y l k) (Function.update x μ s))
        (2 * Ω x * pd μ Ω x * g x l k + Ω x ^ 2 * pd μ (fun y => g y l k) x) (x μ) := by
      have := ((pd_hasDerivAt μ hΩd).pow 2).mul (pd_hasDerivAt μ (hgd l k))
      convert this using 1
      · funext s; simp [conf]
      · simp only [Function.update_eq_self, Pi.pow_apply]; push_cast; ring
    exact h'.deriv
  have hunit : IsUnit (g x).det := isUnit_iff_ne_zero.mpr (hdet x)
  have hinv : (conf Ω g x)⁻¹ = (Ω x ^ 2)⁻¹ • (g x)⁻¹ := by
    apply Matrix.inv_eq_left_inv
    simp only [conf, Matrix.smul_mul, Matrix.mul_smul, smul_smul, Matrix.nonsing_inv_mul _ hunit]
    rw [mul_inv_cancel₀ (pow_ne_zero 2 hO), one_smul]
  have hQM : ∀ i k, ∑ l, (g x)⁻¹ i l * g x l k = if i = k then 1 else 0 := by
    intro i k
    rw [← Matrix.mul_apply, Matrix.nonsing_inv_mul _ hunit, Matrix.one_apply]
  have hk : (if i = k then pd j Ω x else 0) = pd j Ω x * ∑ l, (g x)⁻¹ i l * g x l k := by
    rw [hQM]; split_ifs <;> simp
  have hj : (if i = j then pd k Ω x else 0) = pd k Ω x * ∑ l, (g x)⁻¹ i l * g x l j := by
    rw [hQM]; split_ifs <;> simp
  rw [hk, hj]
  unfold Gam
  rw [hinv]
  simp only [Matrix.smul_apply, smul_eq_mul, hpd]
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_sub_distrib, Finset.sum_div, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun l _ => ?_)
  field_simp
  ring


theorem clause2 : ∀ (g : Metric) (Ω : Pt → ℝ) (γ : ℝ → Pt) (φ : ℝ → ℝ) (I J : Set ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      IsOpen I → IsOpen J → Set.MapsTo φ I J →
      (∀ l ∈ J, GeodAt g γ l ∧ NullAt g γ l) →
      (∀ s ∈ I, HasDerivAt φ (1 / Ω (γ (φ s)) ^ 2) s) →
      ∀ s ∈ I, GeodAt (conf Ω g) (γ ∘ φ) s ∧ NullAt (conf Ω g) (γ ∘ φ) s ∧
        covel (conf Ω g) (γ ∘ φ) s = covel g γ (φ s) := by
  intro g Ω γ φ I J hg hdet hΩ hpos hI hJ hmaps hγ hφ s hs
  have hΩd : ∀ x, DifferentiableAt ℝ Ω x := fun x => hΩ.differentiable one_ne_zero x
  have hl : φ s ∈ J := hmaps hs
  have hvel : ∀ s' ∈ I, vel (γ ∘ φ) s' = fun i => vel γ (φ s') i * (1 / Ω (γ (φ s')) ^ 2) := by
    intro s' hs'
    funext i
    have h1 := (((hγ (φ s') (hmaps hs')).1 i).1).hasDerivAt
    have h2 := h1.comp s' (hφ s' hs')
    exact h2.deriv
  have hvs := hvel s hs
  have hγl := hγ (φ s) hl
  have hO : Ω (γ (φ s)) ≠ 0 := (hpos _).ne'
  refine ⟨fun i => ⟨?_, ?_⟩, ?_, ?_⟩
  · exact (((hγl.1 i).1).hasDerivAt.comp s (hφ s hs)).differentiableAt
  · have hvd : HasDerivAt (fun s' => vel γ (φ s') i)
        (-(∑ b, ∑ c, Gam g (γ (φ s)) i b c * vel γ (φ s) b * vel γ (φ s) c) *
          (1 / Ω (γ (φ s)) ^ 2)) s :=
      (hγl.1 i).2.comp s (hφ s hs)
    have hγpi : HasDerivAt γ (vel γ (φ s)) (φ s) :=
      hasDerivAt_pi.2 (fun j => ((hγl.1 j).1).hasDerivAt)
    have hΩγ : HasDerivAt (fun s' => Ω (γ (φ s')))
        (fderiv ℝ Ω (γ (φ s)) (vel γ (φ s)) * (1 / Ω (γ (φ s)) ^ 2)) s :=
      ((hΩd _).hasFDerivAt.comp_hasDerivAt (φ s) hγpi).comp s (hφ s hs)
    have hw := (hasDerivAt_const s (1:ℝ)).div (hΩγ.pow 2) (pow_ne_zero 2 hO)
    have hprod := hvd.mul hw
    have hev : (fun s' => vel (γ ∘ φ) s' i) =ᶠ[nhds s]
        (fun s' => vel γ (φ s') i * (1 / Ω (γ (φ s')) ^ 2)) := by
      filter_upwards [hI.mem_nhds hs] with s' hs'
      rw [hvel s' hs']
    have hprod' : HasDerivAt (fun s' => vel γ (φ s') i * (1 / Ω (γ (φ s')) ^ 2)) _ s := hprod
    refine (hprod'.congr_of_eventuallyEq hev).congr_deriv ?_
    rw [hvs, fderiv_apply_sum (hΩd _)]
    simp only [Function.comp_apply, clause1 g Ω hg hdet hΩ hpos]
    have hn := hγl.2.2
    linear_combination (norm := skip)
      (-(∑ l, (g (γ (φ s)))⁻¹ i l * pd l Ω (γ (φ s))) / Ω (γ (φ s)) ^ 5) * hn
    fin_cases i <;> simp only [Fin.sum_univ_four] <;> simp <;> field_simp <;> ring
  · unfold NullAt
    rw [hvs]
    refine ⟨fun h => hγl.2.1 ?_, ?_⟩
    · funext j
      have := congrFun h j
      simp only [Pi.zero_apply, mul_eq_zero, one_div, inv_eq_zero, pow_eq_zero_iff, ne_eq,
        OfNat.ofNat_ne_zero, not_false_eq_true] at this
      rcases this with h' | h'
      · simpa using h'
      · exact absurd h' hO
    · have hn := hγl.2.2
      simp only [conf, Function.comp_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_four] at hn ⊢
      linear_combination (Ω (γ (φ s)) ^ 2 * (1 / Ω (γ (φ s)) ^ 2) * (1 / Ω (γ (φ s)) ^ 2)) * hn
  · funext i
    simp only [covel, conf, Function.comp_apply, Matrix.smul_apply, smul_eq_mul, hvs]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    field_simp

theorem clause3 : ∀ (a A ρ₁ p₁ ρ₂ p₂ : ℝ → ℝ),
      (∀ t, 0 < a t) → Differentiable ℝ a → Differentiable ℝ ρ₁ → Differentiable ℝ ρ₂ →
      (∀ t, deriv ρ₁ t + 3 * (deriv a t / a t) * (ρ₁ t + p₁ t) = 0) →
      (∀ t, deriv ρ₂ t + 3 * (deriv a t / a t) * (ρ₂ t + p₂ t) = 0) →
      (∀ t, -ρ₁ t + 3 * p₁ t = A t) → (∀ t, -ρ₂ t + 3 * p₂ t = A t) →
      ∃ C : ℝ, ∀ t, ρ₁ t - ρ₂ t = C / a t ^ 4 ∧ p₁ t - p₂ t = C / (3 * a t ^ 4) := by
  intro a A ρ₁ p₁ ρ₂ p₂ ha hda hd1 hd2 hc1 hc2 ht1 ht2
  set E : ℝ → ℝ := fun t => a t ^ 4 * (ρ₁ t - ρ₂ t) with hE
  have hEd : ∀ t, HasDerivAt E 0 t := by
    intro t
    have h1 : HasDerivAt E (4 * a t ^ 3 * deriv a t * (ρ₁ t - ρ₂ t) + a t ^ 4 * (deriv ρ₁ t - deriv ρ₂ t)) t := by
      have ha' := (hda t).hasDerivAt
      have hr := ((hd1 t).hasDerivAt).sub ((hd2 t).hasDerivAt)
      have := (ha'.pow 4).mul hr
      convert this using 1
      try (push_cast; ring)
    convert h1 using 1
    have e1 := hc1 t; have e2 := hc2 t; have f1 := ht1 t; have f2 := ht2 t
    have hat := (ha t).ne'
    have hp : p₁ t - p₂ t = (ρ₁ t - ρ₂ t) / 3 := by linarith
    have hdiff : deriv ρ₁ t - deriv ρ₂ t = -4 * (deriv a t / a t) * (ρ₁ t - ρ₂ t) := by
      have : deriv ρ₁ t - deriv ρ₂ t = -3 * (deriv a t / a t) * ((ρ₁ t - ρ₂ t) + (p₁ t - p₂ t)) := by
        linarith
      rw [this, hp]; ring
    rw [hdiff]; field_simp; ring
  have hEdiff : Differentiable ℝ E := fun t => (hEd t).differentiableAt
  have hconst : ∀ t, E t = E 0 := fun t =>
    is_const_of_deriv_eq_zero hEdiff (fun s => (hEd s).deriv) t 0
  refine ⟨E 0, fun t => ?_⟩
  have hat := (ha t).ne'
  have hp : p₁ t - p₂ t = (ρ₁ t - ρ₂ t) / 3 := by have f1 := ht1 t; have f2 := ht2 t; linarith
  have key : ρ₁ t - ρ₂ t = E 0 / a t ^ 4 := by
    rw [← hconst t]; simp only [hE]; field_simp
  refine ⟨key, ?_⟩
  rw [hp, key]; field_simp

theorem clause4 : ∀ F : (ℝ → ℝ) → ℝ → ℝ,
      (∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t s, F a t = F a s) →
      (∀ a b : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ContDiff ℝ ∞ b → (∀ t, 0 < b t) →
        ∀ t, a =ᶠ[nhds t] b → F a t = F b t) →
      ∀ r : ℝ → ℝ, ContDiff ℝ ∞ r → (∀ t, 0 < r t) → (∀ t, F r t = 0) →
      ∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t, F a t = 0 := by
  intro F hconst hloc r hr hrpos hr0 a ha hapos t
  set χ : ℝ → ℝ := fun s => 1 - Real.smoothTransition (s - t - 1) with hχ
  have hχs : ContDiff ℝ ∞ χ := by
    have : ContDiff ℝ ∞ (fun s : ℝ => Real.smoothTransition (s - t - 1)) :=
      Real.smoothTransition.contDiff.comp ((contDiff_id.sub contDiff_const).sub contDiff_const)
    exact contDiff_const.sub this
  set b : ℝ → ℝ := fun s => χ s * a s + (1 - χ s) * r s with hb
  have hbs : ContDiff ℝ ∞ b := (hχs.mul ha).add ((contDiff_const.sub hχs).mul hr)
  have hbpos : ∀ s, 0 < b s := by
    intro s
    have h0 := Real.smoothTransition.nonneg (s - t - 1)
    have h1 := Real.smoothTransition.le_one (s - t - 1)
    have := hapos s; have := hrpos s
    simp only [hb, hχ]
    rcases le_total (a s) (r s) with h | h <;> nlinarith
  have hab : a =ᶠ[nhds t] b := by
    have : Set.Iio (t + 1) ∈ nhds t := Iio_mem_nhds (by linarith)
    filter_upwards [this] with s hs
    have : Real.smoothTransition (s - t - 1) = 0 :=
      Real.smoothTransition.zero_of_nonpos (by simp at hs; linarith)
    simp [hb, hχ, this]
  have hbr : b =ᶠ[nhds (t + 3)] r := by
    have : Set.Ioi (t + 2) ∈ nhds (t + 3) := Ioi_mem_nhds (by linarith)
    filter_upwards [this] with s hs
    have : Real.smoothTransition (s - t - 1) = 1 :=
      Real.smoothTransition.one_of_one_le (by simp at hs; linarith)
    simp [hb, hχ, this]
  rw [hloc a b ha hapos hbs hbpos t hab, hconst b hbs hbpos t (t + 3),
    hloc b r hbs hbpos hr hrpos (t + 3) hbr, hr0]

/-- **Kernels of the conformal transfer of the Hadamard condition and of the identification of the
conformal-vacuum stress tensor.**

(1) Christoffel symbols of `Ω² g`: for a `C¹` metric field with invertible matrix at every point (no
symmetry or signature assumed) and a `C¹` positive `Ω`,
`Γ̂^i_{jk} = Γ^i_{jk} + (δ^i_k ∂_jΩ + δ^i_j ∂_kΩ - g_{jk} g^{il} ∂_lΩ) / Ω`.

(2) Conformal invariance of null bicharacteristic strips: if `γ` is an affinely parametrised null
geodesic of `g` on an open parameter set `J`, and `φ` maps an open set `I` into `J` with
`φ' = Ω⁻²∘γ∘φ` on `I`, then on `I` the curve `γ ∘ φ` is an affinely parametrised null geodesic of
`Ω² g`, and its cotangent covector `ĝ_ab d(γ∘φ)^b/ds` at `s` equals the cotangent covector
`g_ab dγ^b/dl` of `γ` at `l = φ s`.

(3) Friedmann–Robertson–Walker uniqueness: two pairs `(ρ₁, p₁)`, `(ρ₂, p₂)` obeying the same
continuity equation `ρ' + 3 (a'/a) (ρ + p) = 0` and having the same trace `-ρ + 3p = A` differ by
radiation: `ρ₁ - ρ₂ = C / a⁴`, `p₁ - p₂ = C / (3 a⁴)` for one constant `C`.

(4) Locality rigidity: a functional `F` of smooth positive scale factors that is constant in time for
every scale factor, depends at time `t` only on the germ of the scale factor at `t`, and vanishes
identically on one reference scale factor `r`, vanishes identically on every scale factor. -/
theorem conformal_wavefront_transfer :
    (∀ (g : Metric) (Ω : Pt → ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      ∀ (x : Pt) (i j k : Fin 4),
        Gam (conf Ω g) x i j k = Gam g x i j k +
          ((if i = k then pd j Ω x else 0) + (if i = j then pd k Ω x else 0)
            - g x j k * ∑ l, (g x)⁻¹ i l * pd l Ω x) / Ω x) ∧
    (∀ (g : Metric) (Ω : Pt → ℝ) (γ : ℝ → Pt) (φ : ℝ → ℝ) (I J : Set ℝ),
      (∀ i j : Fin 4, ContDiff ℝ 1 (fun x => g x i j)) → (∀ x, (g x).det ≠ 0) →
      ContDiff ℝ 1 Ω → (∀ x, 0 < Ω x) →
      IsOpen I → IsOpen J → Set.MapsTo φ I J →
      (∀ l ∈ J, GeodAt g γ l ∧ NullAt g γ l) →
      (∀ s ∈ I, HasDerivAt φ (1 / Ω (γ (φ s)) ^ 2) s) →
      ∀ s ∈ I, GeodAt (conf Ω g) (γ ∘ φ) s ∧ NullAt (conf Ω g) (γ ∘ φ) s ∧
        covel (conf Ω g) (γ ∘ φ) s = covel g γ (φ s)) ∧
    (∀ (a A ρ₁ p₁ ρ₂ p₂ : ℝ → ℝ),
      (∀ t, 0 < a t) → Differentiable ℝ a → Differentiable ℝ ρ₁ → Differentiable ℝ ρ₂ →
      (∀ t, deriv ρ₁ t + 3 * (deriv a t / a t) * (ρ₁ t + p₁ t) = 0) →
      (∀ t, deriv ρ₂ t + 3 * (deriv a t / a t) * (ρ₂ t + p₂ t) = 0) →
      (∀ t, -ρ₁ t + 3 * p₁ t = A t) → (∀ t, -ρ₂ t + 3 * p₂ t = A t) →
      ∃ C : ℝ, ∀ t, ρ₁ t - ρ₂ t = C / a t ^ 4 ∧ p₁ t - p₂ t = C / (3 * a t ^ 4)) ∧
    (∀ F : (ℝ → ℝ) → ℝ → ℝ,
      (∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t s, F a t = F a s) →
      (∀ a b : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ContDiff ℝ ∞ b → (∀ t, 0 < b t) →
        ∀ t, a =ᶠ[nhds t] b → F a t = F b t) →
      ∀ r : ℝ → ℝ, ContDiff ℝ ∞ r → (∀ t, 0 < r t) → (∀ t, F r t = 0) →
      ∀ a : ℝ → ℝ, ContDiff ℝ ∞ a → (∀ t, 0 < a t) → ∀ t, F a t = 0) := by
  exact ⟨clause1, clause2, clause3, clause4⟩

end ConformalTransfer
```
