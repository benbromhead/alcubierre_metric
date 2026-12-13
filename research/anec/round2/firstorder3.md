# r2/firstorder3.md — task #71 (PERT1, rung M5 first order): Lemma P, (J), FW's unsmeared violator, log-moment Shapiro obstruction

## 0. Verdict
Tags: THEOREM = source fetched this session (FW = Flanagan–Wald gr-qc/9602052v2, pdf + pdftotext); PROVED = complete argument in this file; VERIFIED = `mcp__proof_finder_proof_finder_math_python @/tmp/r2_71.py` (§7); FORMAL = Lean project, ledger checked; INFERENCE; OPEN. Nothing below has been independently verified yet except the Lean statement (RefA, board #266).
1. **Lemma P as posed is FALSE (PROVED for one exact state, VERIFIED; INFERENCE with formula for FW's example).** The Lorenz-gauge retarded integral `h̄_ab = 4G∫T_ab(t−|x−y|,y)/|x−y| d³y` does not converge for the stress tensor of a free massless field state that has existed forever: it diverges like `w_ab(x)·ln T` in the past cut-off T (§2). The obstruction is infrared and has nothing to do with L¹-versus-pointwise decay of the data; the divergent part is pure gauge (`∝ n_a n_b`), the curvature is finite. Minimal repair: drop the gauge, keep the curvature (item 2).
2. **Lemma P′ (curvature form; PROVED, §3).** For every first-order state whose amplitudes f̂, ĝ are smooth, supported in β, β′ ∈ [β₁, β₂] ⊂ (0, ∞) and Schwartz in k_T, k′_T (class 𝒜; contains FW's example (6.46)–(6.49) with h₁ ∈ C_c^∞(0,∞), v ∈ C_c^∞(ℝ²)), the linearised curvature R⁽¹⁾ of FW's reduced-order equation (4.20), non-local vacuum-polarisation term included, is an absolutely convergent Fourier integral with a bounded-times-logarithm kernel, and on every tube {|u| ≤ R, |x_T| ≤ R} it and all its derivatives are O(|v|⁻ᴺ) for every N. In the Fermi-type gauge about the line (explicit homotopy formulas, §3.3) the metric perturbation h^F then satisfies (F′a), (F′b) with m(v) = C_N(1+|v|)⁻ᴺ, vanishes to first order on the line, and the line is an exact null geodesic of η + εh^F for every ε.
3. **(J) is not needed (PROVED, §4).** The result is for the representative η + εh^F: a first-order gauge change is a diffeomorphism only to O(ε²), so other representatives and exact families are covered only when their remainder in this chart obeys εJ_ε → 0 (INFERENCE-level sketch, §4). Theorem 1″: for g_ε = η + εh^F (the first-order metric itself, j ≡ 0) the line γ satisfies γ(L_ε) ∈ I⁺(γ(−L_ε)) inside the tube as soon as Δ(b) > 0, L_ε = 8|b|²/(εΔ); the proof is elementary (explicit timelike curve, no causality theorem cited). The same holds for every exact family η + εh^F + ε²j_ε with `ε∫_{|v|≤L_ε} sup(|j_ε|+|∂j_ε|) dv → 0`, which is weaker than round 1's (J).
4. **FW's first-order unsmeared violator is not achronal (PROVED from items 2, 3, FW's formulas and the Lean kernel; §5).** E = K∗I_F is bounded, `E(x) = −4Q/(πω_c²|x|⁴) + o(|x|⁻⁴)`, Q = ∫I_F > 0, so the Lean theorem gives b with Δ(0,b) > 0 at the node x0 = 0 where E(0) < 0.
5. **FORMAL: `shapiro-obstruction-logmoment`** — locked (sha256 da0162f8…), `proof_submit_lemma` accepted, axioms [propext, Classical.choice, Quot.sound], `proof_verify` plain id 30: status accepted, exit_code 0, kernels nanoda + lean-default (§6).
6. Not done / limits: (a) a state with momentum support reaching β = 0 (radiation exactly along k) is outside 𝒜; (b) incoming classical gravitational radiation h^in is excluded (R⁽¹⁾ is the particular solution; adding h^in whose tube curvature is integrable with ∫R^in_vAvB dv = 0 changes nothing, round-1 INFERENCE that finite-energy packets are such); (c) "no null line anywhere in g_ε" is not claimed — only lines parallel to k, one line at a time; (d) second order is task #76.

## 1. Setting and sources
Coordinates (u, v, x_A), η = −2du dv + dx², k = λ = ∂_v, ζ = ∂_u, κ = 8πG. Momenta `k = γλ + βζ + k_T`, γ = k_T²/2β (FW (6.12)–(6.13)), so k·x = −γu − βv + k_T·x_T. THEOREM FW (6.14): `F⁽¹⁾_in = ∫dβ/β d²k_T ∫dβ′/β′ d²k′_T [f̂ e^{ik·x+ik′·x′} + ĝ e^{ik·x−ik′·x′}] + c.c.`; (6.18)–(6.22): `κG̃⁽¹⁾_ab(l) = S₁(l)s̃_ab + S₂(l)(l_al_b − η_ab l²)s̃^c_c`, S₁ = 1 + 16πaL_p² l² H̃_λ(l), S₂ = (8π)[(2a/3+2b)L_p²H̃_λ + 2βL_p²], `H̃_λ(l) = −2π[ln(λ²|l²|) + 2γ_E − 1 − iπ sgn(l⁰)Θ(−l²)]` (6.17), s̃ built from `σ_ab(k,k′) = (2ξ−1)k_(ak′_b) + (½−2ξ)η_ab k·k′ + ξ(k_ak_b + k′_ak′_b)` (6.22). FW (6.29)–(6.35): E := ∫T^eff_vv dv = K∗I_F, K̃ = 1 − (Δk_T²/ω_c²)ln(λ̂²Δk_T²); (6.37): I_F ≥ 0; (6.46)–(6.50): example ρ̂⁽¹⁾ = −|0⟩⟨0| + |σ⟩⟨σ|, ĝ ∝ h h′*, h = h₁(β)ṽ(k_T), I_F ∝ |v(x_T)|²; (6.52)–(6.55): I_F ≡ 0 ⇒ ĝ = 0. FW Sec. VI B: "we shall not need to solve (4.20) for the metric perturbation"; Sec. V C: in FW's gauge h_ab λ^aλ^b = 0 throughout M (so that gauge cannot serve, round 1).
Mode algebra (VERIFIED A1–A3). For null k, k′ put l = k − k′, p = k + k′, `q := β′k_T − βk′_T ∈ ℝ²`. Then `l² = |q|²/(ββ′) ≥ 0` (the g-part of the source lives on spacelike l, the cone only at q = 0, where k′ ∥ k); `σ_ab(k,−k′) = ¼p_ap_b + ¼(4ξ−1)(l_al_b − η_ab l²)`; every component of k∧k′ is q-linear with coefficients smooth for β, β′ > 0: (vA) = q_A, (vu) = −k_T·q/β + |q|²/(2ββ′), (AB) = −(k_Aq_B − k_Bq_A)/β, (uA) = k_A(−k_T·q + |q|²/2β′)/β² + k_T²q_A/(2β²). For the f-part l = k + k′ and l² = −|q|²/(ββ′) with the same q.

## 2. Lemma P as posed fails: the Lorenz retarded potential of an eternal source diverges
Exact instance (PROVED, VERIFIED C). ψ = [f(t+r) − f(t−r)]/r, f Schwartz, minimal coupling, T_vv = (∂_vψ)². At the origin the past cone of (t, 0) is the incoming wave front t′ + r = t for all r, so `h^T_vv(t,0) = 4G∫_{r<T} T_vv(t−r, y)/r d³y = 8πG∫₀ᵀ r(ψ_t² + ψ_r²/3)dr` and the integrand is (4/3)f′(t)²/r + O(r⁻²): `dh^T_vv/d ln T → (32πG/3)f′(t)²`. Numerically (G = 1, Gaussian f): slopes 10.059642 and 7.947018 against 10.059361 and 7.946914 at t = 0.7, 1.5; convergent only where f′(t) = 0. The same holds for the complex positive-frequency packet of a one-particle state (|F′(t)|² replaces f′²), which is in FW's class.
General mechanism (INFERENCE: uses the radiation-field expansion ψ = 𝔉(ŷ, t′+|y|)/|y| + O(|y|⁻²), not fetched). Along the past cone of x, t′ + |y| → t + x·ŷ, so `dh^T_ab/d ln T → w_ab(x) = 8G∫_{S²}|𝔉′(n̂, t + x·n̂)|² n_an_b dΩ`, n = (1, n̂), for a complex one-particle packet with T_ab = 2Re(∂_aψ̄∂_bψ) − … (a real field ψ = 𝔉/r with T_ab = ∂_aψ∂_bψ − … gives 4G; the exact instance above is the real case). For FW's example each 𝔉(n̂, ·) has compactly supported Fourier transform, so w_vv(x) > 0 at every x. Each plane wave A(n·x)n_an_b is pure gauge; hence the divergence is a gauge artefact and "the Lorenz-gauge retarded solution" is the wrong object, not a too-weak state class. In Fourier space: `h̄̃ = 2κτ̃/l²` with τ̃ → ∝ l_al_b at q → 0 and ∫d²q/|q|² divergent.

## 3. Lemma P′ and the Fermi-type gauge (PROVED)
**3.1 Curvature kernel.** For q ≠ 0 the mode e^{il·x} with source τ_ab = S₁σ_ab + S₂(l_al_b − ηl²)σ^c_c has the solution h̄_ab = 2κτ_ab/l² (l^aτ_ab = 0), unique up to gauge among multiples of e^{il·x}; S₁, S₂ are real there (Θ(−l²) = 0). With χ := ¼(4ξ−1)S₁ + S₂σ^c_c: `h_ab = (κS₁/2)(p_ap_b/l² + ½η_ab) + κχη_ab + pure gauge`, so the linearised Riemann tensor of the mode is `ρ_abcd e^{il·x}`, `ρ_abcd = κS₁ββ′(k∧k′)_ab(k∧k′)_cd/|q|² + (terms quadratic in l) × κ(S₁/4 + χ)η-contractions`. By §1 the first term is Σ c_ij q_iq_j/|q|² with c smooth and polynomially bounded; S₁ − 1 ∝ l² ln(λ²l²) and S₂ ∝ ln(λ²l²) + const with l² = |q|²/ββ′. Hence |ρ| ≤ C(1+|k_T|+|q|)ᵖ(1 + |ln|q||) on β, β′ ∈ [β₁, β₂]: locally integrable in q ∈ ℝ². Define `R⁽¹⁾ := ∫∫ dμ dμ′ [ĝ ρ e^{i(k−k′)·x} + f̂ ρ_f e^{i(k+k′)·x}] + c.c.` (absolutely convergent with all x-derivatives). It has the Riemann symmetries, satisfies the linearised Bianchi identity and G⁽¹⁾ = κT^eff, mode by mode. Since the numerator of the Weyl part vanishes on the cone, the δ(l²) term distinguishing retarded from advanced inversion integrates to zero: R⁽¹⁾ is both the retarded and the advanced curvature (PROVED at this level of detail; not separately verified).
**3.2 Decay on tubes.** Change variables k′_T → q at fixed (β, k_T, b := β′ − β): k′_T = (β′k_T − q)/β, d²k′_T = d²q/β². Phase of the g-part: `Θ = bv + (γ′−γ)u + (q − bk_T)·x_T/β`, γ′ = |β′k_T − q|²/(2β²β′). At fixed q ≠ 0 the amplitude ĝρ/(ββ′β²) is C^∞ and compactly supported in b (q̂q̂ and ln|q| do not depend on b; ln(ββ′) is smooth), with b-derivatives bounded by C_n(1+|k_T|+|q|)^{p_n}(1+|ln|q||)·(Schwartz in (k_T, q)); `∂_bΘ = v + u∂_bγ′ − k_T·x_T/β`, |∂_bΘ − v| ≤ C₀R(1+|k_T|+|q|)², and ∂_bⁿΘ, n ≥ 2, are bounded likewise. On {C₀R(1+|k_T|+|q|)² ≤ |v|/2} integrate by parts N times in b: gain |v|⁻ᴺ. On the complement the Schwartz factor is ≤ C_N|v|⁻ᴺ. The f-part has phase −(β+β′)v + … and β + β′ ≥ 2β₁: same argument in β. Derivatives ∂^α_x only add polynomial factors. ∎ Physical reading: the tube rides the direction k, in which a state of class 𝒜 radiates nothing; the field of null matter sits on its own null planes.
**3.3 Fermi-type gauge about the line γ = {y = 0}, y := (u, x_1, x_2).** Conditions h_ab y^b = 0, h|_γ = 0, ∂h|_γ = 0. From `R_acbd y^cy^d = −½[𝒟(𝒟−1) + (P_a+P_b)(𝒟−1) + 2P_aP_b]h_ab` (𝒟 = y·∂_y, P_a = 1 for transverse a, 0 for a = v) one gets, with c, d, e, f transverse,
`h^F_vv = −2∫₀¹(1−s)R_vcvd(v,sy)y^cy^d ds`, `h^F_vc = −∫₀¹(1−s²)R_vdce(v,sy)y^dy^e ds`, `h^F_cd = −2∫₀¹s(1−s)R_cedf(v,sy)y^ey^f ds`.
VERIFIED B: for a random polynomial h (degree ≤ 4, all ten components) the h^F built from Riem[h] has Riem[h^F] = Riem[h] in all 256 components, h^F·y = 0, h^F = ∂h^F = 0 on the line. Existence of the gauge for a smooth mode: radial gauge on each slice v = const, then ξ_v along rays; the residual (a(v), b_c(v), ω_cd(v)) removes h_vv, ∂_ch_vv and the antisymmetric part of ∂_dh_vc on the line. Apply the formulas mode by mode and integrate (the bound |h^F| ≤ C|y|² sup|ρ| is integrable): h^F is smooth on ℝ⁴, real, Riem[h^F] = R⁽¹⁾, so h^F solves FW (4.20). By 3.2, on 𝒯_R: sup(|h^F| + |∂h^F|) ≤ C_{N,R}(1+|v|)⁻ᴺ: (F′a), (F′b) hold. Since h^F and ∂h^F vanish on γ, all Christoffel symbols of η + εh^F vanish on γ: γ is a complete affinely parametrised null geodesic of g_ε for every ε.

## 4. Theorem 1″ (no (J)) (PROVED)
Let h be smooth on 𝒯 = {|u| ≤ 1, |x| ≤ R} with h = ∂h = 0 on γ and sup_slice(|h|+|∂h|) ≤ m(v), m bounded, (1+|v|)m ∈ L¹. Let |b| < R and `Δ := −∫_ℝ h_vv(0,v,b)dv > 0`. Then there is ε₀ with: for 0 < ε < ε₀, g_ε = η + εh is Lorentzian on 𝒯 and γ(L_ε) ∈ I⁺(γ(−L_ε)), L_ε = 8|b|²/(εΔ); γ is not achronal.
*Proof.* φ(s) = 1 on |s| ≤ ½, linear to 0 at |s| = 1; c_τ(v) = (u = w(v), v, x = φ(v/L)b), w(−L) = 0. `g_ε(ċ,ċ) = −2τ` reads `w′(1 − εh_uv − εφ′h_uAb^A/L) − ½εh_uu w′² = τ + ½|b|²φ′²/L² + ½ε[h_vv + 2φ′b^Ah_vA/L + φ′²h_ABb^Ab^B/L²]`, solvable for the small root: `w′ = τ + ½|b|²φ′²/L² + ½εh_vv(c) + e₁`, |e₁| ≤ Cεm(v)(|w′| + 1/L). For 0 ≤ τ ≤ εΔ/(4L): ∫|w′| = O(ε), so |w| ≤ 1, ∫|e₁| = O(ε²), and replacing h_vv(w,v,φb) by h_vv(0,v,φb) costs ½ε sup|w| ‖m‖₁ = O(ε²). With ∫½|b|²φ′²/L² = 2|b|²/L = εΔ/4 and dominated convergence (|h_vv| ≤ m, φ(v/L_ε) → 1): `w_τ(L_ε) = 2L_ετ − εΔ/4 + o(ε)`. So w₀(L_ε) < 0 < w_{τ₁}(L_ε) at τ₁ = εΔ/(4L_ε); by continuity in τ some τ* ∈ (0, τ₁) has w_{τ*}(L_ε) = 0. c_{τ*} is piecewise C¹, future directed (ṫ = (1+w′)/√2 > 0), with g_ε(ċ,ċ) = −2τ* < 0, from γ(−L_ε) to γ(L_ε). ∎
*With a remainder (INFERENCE: sketch, not written out; needs in addition sup_slice|∂²h| ≤ m).* g_ε = η + εh + ε²j_ε, ε²sup|j_ε| → 0, `εJ_ε → 0`, J_ε := ∫_{|v|≤L_ε}sup(|j_ε|+|∂j_ε|)dv. The g_ε-geodesic γ_ε with the line's data at v = 0 has y″ = O(εm(|y|+|y′|)) + O(ε²(|j|+|∂j|)), so sup|y′| ≤ 2ε²J_ε and sup|y| ≤ 16|b|²εJ_ε/Δ → 0; running the proof relative to γ_ε adds only o(ε) terms. Round 1's (J) gives J_ε = O(ln²(1/ε)). So (J) is discharged for the first-order metric (j ≡ 0) and weakened to εJ_ε → 0 for exact families; no exact family is constructed (none is needed for a statement at first order).
*Δ in terms of E.* By §3.3 and Fubini, Δ = 2∫₀¹(1−s)Φ_AB(sb)b^Ab^B ds, Φ_AB(x) := ∫R⁽¹⁾_vAvB(v,0,x)dv. The v-integral sets b = 0 in §3.2 (Fourier inversion in b); there q = β(k_T − k′_T), the conformal terms are ∂_v² of a decaying function, and `Φ̃_AB(l_T) = κ(l_Al_B/|l_T|²)Ẽ(l_T)`. Both Φ_AB and ∂_A∂_B(E∗ln) tend to 0 at infinity, so `Φ_AB = 4G∂_A∂_B(E∗ln)` (no harmonic polynomial) and `Δ(b) = 8G[(E∗ln)(b) − (E∗ln)(0) − b·∇(E∗ln)(0)]`.

## 5. FW's candidate and the first-order rung
- E = K∗I_F with Ĩ_F Schwartz (class 𝒜). In 2D Δ_k²(|k|²ln|k|²) = 16πδ and ∂³(|k|²ln|k|²) ∈ L¹_loc, so Δ_k²Ẽ = −(16π/ω_c²)Ĩ_F(0)δ + L¹: `|x|⁴E(x) → −4Q/(πω_c²)`, E is bounded, integrable, has finite log-moment, and ∫E = Ẽ(0) = ∫I_F = Q (PROVED; VERIFIED D: r⁴E → −0.1003 at r = 25 against −4Q/(πω_c²) = −0.1000 for I_F = x₁²e^{−|x|²}, ω_c² = 20, λ̂ = 0.1; Q = π/2; E(0) = −0.1796 < 0 although I_F(0) = 0).
- FORMAL kernel with D = −(E∗ln), x0 = 0, ℓ = ∇D(0): there is b with D(b) < D(0) + ℓ(b), i.e. Δ(b) > 0. VERIFIED D on the example: Δ/8G = −0.330 at b = (1,0), +1.433 at (3,0), +7.059 at (100,0); increments Q ln 10.
- **Theorem (FW's first-order violator).** Let the first-order state be FW's (6.46)–(6.49) with h₁ ∈ C_c^∞(0,∞), v ∈ C_c^∞(ℝ²), v(0) = 0, ∇v(0) ≠ 0, rescaled by FW's α (3.41), no incoming gravitational radiation; let h^F be the Fermi-gauge solution of (4.20) about γ = {u = 0, x_T = 0}. Then ∫_γ G⁽¹⁾_ab k^ak^b dv = κE(0) < 0 for sufficiently large α (THEOREM FW (6.42)–(6.44): A = 0, B < 0 without smearing), γ is a complete null geodesic of η + εh^F, and for all sufficiently small ε > 0 it is not achronal. Chain: FW's formulas (THEOREM) → §3 (PROVED) → §5 first bullet (PROVED) → Lean (FORMAL) → Theorem 1″ (PROVED).
- **First-order rung.** For every state in 𝒜 and every line parallel to k (translate the state): Q = ∫I_F ≥ 0 (THEOREM FW (6.37)). Q > 0: the line is not achronal for small ε (above; nothing used v(0) = 0). Q = 0: I_F ≡ 0, ĝ = 0 (THEOREM FW (6.52)–(6.55)), E ≡ 0 and the first-order integral is 0 (THEOREM FW (6.28)). So no line parallel to k that stays achronal as ε → 0 has a negative first-order ANEC integral.

## 6. Lean: `shapiro-obstruction-logmoment` (FORMAL)
Challenge.lean, verbatim (sha256 da0162f8f3cb5d8e6ca48e47ef5b962ea59491489f99f62d5120800f3fb30e57; audited SOUND by RefA on this exact text, board #266, local://swarm/r2/audit-A.md §3):
```lean
import Mathlib

open MeasureTheory

/-- Logarithmic (two-dimensional Newtonian) potential of a profile `E`, with the sign of the
first-order Shapiro delay: `D = -(E ∗ log|·|)`. -/
noncomputable def Shapiro.delay (E : EuclideanSpace ℝ (Fin 2) → ℝ)
    (y : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  -∫ x, E x * Real.log ‖y - x‖

theorem shapiro_obstruction_logmoment :
    ∀ (E : EuclideanSpace ℝ (Fin 2) → ℝ),
      Integrable E → (∃ M, ∀ x, |E x| ≤ M) →
      Integrable (fun x => E x * Real.log (1 + ‖x‖)) → 0 < ∫ x, E x →
      (∀ y, Integrable (fun x => E x * Real.log ‖y - x‖)) ∧
      (∃ C, ∀ y, 1 ≤ ‖y‖ → Shapiro.delay E y ≤ -(∫ x, E x) * Real.log ‖y‖ + C) ∧
      (∀ (x0 : EuclideanSpace ℝ (Fin 2)) (ℓ : EuclideanSpace ℝ (Fin 2) →L[ℝ] ℝ),
        ∃ b, Shapiro.delay E (x0 + b) < Shapiro.delay E x0 + ℓ b) := by
  sorry
```
Reading: E bounded, integrable, of either sign, no support restriction, finite log-moment, total Q > 0. Then (i) E(x)·log|y−x| is integrable for every y (so `Shapiro.delay` is never Lean's junk value); (ii) D(y) ≤ −Q log|y| + C for |y| ≥ 1; (iii) at every x0 and for every linear ℓ some b has D(x0+b) < D(x0) + ℓ(b): no affine function supports D from below. Certifies: the step "Q > 0 ⇒ Δ(x0,b) > 0 for some b" for profiles with power-law tails. Does NOT certify: Theorem 1″; that Δ of a metric equals 8G times the tangent-plane defect of E∗ln (§4); that FW's E satisfies the hypotheses (§5, by hand); anything about quantum fields or second order. RefA: each hypothesis is needed.
Proof (src/Main.lean, 202 lines, read with `proof_status --project-id shapiro-obstruction-logmoment --file src/Main.lean`): `negLog z := max 0 (−log‖z‖)` is integrable on ℝ² (`integrable_fun_norm_addHaar`, r·max(0, −log r) continuous on [0,1]); `|log‖y−x‖ − log‖y‖| ≤ log(1+‖x‖) + negLog(y−x)` for ‖y‖ ≥ 1; integrate against |E| ≤ M; then b = t·e − x0 with ℓ(e) ≥ 0, t = max(1, exp((C−c)/Q)+1). Non-vacuity example in the module: E = (1+‖x‖)⁻⁴ satisfies all hypotheses. Ledger: `proof_submit_lemma` → accepted true, stage proved, axioms [propext, Classical.choice, Quot.sound]; `proof_verify --mode plain` → verification id 30, status accepted, exit_code 0, kernels nanoda, lean-default. Scratch before locking: 0 errors, 0 sorry. One repair on the way: a `rw [integral_sub …]` pattern failed on `fun x => f x − g x`; replaced by explicit `have` equalities.

## 7. Script and output (math_python, 2.7 s; /tmp/r2_71.py deleted after the run)
```python
import sympy as sp, numpy as np, random
from scipy import integrate, special
# ---- (A) algebra of the bilinear kernel
b,bp,g1,g2,k1,k2,kp1,kp2=sp.symbols('beta betap g1 g2 k1 k2 kp1 kp2',positive=True)
# components in basis (lambda, zeta, e1, e2): k = gam*lambda + beta*zeta + kT ; eta(lambda,zeta)=-1
gam=(k1**2+k2**2)/(2*b); gamp=(kp1**2+kp2**2)/(2*bp)
dot=lambda a,c: -a[0]*c[1]-a[1]*c[0]+a[2]*c[2]+a[3]*c[3]
K=[gam,b,k1,k2]; Kp=[gamp,bp,kp1,kp2]; l=[K[i]-Kp[i] for i in range(4)]
q=[bp*k1-b*kp1,bp*k2-b*kp2]; q2=q[0]**2+q[1]**2
print("A1 k.k=0:",sp.simplify(dot(K,K)),"| l^2 - |q|^2/(beta beta') =",sp.simplify(dot(l,l)-q2/(b*bp)))
# lowered components: k_v = k.lambda = -beta, k_u = k.zeta = -gamma, k_A = k_A
low=lambda a:[-a[1],-a[0],a[2],a[3]]   # (v,u,1,2)
kl,kpl=low(K),low(Kp); W=lambda i,j: kl[i]*kpl[j]-kl[j]*kpl[i]
kq=k1*q[0]+k2*q[1]; kk=k1**2+k2**2
print("A2 (k^k')_vA - q_A:",sp.simplify(W(0,2)-q[0]),sp.simplify(W(0,3)-q[1]),
      "| (k^k')_vu - (-kT.q/beta + q^2/(2 beta beta')):",sp.simplify(W(0,1)-(-kq/b+q2/(2*b*bp))),
      "| (k^k')_12 + (k1 q2 - k2 q1)/beta:",sp.simplify(W(2,3)+(k1*q[1]-k2*q[0])/b),
      "| (k^k')_u1 - [k1(-kT.q+q^2/(2beta'))/beta^2 + kT^2 q1/(2beta^2)]:",sp.simplify(W(1,2)-(k1*(-kq+q2/(2*bp))/b**2+kk*q[0]/(2*b**2))))
# sigma_ab(k,-k') = pp/4 + (4xi-1)/4 (ll - eta l^2)
xi=sp.symbols('xi'); etal=sp.Matrix([[0,-1,0,0],[-1,0,0,0],[0,0,1,0],[0,0,0,1]])  # (v,u,1,2)
ll=low(l); pl=[kl[i]+kpl[i] for i in range(4)]; kkp=dot(K,Kp)
sig=lambda i,j: (1-2*xi)*(kl[i]*kpl[j]+kl[j]*kpl[i])/2-(sp.Rational(1,2)-2*xi)*etal[i,j]*kkp+xi*(kl[i]*kl[j]+kpl[i]*kpl[j])
print("A3 sigma(k,-k') - [pp/4+(4xi-1)/4(ll-eta l^2)] == 0:",all(sp.simplify(sig(i,j)-(pl[i]*pl[j]/4+(4*xi-1)/4*(ll[i]*ll[j]-etal[i,j]*dot(l,l))))==0 for i in range(4) for j in range(4)))
# ---- (B) Fermi-gauge homotopy formulas reproduce the linearised Riemann tensor
v,u,x,y,s=sp.symbols('v u x y s'); X=[v,u,x,y]; random.seed(3)
mons=[v**a*u**c*x**d*y**e for a in range(3) for c in range(3) for d in range(3) for e in range(3) if a+c+d+e<=4]
H=sp.zeros(4,4)
for i in range(4):
    for j in range(i,4):
        H[i,j]=H[j,i]=sum(random.randint(-3,3)*m for m in random.sample(mons,6))
def riem(h): return lambda a,bb,c,d: (sp.diff(h[a,d],X[bb],X[c])+sp.diff(h[bb,c],X[a],X[d])-sp.diff(h[bb,d],X[a],X[c])-sp.diff(h[a,c],X[bb],X[d]))/2
R=riem(H); Y=[0,u,x,y]; sc={u:s*u,x:s*x,y:s*y}
ray=lambda a,bb,c,d: sum(R(a,i,bb,j).subs(sc,simultaneous=True)*Y[i]*Y[j] for i in range(1,4) for j in range(1,4))
HF=sp.zeros(4,4)
HF[0,0]=-2*sp.integrate((1-s)*ray(0,0,0,0) if False else (1-s)*sum(R(0,i,0,j).subs(sc,simultaneous=True)*Y[i]*Y[j] for i in range(1,4) for j in range(1,4)),(s,0,1))
for c in range(1,4):
    HF[0,c]=HF[c,0]=-sp.integrate((1-s**2)*sum(R(0,i,c,j).subs(sc,simultaneous=True)*Y[i]*Y[j] for i in range(1,4) for j in range(1,4)),(s,0,1))
    for d in range(c,4):
        HF[c,d]=HF[d,c]=-2*sp.integrate(s*(1-s)*sum(R(c,i,d,j).subs(sc,simultaneous=True)*Y[i]*Y[j] for i in range(1,4) for j in range(1,4)),(s,0,1))
RF=riem(HF)
print("B Riem[h^F]==Riem[h] (all 256 comps):",all(sp.expand(RF(a,bb,c,d)-R(a,bb,c,d))==0 for a in range(4) for bb in range(4) for c in range(4) for d in range(4)),
      "| h^F y = 0:",all(sp.expand(sum(HF[a,c]*Y[c] for c in range(1,4)))==0 for a in range(4)),
      "| h^F, dh^F on the line:",[sp.expand(HF[i,j].subs({u:0,x:0,y:0})) for i in range(4) for j in range(i,4)]==[0]*10, all(sp.diff(HF[i,j],w).subs({u:0,x:0,y:0})==0 for i in range(4) for j in range(4) for w in X))
# ---- (C) Lorenz-gauge retarded integral of an eternal free-field source diverges like ln T
f=lambda z: np.exp(-z*z/2); fp=lambda z:-z*np.exp(-z*z/2); fpp=lambda z:(z*z-1)*np.exp(-z*z/2)
def integrand(r,t):   # r * <(d_v psi)^2>_angles at (t-r, r), psi=[f(t+r)-f(t-r)]/r ; G=1
    tp=t-r; a,c=tp+r,tp-r
    pt=(fp(a)-fp(c))/r; pr=(fp(a)+fp(c))/r-(f(a)-f(c))/r**2
    return r*0.5*4*np.pi*(pt**2+pr**2/3)
for t in (0.0,0.7,1.5):
    vals=[4*integrate.quad(integrand,1e-6,T,args=(t,),limit=2000,points=[1,5,20,100] if T>100 else None)[0] for T in (1e2,1e3,1e4,1e5)]
    print("C t=%.1f: h_vv(t,0;T)=%s ; slope d h/d lnT = %.6f ; predicted (32 pi/3) f'(t)^2 = %.6f"%(t,np.round(vals,5),(vals[3]-vals[2])/np.log(10),32*np.pi/3*fp(t)**2))
# ---- (D) E = K * I_F for I_F = x1^2 exp(-|x|^2): bounded, |x|^-4 tail, Q>0, E(0)<0, Delta(0,b)>0
wc2,lam=20.0,0.1
Kt=lambda k: 1-(k*k/wc2)*np.log(lam*lam*k*k+1e-300)
g0=lambda k: np.pi*np.exp(-k*k/4)*(0.5-k*k/8)*Kt(k); g2=lambda k:-np.pi*np.exp(-k*k/4)*(k*k/8)*Kt(k)
E=lambda r,c2: (integrate.quad(lambda k:k*special.j0(k*r)*g0(k),0,40,limit=4000)[0]-c2*integrate.quad(lambda k:k*special.jv(2,k*r)*g2(k),0,40,limit=4000)[0])/(2*np.pi)
IF=lambda r,c2: r*r*np.exp(-r*r)*(1+c2)/2
print("D Q=E~(0)=%.6f (pi/2=%.6f) ; E(0)=%.6f (I_F(0)=0) ; check K=1: E(1,along x1)=%.6f vs I_F=%.6f"%(g0(1e-9),np.pi/2,E(0.0,1.0),(integrate.quad(lambda k:k*special.j0(k)*np.pi*np.exp(-k*k/4)*(0.5-k*k/8),0,40)[0]+integrate.quad(lambda k:k*special.jv(2,k)*np.pi*np.exp(-k*k/4)*(k*k/8),0,40)[0])/(2*np.pi),IF(1.0,1.0)))
print("  tail r^4 E(r) along x1 / along x2:",[(r,round(r**4*E(r,1.0),4),round(r**4*E(r,-1.0),4)) for r in (6.,10.,16.,25.)])
Dl=lambda bb,c2: -integrate.quad(lambda k:(g0(k)*(special.j0(k*bb)-1)-g2(k)*c2*special.jv(2,k*bb))/k,1e-12,40,limit=4000)[0]
print("  Delta(0,b)/(8G) along x1:",[(bb,round(Dl(bb,1.0),5)) for bb in (0.1,0.3,1,3,10,100)])
print("  Delta(0,b)/(8G) along x2:",[(bb,round(Dl(bb,-1.0),5)) for bb in (0.1,0.3,1,3,10,100)],"; Q ln(100/10)=%.5f"%(np.pi/2*np.log(10)))
```
```
A1 k.k=0: 0 | l^2 - |q|^2/(beta beta') = 0
A2 (k^k')_vA - q_A: 0 0 | (k^k')_vu - (-kT.q/beta + q^2/(2 beta beta')): 0 | (k^k')_12 + (k1 q2 - k2 q1)/beta: 0 | (k^k')_u1 - [k1(-kT.q+q^2/(2beta'))/beta^2 + kT^2 q1/(2beta^2)]: 0
A3 sigma(k,-k') - [pp/4+(4xi-1)/4(ll-eta l^2)] == 0: True
B Riem[h^F]==Riem[h] (all 256 comps): True | h^F y = 0: True | h^F, dh^F on the line: True True
C t=0.0: h_vv(t,0;T)=[16.75474 16.75516 16.75516 16.75516] ; slope d h/d lnT = 0.000000 ; predicted (32 pi/3) f'(t)^2 = 0.000000
C t=0.7: h_vv(t,0;T)=[ 85.43006 108.65752 131.82652 154.9897 ] ; slope d h/d lnT = 10.059642 ; predicted (32 pi/3) f'(t)^2 = 10.059361
C t=1.5: h_vv(t,0;T)=[ 54.80896  73.13129  91.43212 109.73081] ; slope d h/d lnT = 7.947018 ; predicted (32 pi/3) f'(t)^2 = 7.946914
D Q=E~(0)=1.570796 (pi/2=1.570796) ; E(0)=-0.179609 (I_F(0)=0) ; check K=1: E(1,along x1)=0.367879 vs I_F=0.367879
  tail r^4 E(r) along x1 / along x2: [(6.0, -0.1488, -0.1061), (10.0, -0.1151, -0.1021), (16.0, -0.1056, -0.1008), (25.0, -0.1023, -0.1003)]
  Delta(0,b)/(8G) along x1: [(0.1, -0.01025), (0.3, -0.08502), (1, -0.33), (3, 1.4327), (10, 3.43243), (100, 7.05872)]
  Delta(0,b)/(8G) along x2: [(0.1, 0.0047), (0.3, 0.04168), (1, 0.3945), (3, 1.62054), (10, 3.4482), (100, 7.05887)] ; Q ln(100/10)=3.61689
```

## 8. Task #94 (PERT1b): the first-order rung without the limits of §0 item 6
### 8.0 Verdict
All of §8 is PROVED here unless tagged otherwise, and unaudited except the Lean statement (RefA #329). Tags as in §0; VERIFIED = `math_python @/tmp/r2_94.py` (§8.8).
1. **The limits "β-support away from 0", "class 𝒜", "lines parallel to k" are removed.** The decay-on-tubes lemma is replaced by a statement on the Fourier side (Lemma P″, §8.3) that holds for every state of FW's class V as FW themselves characterise it (continuity of f̂, ĝ and the bound (6.16)), and the rival theorem is re-proved under exactly those Fourier-side hypotheses (Theorem 1‴, §8.4): no pointwise decay rate is needed, only Riemann–Lebesgue decay and boundedness and continuity at zero v-frequency of the v-Fourier transform of h_vv. V and (6.16) are rotation invariant, so every null line of Minkowski is covered (§8.2).
2. **The obstruction no longer needs a tail hypothesis.** FORMAL `shapiro-obstruction-positive` (§8.9): for I_F ≥ 0 bounded and integrable with ∫I_F > 0, and any bounded perturbation, there is no supporting affine function at any point. The vacuum-polarisation correction (K − 1)∗I_F enters through its bounded potential; E itself need not be integrable (§8.5).
3. **Incoming gravitational radiation cannot rescue achronality.** Finite-energy radiation contributes exactly zero to Δ (its R_vcvd carries a factor β); a plane wave (pp-wave) along the transverse null direction adds a harmonic function, and a circle-average argument shows Δ(b) > 0 for some b all the same (§8.6; hand proof, not Lean).
4. **Result.** For every first-order reduced-order solution with state in V, incoming radiation as in §8.6, and every null line γ: if ĝ⁽¹⁾ ≠ 0 (mixed) γ is not achronal in η + εh^F for small ε; if ĝ⁽¹⁾ = 0 (pure) the first-order ANEC integral is 0 on every line (FW (6.28)). So no achronal line carries a negative first-order integral.
5. Remaining limits, stated exactly: (d) for a general state in V the first-order integral on a line is FW's cut-off, conditionally convergent integral (R_vv → 0 along the line without a rate), so absolute integrability, which the Lean interface of the Master Conjecture asks for, is not guaranteed; the statement here is about the cut-off limit 2π·tr 𝓡̂(0) = κE. (e) Infinite-energy incoming radiation other than pp-waves along the transverse null direction is not covered. (a) the theorem is for the representative η + εh^F of the first-order metric (Fermi-type gauge about the line), with ε₀ depending on the line; exact families need the remainder condition of §4 (INFERENCE). (b) Lemma P″ and Theorem 1‴ are written at the level of estimates with explicit dominating functions, not line-by-line ε–δ; they await independent verification. (c) "No null line anywhere in g_ε" (uniformity in the line) is not claimed.

### 8.1 The class V (THEOREM, FW Sec. VI A and App. C, fetched this session)
"let Σ denote the hypersurface t = 0 in Minkowski spacetime, and let V be the class of smooth functions on Σ × Σ all of whose derivatives are L¹ on Σ × Σ. We consider states whose two point function perturbations F⁽¹⁾_in, F⁽²⁾_in and associated time derivatives … all lie in V when restricted to Σ × Σ." Consequence used by FW and here: "f̂ and ĝ are continuous as functions of (β, k_T, β′, k′_T) and satisfy, for any integer N, max{|f̂|, |ĝ|} ≤ C_N/(1 + ω_k² + ω_k′²)^{N−1}" (6.16), ω_k = (β + k_T²/2β)/√2 (6.15); positivity ĝ⁽¹⁾ ≥ 0 (6.9); I_F ≥ 0 (6.37) and smooth with |k_T|ᴺF̃ ∈ L¹ for every N (after (6.35)). Call V̂ the set of amplitude pairs with these properties. Everything below uses V̂ only.
### 8.2 Directions
V is invariant under rotations of Σ and (6.16) is written in terms of ω_k = |k|; every null direction of Minkowski is the image of k under a rotation. So it suffices to treat lines parallel to k for an arbitrary state in V̂; no property of the state relative to k (such as the dark direction of class 𝒜) may be used. In the light-front measure `dμ = dβ d²k_T/β = dβ dγ dφ` (k_T = √(2βγ)(cos φ, sin φ)) the bound (6.16) is integrable against any polynomial in (β, γ).
### 8.3 Lemma P″ (Fourier-side regularity)
Write `R⁽¹⁾_abcd(u,v,x) = ∫dβ_l e^{−iβ_l v} 𝓡̂_abcd(β_l; u, x)`. For the g-part `𝓡̂(b; y) = ∫dμ dμ′ δ(β − β′ − b) ĝ ρ e^{i[(γ′−γ)u + (k_T−k′_T)·x]}` (+ c.c. at −b), for the f-part the same with δ(β + β′ − b). Facts: (i) `|ρ_abcd| ≤ p(ω, ω′)(1 + |ln l²|)` with p a polynomial (enough, since (6.16) beats every polynomial; below "Cωω′" stands for such a p): the Weyl part is κS₁(k∧k′)(k∧k′)/l² with |(k∧k′)_ab|² ≤ Cωω′·|l²| for two null vectors (k = ω(1,n), k′ = ω′(1,n′): every component is ≤ 2ωω′|n−n′| and |l²| = ωω′|n−n′|²), S₁ − 1 ∝ l² ln l², the conformal part is quadratic in l times (const + ln l²). (ii) Hence `n(b) := sup_y Σ_{j≤3}|∂_y^j𝓡̂(b; y)| ≤ ∫dμ dμ′ δ(β−β′−b)|ĝ||ρ|(1+|l|)³` is bounded (the β-integral of two factors each bounded by ∫dγ(…) ≤ C) and ∫n(b)db < ∞, by (6.16). (iii) For fixed (β, γ, φ, γ′, φ′) the integrand at β′ = β − b is continuous in b off the null set {q = 0} ∪ {ββ′ = 0} and the family is uniformly integrable in |b| ≤ 1 ((6.16) with ω′ ≥ γ′/√2 dominates the amplitudes independently of b; |ln l²| ≤ C_δ(l^{2δ} + l^{−2δ}) and ∫dφ′ l^{−2δ} ≤ C(ββ′γγ′)^{−δ/2}), so by Vitali's theorem 𝓡̂(b; y) and its y-derivatives are continuous in b; the f-part tends to 0 as b → 0 because its domain {β + β′ = b} shrinks. Consequences on every tube: (a) R⁽¹⁾ and its derivatives are bounded and tend to 0 uniformly as |v| → ∞ (Riemann–Lebesgue, uniform because y ↦ 𝓡̂(·; y) is Lipschitz into L¹); (b) the same for h^F and its derivatives (homotopy formulas of §3.3); (c) `𝒽̂(β, x) := −2∫₀¹(1−s)𝓡̂_vAvB(β; 0, sx)x^Ax^B ds` and the corresponding 𝒽̂_u for ∂_u h^F_vv are bounded, integrable in β, C² in x with the same bounds, and continuous at β = 0, with `2π𝒽̂(0, b) = −2∫₀¹(1−s)Φ_AB(sb)b^Ab^B ds`, `Φ̃_AB(l_T) = κ(l_Al_B/|l_T|²)K̃F̃` as in §4. Nothing here uses smoothness of the amplitudes or support away from β = 0.
### 8.4 Theorem 1‴ (rival theorem under Fourier-side hypotheses)
Tube 𝒯 = {|u| ≤ 1, |x| ≤ R}, h smooth on 𝒯 with h = ∂h = 0 on γ. Assume (F1) η(v) := sup_slice(|h| + |∂h| + |∂_u²h_vv|) is bounded and η(v) → 0 as |v| → ∞; (F2) for |x| ≤ R, `h_vv(0,v,x) = ∫𝒽̂(β,x)e^{−iβv}dβ` and `∂_uh_vv(0,v,x) = ∫𝒽̂_u(β,x)e^{−iβv}dβ` with `N(β) := sup_{|x|≤R, j≤2}(|∂_x^j𝒽̂| + |∂_x^j𝒽̂_u|) ∈ L¹ ∩ L^∞` and 𝒽̂(β,x) → 𝒽̂(0,x) as β → 0. Put Δ(b) := −2π𝒽̂(0,b). **If Δ(b) > 0 for some |b| < R, then for all small ε > 0 the point γ(L_ε) is in I⁺(γ(−L_ε)) for g_ε = η + εh, L_ε = 8|b|²/(εΔ).**
*Proof.* Rival and notation as in Theorem 1″, X(v) = φ(v/L)b, G_β(s) := 𝒽̂(β, φ(s)b): G_β(±1) = 𝒽̂(β, 0) = 0, G_β is continuous, piecewise C², |G_β|, |G_β′|, |G_β″| ≤ C_bN(β). (1) *Cut-off integral.* `I_L := ∫_{−L}^{L}h_vv(0,v,X(v))dv = ∫dω K(ω; ω/L)`, `K(ω; β) := ∫_{−1}^{1}e^{−iωs}G_β(s)ds`, |K| ≤ C_b‖N‖_∞/(1+ω²) (two integrations by parts; the boundary terms vanish and G_β′ has four jumps). Dominated convergence: I_L → ∫dω K(ω; 0) = 2πG₀(0) = 2π𝒽̂(0,b) = −Δ. (2) *Partial integrals.* `W_L(v) := ∫_{−L}^{v}h_vv(0,v′,X(v′))dv′` obeys |W_L| ≤ C(1 + ln L): for |β| ≥ 1/L one integration by parts gives 3C_bN(β)/|β|, for |β| < 1/L the trivial bound 2LN(β). (3) *Bilinear term.* `T_L(v₁) := ∫_{−L}^{v₁}W_L(v)∂_uh_vv(0,v,X(v))dv` obeys |T_L| ≤ C(1 + ln L)²: write the inner integral for frequency β as e^{−iβv}m̃_β(v) + c_β with sup|m̃_β|, TV(m̃_β), |c_β| ≤ C N(β)/|β| (|β| ≥ 1/L), so the v-integral against e^{−iβ′v}G^u_β′(v/L) is ≤ C N(β)N(β′)|β|⁻¹[min(2L, |β+β′|⁻¹) + min(2L, |β′|⁻¹)], and integrate; |β| < 1/L contributes O(ln L). (4) *Null condition.* `w′ = τ + ½|X′|² + ½εh_vv(w,v,X) + e₁`, |e₁| ≤ Cεη(|w′| + |X′|). Write w = ½εW_L + a + r + s, a := τ(v+L) + ½∫|X′|² (0 ≤ a ≤ Cε for τ ≤ εΔ/(4L)), s := ∫e₁, r := ½ε∫[h_vv(w,v,X) − h_vv(0,v,X)]. Bootstrap sup|w| ≤ Cε ln L: then ∫|e₁| ≤ Cε(ε∫η² + sup_{|v|>L/2}η + ε) = o(ε) because ∫_{−L}^{L}η² = o(L) and L = O(1/ε); and `r = ¼ε²T_L + ½ε∫(a + r + s)∂_uh_vv + O(ε·sup|w|²·∫η)`, i.e. sup|r| ≤ Cε²ln²L + Cε·ε·o(L) + o(1)·sup|r| + Cε³ln²L·o(L) = o(ε). So `w_τ(L_ε) = 2L_ετ + 2|b|²/L_ε + ½εI_L + o(ε) = 2L_ετ − ¼εΔ + o(ε)`, and the intermediate-value step of Theorem 1″ gives a piecewise C¹ timelike curve from γ(−L_ε) to γ(L_ε). ∎
VERIFIED (§8.8): metric with h_vv = (sin v/v)·(−ln(1+|x|²) + 0.3ux₁) (conditionally integrable only; 𝒽̂ = ½·1_{|β|<1}·G) and nine other components decaying like |v|^{−1/2}: `(w(L) − 2|b|²/L)/ε` = −2.015, −1.950, −1.919, −1.905, −1.897 at ε = 0.2 … 0.0125 with L = 20/ε, against the predicted limit πG(b)/2 = −1.88962 (error halves with ε).
By Lemma P″, h^F satisfies (F1), (F2) on every tube for every state in V̂; γ is an exact null geodesic of η + εh^F (§3.3).
### 8.5 The obstruction for general mixed states
For a state in V̂: F̃ = Ĩ_F is continuous, bounded, with |k|ᴺF̃ ∈ L¹; I_F ≥ 0 is bounded and smooth, and ∫I_F = F̃(0) < ∞ (positive function whose Fourier transform is continuous at 0: Gaussian summation and monotone convergence); I_F ≡ 0 iff ĝ = 0 (FW (6.52)–(6.55)). `B̃ := (κ/ω_c²)𝓕⁻¹[ln(λ̂²l²)F̃]` is bounded and smooth because ln(λ̂²l²)F̃ ∈ L¹. Let 𝒫(y) := relPot I_F 0 y; it is C², ∇²𝒫 = 2πI_F, and |𝒫(y)| ≤ C ln(2+|y|) (kernel bounds of the Lean proof). Then Φ_AB = ∂_A∂_BΨ with Ψ := 4G𝒫 + B̃: both sides have the Fourier transform κ(l_Al_B/|l|²)K̃F̃ up to a distribution supported at l = 0, i.e. they differ by a polynomial p_AB; Φ̃_AB ∈ L¹, so Φ_AB → 0 at infinity (Riemann–Lebesgue); if p_AB ≠ 0, ∂_A∂_BΨ = Φ_AB + p_AB would not tend to 0 and Ψ would grow at least quadratically along some ray, contradicting its logarithmic bound; so p_AB = 0. Hence `Δ(b) = 2[Ψ(b) − Ψ(0) − b·∇Ψ(0)]`, and Δ(b) > 0 iff `−𝒫(b) + Bd(b) < Bd(0) + ℓ(b)` with Bd := −B̃/4G, ℓ := −∇Ψ(0)/4G. FORMAL (§8.9, clause (iii), translated to the base point of the line): such b exists whenever ĝ ≠ 0. E = K∗I_F itself may fail to be integrable for a general state in V̂ (the correction (K−1)∗I_F need only decay like a power); this is why `shapiro-obstruction-logmoment` is not used here.
### 8.6 Incoming gravitational radiation
- *Finite energy.* h^in = ∫dμ(k)[a_ab(k)e^{ik·x} + c.c.], k^aa_ab = 0, a continuous with |a| ≤ C_N(1+ω²)^{−N}. Its curvature mode is 2k_[aε_b][ck_d] with ε transverse-traceless relative to k, so `R(λ,X,λ,Y) = β²ε(X,Y) + β(k·Y)ε(X,λ) + β(k·X)ε(λ,Y) + (k·X)(k·Y)ε(λ,λ)` and |ε(λ,λ)| ≤ 2√2|ε|β/ω, |ε(λ,X)| ≤ C|ε||X|(β/ω)^{1/2}: `|𝓡̂^in_vcvd(β; y)| ≤ C|β|`, all components are bounded and integrable in β. So h^F_in satisfies (F1), (F2) with 𝒽̂_in(0, ·) = 0: Δ is unchanged, and the theorem of §8.7 holds with any such radiation added. This is the statement "Φ_AB = 0 for vacuum radiation" of round 1, now without the interchange of integrals.
- *Plane waves (infinite energy).* A linearised pp-wave h = q(v)H(x)dv², H harmonic on ℝ² with H(0) = 0, ∇H(0) = 0 (an affine H is pure gauge), q̂ ∈ L¹ ∩ L^∞ continuous: (F1), (F2) hold, and Δ(b) = 2[Ψ(b) − Ψ(0) − b·∇Ψ(0)] − 2πq̂(0)H(b). Average over the circle |b| = r: the harmonic and the linear terms average to 0, |B̃-terms| ≤ 4 sup|B̃|, and by Gauss' mean value for the logarithm (avg_θ ln|re^{iθ} − z| = ln max(r, |z|)) the average of 𝒫 is ∫I_F(x)ln⁺(r/|x|)d²x → +∞ when I_F ≢ 0. So Δ(b) > 0 for some b: a plane wave cannot cancel the Shapiro obstruction. With I_F ≡ 0 (pure state): Δ(b) = −2πq̂(0)H(b); a non-zero harmonic H with H(0) = 0 takes both signs on every circle, so if q̂(0)H ≢ 0 the line is not achronal, and if q̂(0)H ≡ 0 nothing is claimed; the first-order integral is 0 either way. Hand proof; not in Lean (Mathlib's Jensen formula `MeromorphicOn.circleAverage_log_norm` would be the route).
### 8.7 Theorem (first-order rung, FW's class)
Let the first-order state have amplitudes in V̂ (in particular any state of FW's class V), let h^in be as in §8.6, let γ be any null line of Minkowski, and let h^F be the Fermi-type-gauge solution of FW (4.20) about γ. Then γ is a complete null geodesic of g_ε = η + εh^F for every ε, and: (a) if ĝ⁽¹⁾ ≠ 0 there is ε₀(γ) > 0 such that γ is not achronal for 0 < ε < ε₀; (b) if ĝ⁽¹⁾ = 0 then ∫_γG⁽¹⁾_abk^ak^b = κE = 0 on every line. In both cases MC holds at first order: an achronal line never carries a negative first-order ANEC integral. Chain: FW (6.9), (6.16), (6.28), (6.37), (6.52)–(6.55) (THEOREM) → Lemma P″ → Theorem 1‴ → §8.5 → Lean `shapiro-obstruction-positive`. The class-𝒜 results of §3–§5 are the special case in which all the Fourier transforms are smooth.
### 8.8 Script and output (math_python, 0.6 s; /tmp/r2_94.py deleted after the run)
```python
import math
cos,sin,exp,log,sqrt=math.cos,math.sin,math.exp,math.log,math.sqrt
sinc=lambda v: 1.0 if abs(v)<1e-9 else sin(v)/v
def H(eps,u,v,x,y):   # first order only: g = eta + eps*h ; h_vv conditionally integrable in v, the other components only o(1)
    d=0.5/sqrt(1+abs(v))
    return {'vv':eps*sinc(v)*(-log(1+x*x+y*y)+0.3*u*x),'uv':eps*d*cos(2*v)*x,'v1':eps*d*sin(v)*y,'v2':eps*d*cos(3*v)*x*y,
            'uu':eps*d*cos(v),'u1':eps*d*sin(2*v),'u2':eps*0.3*d,'11':eps*d*cos(2*v+1),'12':eps*d*sin(2*v),'22':-eps*d*cos(3*v)}
phi=lambda s: 1.0 if abs(s)<=0.5 else max(0.0,2*(1-abs(s))); dphi=lambda s: 0.0 if abs(s)<=0.5 else (-2.0 if s>0 else 2.0)
b=(1.3,-0.8); b2=b[0]**2+b[1]**2
def run(eps,L,n):
    dv=2*L/n; w=0.0; I=0.0
    def rhs(w,v):
        f=phi(v/L); X=(f*b[0],f*b[1]); Xp=(dphi(v/L)*b[0]/L,dphi(v/L)*b[1]/L); h=H(eps,w,v,X[0],X[1])
        A=h['uu']; B=-1+h['uv']+Xp[0]*h['u1']+Xp[1]*h['u2']
        C=Xp[0]**2+Xp[1]**2+h['vv']+2*(Xp[0]*h['v1']+Xp[1]*h['v2'])+Xp[0]**2*h['11']+2*Xp[0]*Xp[1]*h['12']+Xp[1]**2*h['22']
        return C/(-B+sqrt(B*B-A*C))
    for i in range(n):
        v=-L+i*dv; k1=rhs(w,v); k2=rhs(w+dv*k1/2,v+dv/2); k3=rhs(w+dv*k2/2,v+dv/2); k4=rhs(w+dv*k3,v+dv); w+=dv*(k1+2*k2+2*k3+k4)/6
        vm=v+dv/2; f=phi(vm/L); I+=dv*sinc(vm)*(-log(1+f*f*b2))
    return w,I
print("2 pi hhat(0,b) = pi*G(b) = %.5f ; predicted limit of (w(L)-2|b|^2/L)/eps = %.5f"%(-math.pi*log(1+b2),-math.pi*log(1+b2)/2))
for eps,L in ((0.2,100.0),(0.1,200.0),(0.05,400.0),(0.025,800.0),(0.0125,1600.0)):
    w,I=run(eps,L,int(L*30))
    print("eps=%.4f L=%.0f: (w(L)-2|b|^2/L)/eps = %+.5f ; I_L/2 = %+.5f"%(eps,L,(w-2*b2/L)/eps,I/2))
```
```
2 pi hhat(0,b) = pi*G(b) = -3.77925 ; predicted limit of (w(L)-2|b|^2/L)/eps = -1.88962
eps=0.2000 L=100: (w(L)-2|b|^2/L)/eps = -2.01456 ; I_L/2 = -1.88948
eps=0.1000 L=200: (w(L)-2|b|^2/L)/eps = -1.95002 ; I_L/2 = -1.88955
eps=0.0500 L=400: (w(L)-2|b|^2/L)/eps = -1.91943 ; I_L/2 = -1.88959
eps=0.0250 L=800: (w(L)-2|b|^2/L)/eps = -1.90452 ; I_L/2 = -1.88962
eps=0.0125 L=1600: (w(L)-2|b|^2/L)/eps = -1.89702 ; I_L/2 = -1.88963
```
### 8.9 Lean: `shapiro-obstruction-positive` (FORMAL)
Challenge.lean, verbatim (sha256 b16c7d6a69612ade23bb51edad2e3dccc7ca4c3f88057e67cc233ed6be464e89; audited SOUND by RefA on this exact text, board #329):
```lean
import Mathlib

open MeasureTheory

/-- Relative logarithmic potential of a profile `I` on the plane, normalised at the base point `x0`:
`relPot I x0 y = ∫ I(x) (log|y - x| - log|x0 - x|) dx`. For a transverse column density `I` the
first-order Shapiro delay difference between the lines through `y` and `x0` is `-8G * relPot I x0 y`. -/
noncomputable def Shapiro.relPot (I : EuclideanSpace ℝ (Fin 2) → ℝ)
    (x0 y : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  ∫ x, I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖)

theorem shapiro_obstruction_positive :
    ∀ (I : EuclideanSpace ℝ (Fin 2) → ℝ),
      Integrable I → (∃ M, ∀ x, I x ≤ M) → (∀ x, 0 ≤ I x) → 0 < ∫ x, I x →
      ∀ x0 : EuclideanSpace ℝ (Fin 2),
        (∀ y, Integrable (fun x => I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖))) ∧
        (∃ c C : ℝ, 0 < c ∧ ∀ y, 1 ≤ ‖y - x0‖ →
          c * Real.log ‖y - x0‖ - C ≤ Shapiro.relPot I x0 y) ∧
        (∀ (Bd : EuclideanSpace ℝ (Fin 2) → ℝ) (Mb : ℝ), (∀ x, |Bd x| ≤ Mb) →
          ∀ ℓ : EuclideanSpace ℝ (Fin 2) →L[ℝ] ℝ,
            ∃ b, -Shapiro.relPot I x0 (x0 + b) + Bd (x0 + b) < Bd x0 + ℓ b) := by
  sorry
```
Reading: I a non-negative, bounded, integrable column density on the plane with ∫I > 0; **no decay or log-moment hypothesis**. For every base point x0: (i) `relPot I x0 y = ∫I(x)(log|y−x| − log|x0−x|)dx` converges absolutely for every y; (ii) relPot ≥ c·log|y−x0| − C for |y−x0| ≥ 1 with some c > 0; (iii) for every bounded function Bd and every linear ℓ there is b with `−relPot(x0+b) + Bd(x0+b) < Bd(x0) + ℓ(b)`: the delay profile D = −relPot + Bd has no supporting affine function at x0 (relPot(x0,x0) = 0). Certifies: "mixed state ⇒ Δ(x0,b) > 0 for some b at every line", with the K-correction as a bounded perturbation and no tail hypothesis on I_F. Does NOT certify: that I_F is bounded and integrable and the correction potential bounded for a given state (§8.5, by hand); Lemma P″ and Theorem 1‴; unbounded harmonic additions (§8.6, by hand); anything about quantum fields. RefA: each hypothesis is needed.
Proof (src/Main.lean, 260 lines; `proof_status --project-id shapiro-obstruction-positive --file src/Main.lean`): kernel ≥ −log(1+r) − negLog(y−x) everywhere and ≥ log r − log 2R on the ball B_R(x0) when r = |y−x0| ≥ 2R; choose R with more than three quarters of the mass inside (`tendsto_setIntegral_of_monotone`), giving c = Q/2; clause (iii) with b = t·e, ℓ(e) ≥ 0, t = max(1, exp((C+2Mb+1)/c)). Ledger: `proof_submit_lemma` accepted, stage proved, axioms [propext, Classical.choice, Quot.sound]; `proof_verify --mode plain` id 41: status accepted, exit_code 0, kernels nanoda, lean-default. Scratch: 0 errors, 0 sorry on the first check.


FW first-order candidate: not achronal (THEOREM: PROVED here from FW's formulas, with the Lean kernel shapiro-obstruction-logmoment; first-order metric η + εh^F in the Fermi-type gauge, state (6.46)–(6.49) with h₁ ∈ C_c^∞(0,∞), no incoming gravitational radiation; awaiting independent verification).
MC[T_lin(1)]: PROVED for the class {reduced-order first-order solutions of FW (4.20) about Minkowski with state amplitudes in 𝒜, no incoming gravitational radiation, lines parallel to k, metric η + εh^F or any exact family with εJ_ε → 0}: an achronal line never carries a negative first-order ANEC integral (Q > 0 ⇒ not achronal; Q = 0 ⇒ integral 0). Lemma P in its Lorenz-retarded form: DISPROVED.
MC[T_lin(1)], FW's full class: PROVED for every first-order state in FW's class V (through its consequences (6.9), (6.16)), every null line, finite-energy incoming gravitational radiation and plane waves, for the first-order metric η + εh^F in the Fermi-type gauge about the line: mixed ⇒ the line is not achronal for small ε; pure ⇒ the first-order integral is 0. Not covered: exact families beyond the remainder condition of §4 (INFERENCE), uniformity of ε₀ in the line. Awaiting independent verification of §8.3–§8.6.
