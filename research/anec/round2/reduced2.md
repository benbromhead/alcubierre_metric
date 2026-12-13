# reduced2.md — rung M3 at second order on general backgrounds (task #95, lane RO2)

STATUS: Lean root `MasterConjecture.ro_second_order_rung` (slug `anec-reduced-order-second`): statement audited SOUND by RefC (board #383) for sha256 1e5e10a3…ad7e (Appendix A); locked with that hash; `proof_submit_lemma` accepted, stage proved, axioms [propext, Classical.choice, Quot.sound], solution sha256 27ca7b66…8172; `proof_verify` plain id 59: **accepted, exit_code 0** (kernels nanoda, lean-default). Independent final-source re-check by RefC (board #395, audit-C.md §9): PASS; `proof_verify --mode paranoid` id 61: **accepted, exit_code 0** (nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron). Non-Lean sections §0-§5, §8 audited by RefC (board #428): PASS, no failing line. The open fourth-order question of §8 is lane RO3 (task #102, reduced3.md). Tags as in decisions item 2.

## 0. Verdict
1. **β = 0 (pure ⁽¹⁾H, i.e. the R² part of the anomaly): PROVED exactly, on every metric, at every order (FORMAL clause 3).** Let G = S, S = S_cl + T^Q[α, 0; g], S_cl,kk ≥ 0 along a complete null geodesic Γ that carries a regular expansion θ (θ′ ≤ −θ²/2 − R_kk; an achronal complete null geodesic carries one: round-1 bridge, hand-verified, not formal). If the effective coupling f = 1 − (α/3)R is positive along Γ, then θ ≡ 0, S_kk ≡ 0, S_cl,kk ≡ 0, R is constant along Γ (α ≠ 0) and the ANEC integral is 0. No expansion in ħ, no conformal flatness, no decay hypothesis. In a reduced-order family f = 1 − ε(α/3)R > 0 as soon as R is bounded on the line, so MC[T_anom α 0, A_ro] holds (with equality) at second and at every higher order. Consistency: ¬MC[T_anom α 0, A_true] is FORMAL (Master, `anec-m2-ads3`), so every such violator has f ≤ 0 somewhere on its line.
2. **β ≠ 0, conformally flat families (T_anom proper): PROVED through second order (FORMAL identity clauses 1-2 and kernel clause 4; one hand step: the family ↦ Taylor data, §4).** In the saturated case the second-order coefficient of the ANEC integrand on Γ₀ is κ₂ = ν₂ − (α/3)R₁″ with ν₂ ≥ 0 (classical part) and R₁ the first-order curvature scalar along Γ₀; so A₂ = ∫ν₂ − (α/3)[R₁′]₋^₊ ≥ 0 whenever R₁ is bounded on Γ₀. The quantum term is again a pure boundary term: nothing negative appears at second order. Since achronality is automatic for conformally flat metrics and the exact integral is A(ε) = −2∫(∂_sψ_ε)² ds ≤ 0 (§3), A₂ = 0 and the first-order conformal factor is constant on Γ₀.
3. **Local model on a background that is not conformally flat, β ≠ 0 (not T_anom; ⁽³⁾H is not conserved there): general formula only.** κ₁ = ν₁ − (α/3)R₀″; where ν₁ = 0: κ₂ ≥ −(α/3)R₁″ + [(α/3 + 2β/3)R₀ − 2βμ₀]κ₁ (μ₀ the null Ricci eigenvalue; FORMAL clause 4 with p₁ = 2μ₀κ₁). Then A₂ ≥ −(α/3)[R₁′] + (α/9)(α + 2β)∫R₀′² − (2αβ/3)∫μ₀′R₀′, sign-indefinite when R₀ varies along Γ₀. INFERENCE: this is a statement about a non-conserved model tensor and decides nothing physical. For β = 0 (conserved on every metric) the sum is A₂ ≥ (α²/9)∫R₀′² ≥ 0, and with B₁ = (α/3)R₀′ the inclusive quantity of the conjugate-point criterion is ∫(κ₂ + B₁²/2) ≥ (α²/6)∫R₀′²: if R₀ varies along Γ₀ the second-order ANEC coefficient is positive and, by the Lean kernel `second-order-conjugate-criterion` (n = 2; needs R₀ bounded), Γ_ε carries no regular expansion for small ε, so it is not achronal. This is the perturbative shadow of item 1 (exact: a regular θ forces R constant on the line).
4. **Backgrounds with null lines (§2).** Vacuum and pp-wave backgrounds: T^Q[g₀] ≡ 0 identically (VERIFIED sympy for every pp-wave profile; THEOREM Coley–Gibbons–Hervik–Pope 0803.2438 abstract for every conserved local tensor on vacuum pp-waves), so g_ε = g₀ solves the semiclassical equation for every ε and the ANEC integral on the wave-vector lines is exactly 0 at every order; these lines are achronal for a reason that survives every perturbation keeping du null. Conformally flat classical NEC backgrounds: R₀ is constant and Ric₀(k) ∝ k on every complete null geodesic (RefA's lemma, audited PASS by RefB #358), so T^Q[g₀]_kk ≡ 0 pointwise and item 2 applies with κ₁ = ν₁.
5. **Where a sign can first appear (VERIFIED sympy on an explicit family, not a theorem).** Third order: κ₃ = ν₃ − (α/3)[R″]₂ − β Σ_A (R⁽¹⁾_kA)² + c₀κ₂ + c₁κ₁: the first non-derivative quantum term is −β|Ric⁽¹⁾(k)_⊥|², negative for β > 0, and it is cancelled by ν₃ ≥ 0 in any bounded conformally flat family (A₃ = 0 because A(ε) = −2ε⁴∫(∂_sψ₂)² + …). Fourth order, conformally flat: A₄ = −(α²/18)∫R₁′² ≤ 0, so MC at fourth order ⇔ R₁ constant on Γ₀. For β = 0 item 1 forces that; for plane-symmetric families any β also (§5, hand computation, INFERENCE); for β ≠ 0 without symmetry it is OPEN (successor question, §8).

## 1. Setup: what "second order under reduction of order" means here
- Data: ε ≥ 0 small (ε ∝ ħ); spacetimes g_ε of the chart class, C² in ε; classical stress tensors S_cl,ε with S_cl,ε(n,n) ≥ 0 on g_ε-null vectors; affinely parametrised complete null geodesics Γ_ε of g_ε; field equation G[g_ε] = S_cl,ε + εT^Q[g_ε] exactly (C = 0 in the kernel) or truncated at second order, G[g_ε] = S_cl,ε + εT^Q[g₀] + ε²(DT^Q[g₀]·g₁) (then G − εT^Q[g_ε] = S_cl,ε + O(ε³): C > 0). The classical matter response is not specified beyond NEC: any NEC tensor, as in T_anom; this is the weakest hypothesis, so a proof under it covers every matter model.
- ε = 0: (g₀, S_cl,0) is a classical NEC solution and Γ₀ a complete achronal null geodesic, so S_cl,0,kk = 0 = R_kk on Γ₀ (rigidity) and Ric₀(k) = μ₀k (FORMAL, `anec-reduced-order-general` clause 1).
- Quantities along Γ_ε(l): κ = S_kk = R_kk, ν = S_cl,kk ≥ 0, r = R∘Γ_ε, r2 = ∂_l²r, p = |Ric k|²_g, c = (α/3 + 2β/3)R. Identity (FORMAL clause 2 with α, β → εα, εβ): (1 − εc)κ = ν − ε(α/3)r2 − εβp.
- Frame form (VERIFIED §7 V1d): with a null n, g(k,n) = −1, and unit e_A ⊥ k, n: |Ric k|² = −2R_kk R_kn + Σ_A R_kA², so (1 − ε[(α/3)R + β(2R_kn + (2/3)R)])R_kk = ν − ε(α/3)R″ − εβ Σ_A R_kA². On flat FRW the bracket is 1 − (α/3)R − 2βH², RefB's F_eff, and R_kA = 0: this is the general-metric form of RefB's identity T = −2VF − Ft″.
- "ANEC through order ε²": A(ε) = εA₁ + ε²A₂ + o(ε²) with A_j = ∫κ_j dl, κ_j the pointwise Taylor coefficients. Interchanging ∫ and the ε-expansion is a uniformity hypothesis on the family along the non-compact line; it is part of the definition of a perturbative family here, not proved (same limit as reduced.md §7.1).

## 2. Classical NEC backgrounds that have null lines
- THEOREM Galloway math/9909158 Thm 4.1 (fetched): a null geodesically complete spacetime obeying the null energy condition and containing a null line η has η inside a smooth closed achronal totally geodesic null hypersurface S (B ≡ 0: θ = σ = 0 on S). Remark 4.2 there: S = ∂I⁺(η) = ∂I⁻(η); completeness is needed only for the generators of ∂I^±(η). The paper lists Minkowski, de Sitter, anti-de Sitter and plane waves as illustrations. All generators of S are again null lines, so null lines of such backgrounds come in hypersurface families.
- Minkowski: T^Q = 0. A bounded conformally flat first-order perturbation with NEC matter has Hess ψ₁(n,n) ≥ 0 on the null cone, hence ψ₁ constant on every null line, hence constant (hand argument): the family is trivial; non-conformally-flat perturbations of Minkowski are rung M5 (lanes PERT).
- pp-waves ds² = −2du dv + H(u,x)du² + dx²: R = 0, Ric = −½Δ_⊥H du² (NEC ⇔ Δ_⊥H ≤ 0), H1 = H3 = 0 for every H (VERIFIED V3). The lines u, x = const are complete, and achronal because du is null: every timelike vector has du ≠ 0, so u is strictly monotone on timelike curves. No quantum back-reaction at any order in the local model; for the true vacuum polarisation on vacuum pp-waves the same holds by universality (0803.2438).
- Conformally flat static example ψ₀ = 1 + κ(x² + y²)/2 (warped ℝ^{1,1} × S²): R₀ = 12κ − 6κ²r², T^Q_uu = T^Q_vv = T^Q_vA = 0, T^Q_uv = 4κ²(3α + β) at r = 0 (VERIFIED V2): T^Q[g₀] ≠ 0 but vanishes on (k,k) along the central null lines. N₀(n,n) = 2κ|n_⊥|²/ψ₀ vanishes on ∂_u, ∂_v at every point, so first-order NEC forces ∂_v²ψ₁ ≥ 0 everywhere and a bounded ψ₁ is v-independent: the family stays translation invariant along Γ₀ and A(ε) = 0 (hand argument).
- de Sitter and anti-de Sitter patches ψ₀ = 1 + (b/2)x·x: T^Q[g₀] ∝ g₀ (renormalised Λ), the lines through the origin stay complete with ψ constant; closed de Sitter is outside the ℝ⁴ chart (reduced.md §0 item 5).
- Correction to the spec: generators of the bifurcate horizon of the maximally extended Schwarzschild solution ARE complete (affine parameter = Kruskal V ∈ ℝ) and achronal; only horizons formed in collapse have incomplete generators. Not conformally flat, vacuum: T^Q[g₀] = 0 in the local model; the true ⟨T_kk⟩ there is the subject of Wall's theorem (proofmap.md T1-T2), not of this model.

## 3. Conformally flat geometry used (VERIFIED §7 V1; chart g = ψ⁻²η, η = −2du dv + dx²)
- Ric = 2Hess_ηψ/ψ + (□ψ/ψ − 3|∂ψ|²/ψ²)η, R = 6ψ□ψ − 12|∂ψ|²; along the line Γ₀ = {u = 0, x = 0}, K = ψ²∂_v is affine, R_KK = 2ψ³ψ_vv, Hess R(K,K) = ψ²∂_v(ψ²∂_vR), Σ_A R_KA² = 4ψ⁴|∇_⊥ψ_v|², 2R_Kn + (2/3)R = 2ψΔ_⊥ψ − 2|∇_⊥ψ|² + 4ψ_uψ_v.
- Hence ∫R_KK dl = 2∫ψψ_vv dv = −2∫ψ_v² dv when ψ_v → 0 at both ends: the exact ANEC integral of any conformally flat solution on a complete null line is ≤ 0, and MC there is the rigidity statement "ψ constant on the line" (round-1 conformal-rigidity kernel).
- Straight null lines are null pregeodesics of every ψ⁻²η and are achronal in any chart domain (Master's `achronal_conf` mechanism), so in T_anom the achronality hypothesis of the question is automatic and the family Γ_ε can be taken to be Γ₀.

## 4. Second order (item 2): proof
Taylor data along Γ₀ (hand step): κ = εκ₁ + ε²κ₂ + o(ε²) (κ₀ = 0), r2 = d₀ + εd₁ + o(ε) with d₀ = R₀″, d₁ = R₁″, c → c₀ = (α/3 + 2β/3)R₀, p = |Ric k|² = −2κR_kn + Σ_A R_kA² = ε·2μ₀κ₁ + o(ε) because R⁽⁰⁾_kA = 0 and R⁽⁰⁾_kn = −μ₀.
1. FORMAL (clause 4a): κ₁ + (α/3)R₀″ = lim ν/ε ≥ 0. On a conformally flat background R₀″ = 0 (item 4 of §0), so κ₁ = ν₁ ≥ 0 and A₁ = ∫ν₁ ≥ 0; in general A₁ = ∫ν₁ − (α/3)[R₀′] (reduced.md §7.1).
2. Saturated case A₁ = 0: ν₁ is continuous, ≥ 0, with zero integral, so ν₁ ≡ 0 and κ₁ = −(α/3)R₀″ (= 0 when R₀ is constant on Γ₀).
3. FORMAL (clause 4b): then κ₂ + (α/3)R₁″ − c₀κ₁ + βp₁ = lim ν/ε² ≥ 0.
4. FORMAL (clause 4c): if κ₁ ≡ 0, R₀″ ≡ 0 and R₁ is bounded with integrable R₁″, then A₂ = ∫κ₂ ≥ 0. ∎
What is used and not proved in Lean: existence of the pointwise expansions (C² dependence on ε), R⁽⁰⁾_kA = 0 (FORMAL elsewhere), boundedness of R₁ on Γ₀, ∫ of the expansion = expansion of ∫.

## 5. Item 1 (β = 0): proof, and the plane-symmetric check
- Proof (FORMAL, `r2_rigidity`). Identity (2) with β = 0: fκ = ν + f″, f = 1 − (α/3)R∘Γ. Put z = f′/f + θ. Then z′ ≤ f″/f − (f′/f)² − θ²/2 − κ = −(f′/f)² − θ²/2 − ν/f ≤ −z²/3, using (a + b)² ≤ 3(a² + b²/2). A differentiable z on ℝ with z′ ≤ −z²/3 vanishes identically (round-1 kernel `riccati_rigidity`, n = 3, q = 0); then z′ = 0 forces f′ = 0, θ = 0, ν = 0, hence f″ = 0 and κ = 0. This is RefB's flat-FRW argument (board #308, there with β ≥ 0) on an arbitrary metric, where the β-term no longer has RefB's structure: for β ≠ 0 the coupling becomes f − β(2R_kn + (2/3)R), which is not tied to θ, and −βΣR_kA² is a new source.
- Plane-symmetric families ψ(u,v), any β (hand, INFERENCE): R_kA = 0 and 2R_kn + (2/3)R = 4ψ_uψ_v, so on Γ₀ the identity is (f − 4εβψ_uψ_v)κ = ν + f″. With y = 1/ψ (κ = −2y″/y) and bounded Taylor coefficients: y₂ = (α/6)R₁, y₃ = (α/6)(R₂ + c̄R₁), and the order-ε⁴ equation reads −2y₄″ = ν₄ + (α²/6)R₁′² + (second derivative of a bounded function), so a bounded y₄ needs ν₄ + (α²/6)R₁′² ≡ 0: R₁ constant on Γ₀, back to saturation. My first reading of the hierarchy suggested a fourth-order violation A₄ = −(α²/18)∫R₁′² < 0 on backgrounds ψ₀ = 1 + w₁uv + ½u²z(v), z‴ ≠ 0; this computation kills it in plane symmetry (dead end, §8).

## 6. What the Lean theorem states (Appendix A; chart ℝ⁴, 8πG = 1; prelude = lines 1-222 of the locked Challenge of `anec-master-conjecture`, verbatim)
`def ricSqV g x v := Σ_c Σ_e g⁻¹_ce (Σ_i R_ic v_i)(Σ_j R_ej v_j)`. Root `MasterConjecture.ro_second_order_rung`:
1. ∀ α β g x v, g(v,v) = 0 ⇒ T^Q(v,v) = −(α/3)(Hess R(v,v) − R·Ric(v,v)) − β(ricSqV − (2/3)R·Ric(v,v)). No hypothesis on g.
2. IsSpacetime g, FieldEq g S, S = S_cl + T^Q[α,β;g] pointwise, Γ complete null geodesic ⇒ R∘Γ twice differentiable and (1 − (α/3 + 2β/3)R)·S_kk = S_cl,kk − (α/3)(R∘Γ)″ − β·ricSqV along Γ.
3. β = 0, S_cl,kk ≥ 0 along Γ, 0 < 1 − (α/3)R along Γ, θ differentiable with θ′ ≤ −θ²/2 − R_kk ⇒ θ ≡ 0, S_kk ≡ 0, S_cl,kk ≡ 0, α(R∘Γ)′ ≡ 0, anec S Γ = 0. 3′. The same conclusion anec = 0 for S ∈ T_anom α 0 g.
4. The one-dimensional second-order kernel of §4 (functions κ, ν, r2, p, c of (ε, l); limits as ε → 0⁺ in `nhdsWithin 0 (Ioi 0)`).
- Certifies: the pointwise identity for the model tensor on every metric; the exact rigidity for β = 0 under positive effective coupling; the Taylor-coefficient inequalities and the vanishing of the boundary term for bounded R₁.
- RefC's mandatory wording (board #383): (a) clauses 3/3′ take the regular expansion θ and the positivity of 1 − (α/3)R along Γ as HYPOTHESES; the bridge "complete achronal null geodesic ⇒ such θ exists" is not formalised (same status as Master's clause 7c). (b) Clause 4 is an abstract asymptotic kernel: existence of the one-parameter family, of the pointwise expansions, and the identification of ∫κ₂ with the second-order ANEC coefficient (geodesic and affine parameter vary with ε; limit and integral are not exchanged) are INFERENCE. (c) Clauses 1-2 are about the local tensor T^Q on an arbitrary metric, not a quantum stress tensor off conformal flatness (decision 7). (d) Nothing is claimed for β ≠ 0 beyond the identity (2) and the kernel (4).
- Does NOT certify: that T^Q is the stress tensor of a quantum state (model definition; outside conformally flat metrics it is not, and for β ≠ 0 it is not even conserved there); the bridge "complete achronal null geodesic ⇒ regular θ" (hypothesis of 3, as in Master's clause 7); that a given family has the Taylor data of clause 4 (hand step §4); the uniformity that turns coefficients of the integrand into coefficients of the integral; anything at third or higher order for β ≠ 0; RefA's lemma R₀″ = 0 (hand proof, audited by RefB).
- Non-vacuity (compiled `example`s, scratch, with RO's Main.lean in front): clause 3's hypotheses hold for Minkowski (`frw 1`, S = S_cl = 0, Γ = (l,l,0,0), θ = 0, α = 1); contrapositive form (S_kk ≠ 0 somewhere ⇒ f ≤ 0 somewhere) compiles from `r2_rigidity`. Clause 4 is satisfied non-trivially by the explicit family of V5.
- Lean log: `lean_check` rel_path `src/Scratch_r2_anec-reduced-order-second.lean`: Challenge 0 errors, 1 sorry, 5.1 s (sha256 1e5e10a38edd43d6e46f5dfa77194ac5fefa9f1e191dbbe7f95d8cf066a3ad7e); full source 891 lines, 0 errors, 0 sorry, 0 warnings, 46 s, `#print axioms` → [propext, Classical.choice, Quot.sound]. `proof_propose_challenge` draft d-0c69e028; `proof_create_project` challenge_sha256 1e5e10a3…ad7e; `proof_submit_lemma` accepted (885 lines = the scratch source without its `#print axioms` line), stage proved; `proof_verify` plain id 59: **accepted, exit_code 0** (kernels nanoda, lean-default). Proof source: `proof_status --project-id anec-reduced-order-second --file src/Main.lean`. Imported verbatim from the verified `anec-reduced-order-general` Main.lean: `riccati_rigidity`, `along_ric_eq`, `frame_det`, `scal_contDiff`, `hasDerivAt_comp_curve`, `hasDerivAt_dd`, `integral_dd_zero` and their helpers. A first version of clause 4 (ν ≥ 0, p = o(ε)) was replaced before audit by the present one (ν ≥ −Cε³, p = εp₁ + o(ε)): the first excludes the truncated equation and, in the frame-free form of clause 2, fails when κ₁ ≠ 0. One "Lean LSP server exited (rc=-15)" on the 4080-line vacuity check; retried once, passed.

## 7. Scripts and outputs (`mcp__proof_finder_proof_finder_math_python --code @/tmp/r2_95_a.py`, `@/tmp/r2_95_b.py`, 120 s cap; both exit 0, 1.5 s; deleted)
Lean definitions of Γ, Ric, R, hess, box, H1, H3, T^Q coded independently in sympy, null coordinates (u,v,x,y).
- V1 (generic ψ = polynomial of degree 4 in u,v,x,y, rational point): `V1a R - (6 psi box psi - 12|dpsi|^2): 0`, `V1b max|Ric - (...)|: 0`, `frame: [0, -1, 1, 0]`, `V1c TQ_kk - [-(a/3)(HessR_kk - R R_kk) - b(|Ric k|^2 - 2/3 R R_kk)]: 0`, `V1d TQ_kk - [-(a/3)HessR_kk - b sum R_kA^2 + ((a/3)R + b(2R_kn+2R/3)) R_kk]: 0`, `V1e b - (2 psi Lap_T psi - 2|grad_T psi|^2 + 4 psi_u psi_v): 0`, `V1f R_kk - 2 psi^3 psi_vv: 0 | sum R_kA^2 - 4 psi^4|grad_T psi_v|^2: 0`, `V1g HessR(K,K) - psi^2 d_v(psi^2 d_v R): 0`, `V1h trace TQ - [alpha box R + beta(Ric^2 - R^2/3)]: 0`.
- V2: `R0 = -6*kappa*(kappa*x**2 + kappa*y**2 - 2) | Ric0_vv, Ric0_uu = 0 0 | TQ_vv, TQ_uu, TQ_vx, TQ_vy = [0, 0, 0, 0] | TQ_uv at r=0 = 4*kappa**2*(3*alpha + beta)`.
- V3: `pp-wave: R = 0 | Ric_uu = -H_xx/2 - H_yy/2 | other Ric components zero: True | TQ == 0 identically: True` (H an arbitrary function of u, x, y).
- V5 (explicit family ψ₀ + εψ₁ + ε²ψ₂ with ψ₀ = 1, R₀ = 2, κ₀ = κ₁ = 0, p₀ = p₁ = 0 on Γ₀; ν := (1 − εc)κ + ε(α/3)r2 + εβp): `nu_1 - (kappa_1 + (alpha/3) R_0''): 0`, `nu_2 - (kappa_2 + (alpha/3) R_1'' - c_0 kappa_1): 0`, `nu_3 - (kappa_3 + (alpha/3)[r2]_2 + beta p_2 - c_0 kappa_2 - c_1 kappa_1): 0`, with `kappa_2 = 2/3 - 3*v/2`, `p_2 = 16/9`.
- Failure of my own script: the first version of V1 (generic `Matrix.inv` and `cancel` on every Christoffel symbol, three metrics in one run) hit the 120 s cap with no output; rewritten with explicit inverses and split in two.

## 8. Dead ends, limits, successor question
- Dead end: fourth-order violation in plane symmetry (§5): the term c₁κ-coupling contributes +(α²/9)∫R₁′², the geometry −(α²/18)∫R₁′², and ν₄ ≥ 0 cannot absorb the sum. Lesson: the factor (1 − εc) multiplying R_kk is what protects ANEC; it is RefB's effective coupling.
- Not attempted in Lean: the conformally flat geometry of §3 for a general ψ (straight lines as geodesics, the formula A = −2∫ψ_v²); RefA's lemma; the link family ↦ Taylor data.
- OPEN, outside this task's question (order ≥ 4, β ≠ 0, no symmetry): is R₁ constant on Γ₀ for every bounded conformally flat family? Everything below is hand computation, INFERENCE, unverified. In a bounded family ν₁ = ν₂ = 0 on Γ₀ and ψ₂′ = −(α/6)R₁′, so A(ε) = −(α²/18)ε⁴∫R₁′² + O(ε⁵): a fourth-order violation exists iff the first-order curvature scalar (R₁ = −(tr S_cl)₁ − α□R₀ − β(|Ric₀|² − R₀²/3) on Γ₀) can vary along the line. Constraints found: (i) the cone condition N_kA² ≤ N_kk·Λ (NEC on null directions near k) forces N⁽¹⁾_kA = 0, hence R⁽¹⁾_kA = T^Q[g₀]_kA = −(α/3)∂_l(∂_A R₀) on Γ₀; (ii) order 3: ∫ν₃ = β∫|T^Q[g₀]_k⊥|², impossible for β < 0 unless T^Q[g₀]_k⊥ = 0 on Γ₀; (iii) order 4 balance: ∫ν₄ = −(α²/6)∫R₁′² − (αβ/3)∫b₁′R₁′ + 2β∫R⁽¹⁾_kA R⁽²⁾_kA, b = 2R_kn + (2/3)R, where R⁽²⁾_kA contains the free classical flux N⁽²⁾_kA. So a candidate needs β > 0 and a conformally flat classical background whose transverse curvature gradient ∂_A R₀ varies along Γ₀ (backgrounds ψ₀ with v-dependent ψ_uu exist on thin tubes: ψ₀ = 1 + w₁uv + ½u²z(v), w₁ > 0, z″ > 0; RefA's lemma leaves ψ_u, ψ_uu free). For β = 0 the right side is negative and R₁ is constant (item 1); in plane symmetry also (§5). The non-perturbative route "make −βΣR_kA² large" is closed in the perturbative regime: the cone condition gives βΣN_kA² ≤ βΛ·ν with Λ the classical transverse scale, a small fraction of ν when βΛ ≪ 1. A successor should either build the order-4 family explicitly (polynomial in the transverse coordinates, exact NEC of G − εT^Q on a tube) or prove R₁′ = 0 from the next cone conditions.

M3 at second order: PROVED for {β = 0 on every background, exactly and at every order, given positive effective coupling 1 − (α/3)R on the line (Lean clause 3); conformally flat reduced-order families with bounded first-order curvature on the line, any α, β: A₂ = ∫S_cl,2,kk − (α/3)[R₁′] ≥ 0, in fact = 0 (Lean clauses 1, 2, 4 + the hand step of §4); vacuum and pp-wave backgrounds: T^Q ≡ 0, ANEC integral 0 at every order}; not decided: β ≠ 0 at order ≥ 4 without symmetry; no second-order counterexample exists in T_anom.

## Appendix A. Challenge.lean statement block (after the verbatim prelude, lines 1-222 of the locked Challenge of `anec-master-conjecture`; whole file /tmp/r2_95_chal.lean, 300 lines, sha256 1e5e10a38edd43d6e46f5dfa77194ac5fefa9f1e191dbbe7f95d8cf066a3ad7e)
```lean

/-! ### Rung M3 at second order on general backgrounds (lane RO2) -/

/-- `|Ric v|² = g^{ce} (R_{ic} v^i) (R_{ej} v^j)`: the squared `g`-norm of the covector `Ric(v, ·)`
at `x`. -/
def ricSqV (g : Metric) (x : Pt) (v : Fin 4 → ℝ) : ℝ :=
  ∑ c, ∑ e, (g x)⁻¹ c e * (∑ i, Ric g x i c * v i) * (∑ j, Ric g x e j * v j)

/-- **Rung M3 at second order, general backgrounds.**
(1) On any metric and any null vector `v`:
`T^Q_ab v^a v^b = -(α/3) (v^a v^b ∇_a ∇_b R - R R_vv) - β (|Ric v|² - (2/3) R R_vv)`.
(2) Hence on shell (`G = S`, `S = S_cl + T^Q[α, β; g]`), along a complete null geodesic `Γ`: the
curvature scalar is twice differentiable along `Γ` and
`(1 - (α/3 + 2β/3) R) S_kk = S_cl,kk - (α/3) d²R/dl² - β |Ric k|²` at every point of `Γ`.
(3) `β = 0`, any metric, exact (no expansion): if `S_cl,kk ≥ 0` along `Γ`, the effective coupling
`1 - (α/3) R` is positive along `Γ`, and `Γ` carries a globally defined differentiable `θ` with
`θ' ≤ -θ²/2 - R_kk` (a regular expansion), then `θ = 0`, `S_kk = 0`, `S_cl,kk = 0`, `α dR/dl = 0`
along `Γ` and the ANEC integral is `0`.
(3') In particular for the ladder's law `T_anom α 0`: the ANEC integral is `0`.
(4) Second-order kernel for a one-parameter family (`ε` = expansion parameter, `l` = affine
parameter; `κ = S_kk`, `ν = S_cl,kk`, `r2 = d²R/dl²`, `p = |Ric k|²`, `c` the coefficient of `S_kk`,
related for `0 < ε < ε₀` by the identity (2) with `α, β` replaced by `ε α, ε β`; `ν ≥ -C ε³`, where
`C = 0` for exact solutions of `G = S_cl + ε T^Q[g]` and `C > 0` allows the equation truncated at
second order). If `κ = ε κ1 + ε² κ2 + o(ε²)`, `r2 = d0 + ε d1 + o(ε)`, `p = ε p1 + o(ε)`, `c → c0`
pointwise as `ε → 0+`, then `κ1 + (α/3) d0 ≥ 0`; where this vanishes,
`κ2 + (α/3) d1 - c0 κ1 + β p1 ≥ 0`; and if `κ1 = 0`, `d0 = 0`, `p1 = 0` on the whole line and `d1` is
the second derivative of a bounded function (the first-order curvature scalar along the line), then
the second-order ANEC coefficient `∫ κ2` is `≥ 0`. -/
theorem ro_second_order_rung :
    -- (1) the anomaly tensor on a null vector, any metric
    (∀ (α β : ℝ) (g : Metric) (x : Pt) (v : Fin 4 → ℝ),
      ∑ i, ∑ j, g x i j * v i * v j = 0 →
      ∑ i, ∑ j, TQ α β g x i j * v i * v j =
        -(α / 3) * ((∑ i, ∑ j, hess g (scal g) x i j * v i * v j)
            - scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j)
        - β * (ricSqV g x v - 2 / 3 * scal g x * ∑ i, ∑ j, Ric g x i j * v i * v j)) ∧
    -- (2) on shell along a complete null geodesic
    (∀ (α β : ℝ) (g : Metric) (S Scl : Stress) (Γ : ℝ → Pt), IsSpacetime g → FieldEq g S →
      (∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α β g x i j) →
      IsCompleteGeodesic g Γ → IsNull g Γ →
      (∀ l, DifferentiableAt ℝ (fun s => scal g (Γ s)) l) ∧
      (∀ l, DifferentiableAt ℝ (deriv (fun s => scal g (Γ s))) l) ∧
      (∀ l, (1 - (α / 3 + 2 * β / 3) * scal g (Γ l)) * along S Γ l =
        along Scl Γ l - α / 3 * deriv (deriv (fun s => scal g (Γ s))) l
          - β * ricSqV g (Γ l) (vel Γ l))) ∧
    -- (3) β = 0: positive effective coupling, exact rigidity
    (∀ (α : ℝ) (g : Metric) (S Scl : Stress) (Γ : ℝ → Pt) (θ : ℝ → ℝ), IsSpacetime g →
      FieldEq g S → (∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α 0 g x i j) →
      IsCompleteGeodesic g Γ → IsNull g Γ → (∀ l, 0 ≤ along Scl Γ l) →
      (∀ l, 0 < 1 - α / 3 * scal g (Γ l)) →
      Differentiable ℝ θ → (∀ l, deriv θ l ≤ -(θ l) ^ 2 / 2 - along (Ric g) Γ l) →
      (∀ l, θ l = 0) ∧ (∀ l, along S Γ l = 0) ∧ (∀ l, along Scl Γ l = 0) ∧
      (∀ l, α * deriv (fun s => scal g (Γ s)) l = 0) ∧ anec S Γ = 0) ∧
    -- (3') the ladder's law `T_anom α 0`
    (∀ (α : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt) (θ : ℝ → ℝ), IsSpacetime g →
      S ∈ T_anom α 0 g → FieldEq g S → IsCompleteGeodesic g Γ → IsNull g Γ →
      (∀ l, 0 < 1 - α / 3 * scal g (Γ l)) →
      Differentiable ℝ θ → (∀ l, deriv θ l ≤ -(θ l) ^ 2 / 2 - along (Ric g) Γ l) →
      anec S Γ = 0) ∧
    -- (4) second-order kernel
    (∀ (α β ε₀ : ℝ) (κ ν r2 p c : ℝ → ℝ → ℝ) (κ1 κ2 d0 d1 p1 c0 : ℝ → ℝ), 0 < ε₀ →
      (∀ ε l, 0 < ε → ε < ε₀ →
        (1 - ε * c ε l) * κ ε l = ν ε l - ε * (α / 3) * r2 ε l - ε * β * p ε l) →
      (∀ l, ∃ C : ℝ, ∀ ε, 0 < ε → ε < ε₀ → -(C * ε ^ 3) ≤ ν ε l) →
      (∀ l, Filter.Tendsto (fun ε => (κ ε l - ε * κ1 l - ε ^ 2 * κ2 l) / ε ^ 2)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)) →
      (∀ l, Filter.Tendsto (fun ε => (r2 ε l - d0 l - ε * d1 l) / ε)
        (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)) →
      (∀ l, Filter.Tendsto (fun ε => p ε l / ε) (nhdsWithin 0 (Set.Ioi 0)) (nhds (p1 l))) →
      (∀ l, Filter.Tendsto (fun ε => c ε l) (nhdsWithin 0 (Set.Ioi 0)) (nhds (c0 l))) →
      (∀ l, 0 ≤ κ1 l + α / 3 * d0 l) ∧
      (∀ l, κ1 l + α / 3 * d0 l = 0 → 0 ≤ κ2 l + α / 3 * d1 l - c0 l * κ1 l + β * p1 l) ∧
      (∀ (R1 dR1 : ℝ → ℝ) (C : ℝ), (∀ l, κ1 l = 0) → (∀ l, d0 l = 0) → (∀ l, p1 l = 0) →
        (∀ l, HasDerivAt R1 (dR1 l) l) → (∀ l, HasDerivAt dR1 (d1 l) l) →
        (∀ l, |R1 l| ≤ C) → Integrable d1 → Integrable κ2 → 0 ≤ ∫ l, κ2 l)) := by
  sorry

end MasterConjecture
```
