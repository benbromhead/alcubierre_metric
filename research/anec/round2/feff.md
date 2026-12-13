# feff.md — task #87 (FEFF, rung M4+): does positive effective gravitational coupling rescue achronal ANEC?

**Answer: no in general, yes in two sectors.** FORMAL: A_F rescues on flat FRW for β ≥ 0 and on all metrics for α = 0 (project `anec-effective-coupling`, plain 57 and paranoid 58 accepted). Counterexample: closed FRW, α < 0, β ≥ 6|α|, Λ-vacuum ripple on de Sitter with F > 0 everywhere and L < π (three numerical parties, computer-assisted enclosure by RefB2; analytic kernel FORMAL in `anec-effective-coupling-ripple`, plain 65 accepted).

## 0. Verdict
Tags as decisions.md item 2. Units 8πG = 1, T^Q = −(α/6)⁽¹⁾H − β⁽³⁾H, H = ȧ/a, X = H² + k/a², Y = Ḣ − k/a², R = 6(Y + 2X), f := 1 − (α/3)R.
1. **Covariant definition (FORMAL clause 1).** With the Schouten tensor P = (Ric − (R/6)g)/2: H3 = 4(P² − (tr P)P + σ₂(P)g) and G = −2((tr P)g − P) (hand, §1). For every metric and null k: (G − T^Q)_kk = f·R_kk + (α/3)∇_k∇_k R + β·H3_kk. Where P = lam·g + c·w⊗w (Ricci with an eigenvalue of multiplicity ≥ 3: all FRW_k, the static mirrors, conformally flat perfect fluids, Einstein points), H3_kk = −4·lam·R_kk, so
   **(G − T^Q)_kk = F·R_kk + (α/3)∇_k∇_k R, F := 1 − (α/3)R − 4β·lam.**
   `A_F[α,β]` := "P is of that type at every point and F > 0". On FRW_k: lam = X/2, F = 1 − 2βX − (α/3)R (Stab's F_eff, Starobinsky 1981 eq. (7)); on the static mirrors dx² + b(x)²h_κ: F_static[α,β] = F_FRW,k=−κ[−α,−β] with H → K = b′/b (VERIFIED sympy, §6 w1). For a general Ricci type the β-term is not proportional to R_kk; there `A_F` is false by definition (the directional reading "∃ c > 0, algebraic part = c·R_kk" is weaker; (5) below holds for it by the same line, the Riccati proofs do not: counter-kernel in §4.4).
2. **Every violator known before this task is rejected by A_F** (§2: FORMAL for cosh and for every on-shell non-static flat FRW member with β ≥ 0; VERIFIED sympy/z3 for the families; numerical for B, K). K′ and Mamaev–Mostepanenko are not in T_anom and have F > 0 on most runs (RefB #308): the rescue needs the matter law "classical part NEC".
3. **FORMAL (Lean; project `anec-effective-coupling`, §5):**
   - (3)/(4) **MC[T_anom α β, A_frw ∧ A_F] is TRUE for every α and every β ≥ 0.** Reason (rigidity, clause 4): an on-shell flat FRW member with F > 0 and one complete null geodesic has ȧ ≡ 0. So the rung is true because the admitted class collapses to Minkowski (RefC: "near-vacuous"). Proof: RefB's Riccati identity (audit-B.md §3.4), re-derived here in cosmic time and formalised (§3.1).
   - (5) **MC[T_anom 0 β, A_F] is TRUE for every β on all metrics of the chart** (pointwise: F·R_kk = S_cl,kk ≥ 0).
   - (6) A_F[α, 2α] rejects the cosh pair for every α > 0; (7) Minkowski is admitted; (2) on `frw a`, A_F ⇔ F_eff > 0 at all times.
   - (8) **β ≤ 0, new:** an on-shell flat FRW member with f > 0 at all times (then F ≥ f > 0) cannot contract in the far past and expand in the far future unless static. Uses a new monotone quantity (§3.2); no completeness hypothesis.
4. **Sharpness (VERIFIED z3, §6 w2).** "F ≥ 0" does not rescue: α > 0, β = 0, a = cosh(2ht)^{1/2}, 4αh² = 1 has N ≡ 0, F ≡ 0 (R ≡ 3/α), a ≥ 1, anec < 0. The strict inequality is load-bearing.
5. **A_F does NOT rescue in general (this file §4.6; re-run by RefB #392 and RefC #393; COMPUTER-ASSISTED PROOF by RefB2 #400 at α = −1/100, β = 9/20: rigorous enclosures π − L ∈ [0.016821002750906, 0.016821002791369], anec ∈ [−0.047064392457, −0.047064392307], F ≥ 0.1004, global existence, local://swarm/r2/audit-B2.md; not Lean).** On closed FRW (k = +1, hemisphere chart of audit-C.md) there are exact solutions with classical part **exactly S_cl = −Λg, Λ = 3X₀ − 3βX₀² + 3αY₀(Y₀ + 2X₀) > 0** (X₀ = 1/a(0)², Y₀ = Ḣ(0) − X₀; NEC marginal, WEC and DEC hold), α < 0, β > 0, F > 0 and f > 1 at all times, a symmetric bounce a → ∞, L = ∫dt/a < π and ∫R_kk dλ < 0. Example α = −0.01, β = 0.45, a(0) = 1, Ḣ(0) = 1.4: Λ = 1.6212, L = π − 0.0168210, anec = −0.0470644, F ∈ [0.1110, 0.2588]. Mechanism: for N ≡ 0, F₀·anec = −∫δF·R_kk dλ (FORMAL kernel, §5b), a second-order effect of a scalaron ripple on closed de Sitter; the first order vanishes (FORMAL kernel).
   - Region (§4.6, script i): with F₀ := 1 − (2β+4α)h² the second-order coefficient of L − π is negative for every tested ratio β/|α| ∈ {6, 10, 13, 20, 50, 200, 1000} and F₀ ≤ 0.25 (down to F₀ = 0.02), positive at F₀ = 0.3 for ratios ≥ 10; it vanishes like |α| as α → 0⁻. Ratio 4: my runs give violations for F₀ ∈ [0.15, 0.3], RefC's scan at ratios ≤ 4 found none: borderline, not claimed. Ratios ≤ 3: no global solution near de Sitter. So **FALSE on {α < 0, β ≥ 6|α|}**, and by the static duality (w1; not re-run by a second party) on {α > 0, β ≤ −6α}. **Update (Feff2, task #105, #562): FORMAL on the sub-band α > 0, 24α ≤ −β ≤ 27.5α**: `anec-effective-coupling-static`, root `MasterConjecture.effective_coupling_static_counterexample`, Challenge sha cb4a2467…d866 (RefB3 SOUND #553), plain id 100 accepted exit 0: ¬MC[T_anom α β, A_F] and ¬MC[T_anom α β, A_F ∧ f > 0] on the static AdS₃-sliced chart (NEC only, WEC fails, not globally hyperbolic).
   - Other sign classes near closed de Sitter: α < 0, β < 0: L > π, anec > 0 (no violation); α > 0: no bounded ripple (the mode operator has no bound state for F₀/α > 0; runs blow up or leave F > 0).
   - Strengthenings (script i): F > 0 ∧ f > 0 ∧ G > 0 ∧ Q > 0 (G = 1 − 2βX − 6αY, Q = F − 4βY, Stab's tensor coefficients) all hold on the small-amplitude violators (α = −0.01, β = 0.45, ε = 0.05: min F 0.137, min Q 0.051, min G 0.097) and do not rescue. What excludes them is smallness: max βX ∈ [0.43, 0.54] on every violator, F₀ ≤ 0.25, i.e. (2β+4α)X ≥ 0.75. A_eff (βX ≪ 1) rejects them all; βX is independent of N (β ∝ N, X_max ≈ 0.43/β ∝ 1/N): curvature radius ≈ 1.5√β, the Flanagan–Wald scale √N·L_p for every N, exactly as for the round-1 bounces. Whether "F ≥ F* " with some F* < 1 (numerically F* ≈ 0.3) rescues beyond this family is OPEN.
6. **Still OPEN (§4):** αβ > 0 outside flat FRW / static plane; 0 < β < 6|α| (α < 0) and its dual; a Lean existence proof for item 5 (needs the hemisphere-chart infrastructure and a verified enclosure); β < 0 on flat FRW beyond (8). Partial results: β < 0 flat FRW, f > 0, under the MC hypotheses: static or a → 0 at one end (hand, INFERENCE); k = −1, β ≥ 0: a strictly decreasing quantity exists, so no on-shell member with F > 0 has a → ∞ at both ends with H, f, ḟ bounded (hand corollary of a VERIFIED identity; explains why every complete K run has F < 0 somewhere); general conformally flat metrics: the kk-equation along one geodesic leaves tr_⊥P free (§4.4).

| (α, β) | flat FRW | static plane (dual) | closed k = +1 / static AdS₃ mirror | other conformally flat |
|---|---|---|---|---|
| α = 0, any β | TRUE, FORMAL (5) | TRUE, FORMAL (5) | TRUE, FORMAL (5) | TRUE, FORMAL (5) (perfect-fluid Ricci type) |
| β = 0, α ≠ 0 | TRUE, FORMAL (3) | TRUE (dual of (3): kernel FORMAL, bridge VERIFIED) | TRUE (hand, §3.3) | TRUE for f > 0 (hand, §3.3; RO2 #381 has a Lean-scratch version with a regular expansion) |
| α < 0, β > 0 | TRUE, FORMAL (3) | no bounce (dual of (8)); rest OPEN | **FALSE for β ≥ 6\|α\| (numerical, closed FRW)** | OPEN |
| α > 0, β < 0 | no bounce, FORMAL (8); rest OPEN | TRUE (dual of (3)) | **FALSE for β ≤ −6α (numerical, by duality)** | OPEN |
| α > 0, β > 0 | TRUE, FORMAL (3) | no bounce (dual of (8)); rest OPEN | OPEN (closed de Sitter is tachyonic: no bounded ripple generically) | OPEN |
| α < 0, β < 0 | no bounce, FORMAL (8); rest OPEN | TRUE (dual of (3)) | OPEN (the second-order formula of §4.6 has the non-violating sign; INFERENCE) | OPEN |

## 1. Covariant form (hand; clause 1 is the Lean version)
Ric = 2P + J g, J = tr P = R/6. Then Ric² − (2/3)R·Ric − ½|Ric|²g + ¼R²g = 4[P² − J P + ½(J² − |P|²)g]: H3 is 4× the second Newton tensor of P, and G = −2(Jg − P). On a null k: H1_kk = 2∇_k∇_kR − 2R·R_kk, H3_kk = 4(|Pk|² − J·P_kk) = −4Σ_i(P_kk P_ii − P_ki²) (i over a screen basis). If P = lam g + c w⊗w: P_kk = c(w·k)², P_ii = lam + c w_i², P_ki = c(w·k)w_i, hence H3_kk = −8 lam P_kk = −4 lam R_kk. RefC's independent hand proof: Ric²(v,v) = (R − 2μ)Ric(v,v), μ = 2 lam + R/6 (board #370).

## 2. A_F on the known witnesses
| witness | class, (α, β) | F | status |
|---|---|---|---|
| cosh (capstone) | k=0, α>0, β=2α | −3 tanh²(ht) ≤ 0 | rejected, FORMAL (6) |
| W (Stab) | k=0, α=3/(5h²), β=2α | −1/5 − (18/5)tanh² < 0 | rejected, VERIFIED w2; FORMAL by (4) |
| RefA family a = cosh(mt)^{h/m} | k=0, α≠0, β+9α>0 | F(0) = 1−2αhm, F(∞) = 1−2βh²−4αh² | {h,m>0, B0≥0, B1≥0, F(0)>0, F(∞)≥0} unsat (z3, w2); FORMAL for β ≥ 0 by (4) |
| static plane family (Master) | α≠0, β+9α<0 | F_FRW[−α,−β] | same z3 statement after (α,β)→(−α,−β) |
| closed cosh a = a₀cosh(ct) (RefC R3) | k=+1, β>α, β+3α>0 | F(0) = 1−2βK−2α(c²+K), F(∞) = 1−2βc²−4αc² | {c²>K>0, N≥0, F(0)≥0, F(∞)≥0} unsat (z3, w2): rejected even with F ≥ 0 |
| static AdS₃ mirror (RefC R4) | β<α, β+3α<0 | dual of the previous line | rejected (w1 duality + w2) |
| VerLit radiation bounce | k=+1, α=0, β>0 | 1 − 2βX = −w < 0 everywhere | rejected (audit-C.md §2) |
| RefB (1+t²)^{3/4} | k=0, α=1 | F(0) = −2 | rejected |
| U (Stab2) | k=0, α=6/h², β=38/h² | < 0 (stability.md §9) | rejected; FORMAL by (4) |
| Minkowski → de Sitter vacuum (this file) | k=0, α,β>0, H: 0 → β^{−1/2} | F_dS = −1 − 4α/β | rejected; INFERENCE (existence not proved) |
| B (round 1) | k=+1, δ=−1/5 | +0.076 at the bounce, −0.2 at the ends | rejected, numerical (stability.md [6]) |
| K (round 1) | k=−1, δ<−1 | sign changes | rejected, numerical |
| K′, Mamaev–Mostepanenko | not in T_anom | > 0 on 16/20 runs (RefB) | admitted by A_F, but outside the matter law |

## 3. Proofs
Flat FRW, cosmic time, N := ρ+p of S_cl = Ein − T^Q (FORMAL in `anec-m2-classification`: S ∈ T_anom(frw a) on shell ⇒ N ≥ 0), f = 1 − 2α(Ḣ+2H²), F = f − 2βH², W := ḟ + 2Hf − (4β/3)H³.
**Identity (VERIFIED by `ring` inside Lean):** N = −2ḢF − (f̈ − Hḟ) and **Ẇ = −N + 3Hḟ**.
3.1 β ≥ 0 (RefB). w := W/(af). Then ẇ + (11/36)a w² = −[N f + (25/36)(ḟ − (22f+7μ)H/25)² + (3/25)(f+μ)(2f−3μ)H²]/(a f²), μ := (4β/3)H². F > 0, β ≥ 0 give f > 0 and 0 ≤ 3μ < 2f, so ẇ ≤ −(11/36)a w². A null geodesic has a(t)·dt/dl constant (M2 lemma `frw_null_geodesic`), so completeness makes ∫₀^t a onto ℝ; then 1/w − (11/36)∫a is monotone where w ≠ 0 and w ≡ 0 follows. W ≡ 0 gives N + 3H²(2f − μ) = 0, so H ≡ 0. In the affine parameter this is RefB's z′ ≤ −(11/36)z².
3.2 β ≤ 0, f > 0 (new). Y := W/a³ satisfies **Ẏ = −[N + 2H²(3f − 2βH²)]/a³ ≤ 0** (no division by f: the only member of the family W·a^p·f^j that is monotone for all m = (4β/3)H²/f < 2, see §4.2), and E := f a² > 0 satisfies Ė = a⁵Y + (4β/3)a²H³. If Y(t₀) < 0 and H ≥ 0 from t₁ on: Ė ≤ a(T)⁵Y(t₀) < 0 for t ≥ T = max(t₀,t₁), contradicting E > 0. Mirror in the past. So Y ≡ 0 and H ≡ 0. (RefC found the same proof independently, #370.)
3.3 β = 0, any metric (hand; not Lean). Along an affinely parametrised null geodesic f(l) := 1 − (α/3)R(Γ(l)) obeys f″ = ∇_k∇_k f, so S_cl,kk = f R_kk − f″ ≥ 0. With f > 0 and φ = f′/f: φ′ + φ² ≤ R_kk, i.e. Rkk[log f] ≥ −2R_kk in the notation of round-1 `conformal_rigidity`, whose clause 2 gives ∫R_kk ≥ 0 when R_kk is integrable (liminf form). Needs f > 0 at every point of Γ: the directional reading is not enough (§4.4).

## 4. What was tried beyond the formal sector
4.1 Searches (math_python, §6 a–d): H(t) = Σ h_i tanh(m_i t) + p t/(τ²+t²) (2–3 components), symmetric bounces, k ∈ {0,±1}, all four sign classes, objective min over t of the normalised N, F, f, completeness and (k=+1) L < π. Best scores are ≤ 0 in all 37 runs; they approach 0 only at the degenerate limits of item 4 (F ≡ 0) and near closed de Sitter (L → π). Limitations: symmetric non-oscillating profiles only, and the k = +1 runs demanded L < 0.99π; the counterexamples of §4.6 oscillate and have π − L ≤ 0.02π, so these searches could not see them (my error of design, found later by perturbation theory).
4.2 β < 0 on flat FRW. With z := W/(af), m = (4β/3)H²/f ≤ 0, r = H/a, σ = ḟ/(fa): z′ = −N/(a²f) − σ² + mσr − (2−m)r² (affine derivative). The quadratic form is indefinite for m < −2−2√3, so RefB's proof stops there. For W·a^{−p}f^{−j} the form is semidefinite iff (√p − √(j(2−m)))² ≤ 3 ≤ (√p + √(j(2−m)))²; only (p,j) = (3,0) works for all m < 2: that is Y. Consequences (hand, INFERENCE): z < 0 with H ≥ 0 gives z′ ≤ −z² (finite-affine blow-up), and Y monotone fixes the sign pattern (+,0,−) of z. Under the MC hypotheses (H/a → 0 at both ends follows from completeness and integrability of R_kk), a non-static solution must have ∫a⁵dt < ∞ at one end, i.e. a → 0 there. For α > 0 such an end contradicts N ≥ 0 (Ḣ > 0 decreasing with (a³Ḧ)˙ ≥ a³Ḣ/α forces |H| to decay exponentially, so a ↛ 0; INFERENCE, hand). For α < 0 no argument. Dead end recorded: z + C√f/a and f^p z do not improve the range (|m| < 26 at best).
4.3 k ≠ 0. With the true conformal factor u = aω(η) (ω″ = −kω), θ = u′/u, ε = 1/a², ν = ω_η/ω, P = 4β/(3fε): z = σ + 2θ − P(r³ + 3kε²r + kνε³) satisfies z′ = −T/f − σ² − 2θ² + P[r⁴ + 6kε²r² + 4kνε³r + kν²ε⁴ − 2ε⁴ + σ(r³ + 3kε²r + kνε³)] (reduces to §3.1 at k = 0, to §3.3 at β = 0). The bracket is not sign-definite for k = ±1. The scale-factor version Y_k = [af′ + 2a′f − (4β/3)(a′³ + 3ka′/a²)]/a³ has Y_k′ = −T/a² − (2/a⁴)B_k, B_{−1} = F(3a′² + ε) + 4βa′²(a′² + ε) ≥ Fε > 0 for β ≥ 0, F > 0 (Y_{−1} strictly decreasing; it tends to 0 at an end where a → ∞ with H, f, ḟ bounded, hence the corollary of §0), B_{+1} indefinite. All three identities: VERIFIED (script v). Closed de Sitter, first order: with y = δY and 𝓛y = α[ÿ + 3hTẏ + 4h²(1−2T²)y] − F₀y ≥ 0, the adjoint identity 𝓛*sech(ht) = −F₀ sech(ht) gives F₀∫y sech ≤ 0: no first-order violation when F₀ > 0.
4.4 General conformally flat g = e^{2w}η (hand, INFERENCE). Along Γ (flat null coordinate s): P_kk = −u″/u, tr_⊥P = e^{−2w}(2w_s w_n − Δ_⊥w), J = tr_⊥P + 2e^{−2w}w_sn. Given w on Γ, the transverse data w_n, Δ_⊥w are free, so the kk-equation on Γ alone is satisfiable with F ≡ 1 and R_kk < 0 whenever αβ ≠ 0; any obstruction must come from NEC in the other directions and at the other points. Perturbatively about Minkowski: first order forces (w + α□w)_kk = 0, second order requires βΔ_⊥V ≥ 3V for V = ∫w_s² ds on every null line, impossible for bounded V when β < 0 and forcing exponential transverse growth when β > 0 (hand, INFERENCE). Directional reading counter-kernel: f linear and negative outside a compact set, concave bump inside, r := f″/f ≤ 0 on the bump, satisfies f r − f″ ≥ 0, f > 0 where r ≠ 0, ∫r < 0; so "∃ c > 0 with algebraic part = c R_kk" does not give §3.3.
4.6 **Counterexample on closed FRW (VERIFIED numerically; scripts e, g, h; Appendix C).** k = +1: N = −2YF + 2α(Ÿ + 3HẎ + 4Y(Ḣ − H²)) (equal to RefC's tensor-derived N = Y(−2 + 4βX + 16α/a²) + α(2Ÿ + 6HẎ + 12Y²), #370), F = 1 − 2βX − 2α(Y + 2X) (w1). Solve N = 0 as a third-order ODE for H with a(0) = 1, H(0) = 0, Ḣ(0) = 1 + ε, Ḧ(0) = 0 (ε = 0 is de Sitter, h = 1); for α < 0 the expanding branch is attracted to de Sitter, the solution is time-symmetric. Output (DOP853, rtol 1e−12; L − π, anec = −2∫(Y/a)dt, range of F, min f):
   - α = −0.01, β = 0.45: ε = +0.05: −4.559e−4, −1.190e−3, [0.137, 0.158], 1.039; ε = +0.2: −5.558e−3, −1.496e−2, [0.127, 0.205], 1.036; ε = +0.4: −1.682e−2, −4.706e−2, [0.111, 0.259], 1.032.
   - α = −0.02, β = 0.45, ε = +0.4: −1.318e−2, −5.021e−2, [0.142, 0.334], 1.061. α = −0.0531, β = 0.5312 (ratio 10), ε = +0.3: −3.29e−2, −1.11e−1, min F 0.095. α = −0.0004, β = 0.4259 (ratio 1000), ε = +0.3: −4.45e−4, −1.23e−3, min F 0.140.
   - Checks: ∫F·R_kk dλ = −3e−17 … +2e−16 (it must vanish for N ≡ 0 and a symmetric solution); DOP853, LSODA, Radau give L − π = −1.651817e−3, anec = −4.357792e−3 at (−0.01, 0.45, ε = 0.1); the deficit scales as ε² (−4.6e−4 at 0.05, −5.6e−3 at 0.2); asymmetric data Ḧ(0) = 0.3: L − π = −1.11e−3.
   - No violation: β ≤ 0.3 at α = −0.01 (L > π), F₀ = 0.3 and 0.5 at every ratio (L > π; for F₀ = 0.3 the integral over the whole line is negative but the geodesic leaves the hemisphere, so it is not achronal); ratios ≤ 4 at F₀ = 0.15 blow up. Some ε < 0 runs reach F = 0 and blow up: discarded.
   - Why second order (hand; first-order identity VERIFIED in script v): T = F R_kk − f″ ≡ 0 gives ∫F R_kk dλ = 0, so F₀∫R_kk = −∫δF R_kk = −(2/F₀)·…, i.e. anec = −(2/F₀)∫[(2β+4α)δX·Y + 2αY²]dt/a with δX = 2∫HY. For α < 0 the Y² term is positive; the cross term wins when (2β+4α)h² is close to 1. At 2βh² = 1 the odd mode is elementary: Y₁ = ε·tanh(ht)·sech³(ht) (μ = F₀/(|α|h²) = 4).
   - What is missing for a formal disproof (decision 4): (a) the hemisphere-chart infrastructure in Lean (k = +1 tensor reduction, ConfFlat map, geodesic, achronality: Master2's stage 2b builds it for a = a₀cosh(ct)); (b) either a rigorous enclosure of one of these ODE solutions (as round-1 Theorem B) or a closed-form a(t) with N ≥ 0, F > 0, L < π. A search in a = a₀(cosh t + b₁ sech t + b₂ sech³ t) found none (script f: it converges to de Sitter); closed forms without the oscillating ripple cannot work near de Sitter because N₁ ≥ 0, N₁ ≢ 0 forces L > π at first order.
4.5 Remainder, stated as tasks: (0) independent verification and formalisation of §4.6; (i) Lean bridge for the static plane (tensor reduction exists in `anec-m2-classification`; needs `stat` analogues of `Nfun_nonneg_of_mem` and `frw_null_geodesic`); (ii) §3.3 in Lean (chain rule for R∘Γ on a general smooth g); (iii) β < 0 flat FRW: the α < 0 collapsing end; (iv) k = ±1; (v) inhomogeneous conformally flat metrics (Stephani class ψ = A(t) + γr² first: there f = f₀(t) + 2αγ(A″+2γ)r² and NEC at large r needs αA⁗ ≤ 0).

## 5. Lean record (FORMAL)
Ledger: `proof_create_project` → `anec-effective-coupling`, challenge sha256 1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590, root `MasterConjecture.effective_coupling_rung`. `proof_submit_lemma`: **accepted, stage proved**, axioms [propext, Classical.choice, Quot.sound] (4th call; the first three returned "Declaration audit did not complete (rc=-15)" while the shared Lean memory stood at 22 of 25 GB; the same source was accepted once the load dropped to 14 GB). `proof_verify` plain id 57: **accepted, exit_code 0**, kernels nanoda, lean-default; solution sha256 c8a4109196d29c85099c5c9ed84616736954ee8ad66aa8f81797c251d149e2dc. `proof_verify` paranoid id 58: **accepted, exit_code 0**, kernels nanoda, lean-default, leanchecker-paranoid, lean4lean, con-leche, con-ron.
Statement audit: RefC SOUND (#370) on the exact text of Appendix A (sha256 1407629e2791b3a241779e404cda895c3b3183f6447c6b367160d25eb1f5b590; lines 1–222 byte-identical to `anec-master-conjecture` Challenge lines 1–222, checked by script). RefC's wording notes are in §0 items 1, 3.
Checks (`lean_check`, rel_path `src/Scratch_r2_feff.lean`): Challenge 0 errors, 1 `sorry` warning; full source (1570 lines) `error_count 0, sorry_count 0`, 13.5 s; `#print axioms effective_coupling_rung` → `[propext, Classical.choice, Quot.sound]`; examples: `A_F (1/10) (1/10) (frw Real.exp) S` holds, `¬ A_F 1 1 (frw Real.exp) S`.
Certifies: clauses (1)–(8) as read in §0, for the chart formalism of the Master interface. Does NOT certify: that T^Q is a quantum stress tensor (decision 7); anything in the OPEN column of §0; metrics whose Ricci tensor is not of perfect-fluid type; the non-Lean rows of §2; that the hypotheses of (8) cover all flat FRW histories.
Source layout of `src/Main.lean`: prelude (222 lines) + Appendix A definitions + 532 lines copied verbatim from `anec-m2-classification` `src/Main.lean` (its lines 249–526, 617–655, 822–823, 1166–1218, 1411–1444, 2711–2825: FRW tensor reduction, cosh Hubble lemmas, `isSpacetime_frw`, `Nfun`, `Nfun_nonneg_of_mem`, `frw_null_geodesic`) + Appendix B.
Lean errors met and fixed: `HasDerivAt.congr_deriv` needs the function in the exact combinator shape (define `fd` with `4 * (H t * H1 t)`); `(a ^ 3) t` must be unfolded with `Pi.pow_apply` before `field_simp`; sign of one `linear_combination` coefficient. No dead-end strategy in Lean.

### 5b. Second kernel `anec-effective-coupling-ripple` (root `EffCouplingRipple.ripple_kernel`, Appendix D)
Ledger: `proof_create_project` → `anec-effective-coupling-ripple`, challenge sha256 fbc94533a1f70eedc5aa64f46812ed6d9d57e6cad8f1601d138b9b6b10abb9de (RefC SOUND #399 on that text). `proof_submit_lemma`: **accepted, stage proved**, axioms [propext, Classical.choice, Quot.sound] (7th call; six calls died in the declaration audit with rc=-15 while the shared Lean memory was at 25–31 GB; source unchanged). `proof_verify` plain id 65 (started after the acceptance; id 63, started before it on the same source, gave the same verdict): **accepted, exit_code 0**, kernels nanoda, lean-default; solution sha256 9da18a26f60d751a60362acfae0c1859029d3532ce91fada8e57ff25104ca130. Scratch check: 0 errors, 0 sorry, 5.9 s; `#print axioms` standard. No paranoid run by me. RefC re-checked the final source (sha 9da18a26 = ledger, clean, axioms standard; #522); RefC's paranoid run id 75 stalled (comparator died about 11:20, the ledger row stays "running" and blocks a new run): paranoid NOT obtained, pending a server-side reset of row 75.
Statement: (I) if f₁ has derivative F·r on ℝ (null-null vacuum equation F·R_kk = f″ with f₁ = f′), f₁ → 0 at ±∞ and F·r, r are integrable, then ∫F r = 0 and F₀∫r = −∫(F − F₀)r for every constant F₀. (II) for 𝓛y = α(ÿ + 3h tanh(ht)ẏ + 4h²(1 − 2tanh²(ht))y) − F₀y and every y whose boundary term (ẏ + 4h tanh(ht) y)/cosh(ht) vanishes at ±∞: ∫𝓛y/cosh(ht) = −F₀∫y/cosh(ht); hence 𝓛y ≥ 0, F₀ > 0 give ∫y/cosh(ht) ≤ 0. (III) with y = ξ̈ + 2h²ξ/cosh²(ht): ∫y/cosh(ht) = h²∫ξ/cosh(ht). Reading: (II)+(III) say that about closed de Sitter with F₀ > 0 the first-order change of L = ∫dt/a, −h∫ξ/cosh(ht), is ≥ 0 under first-order NEC; (I) says the violation of item 5 is of second order. Does NOT certify: that `Lin` is the linearisation of N (sympy: script v and the identity N = −2YF + 2α(Ÿ + 3HẎ + 4Y(Ḣ − H²))), existence of the solutions of §4.6 (numerics, three parties), anything about the hemisphere chart.

## 6. Scripts (math_python; `/tmp/r2_87_<x>.py`, deleted at task end)
a, a1: tanh-polynomial flat profiles (first run timed out at 120 s; rerun 2.7 s). b: vacuum bounce ODE, α=1, β=−B: y = Ḣ never reaches 0, min y → 0 only as Ḣ(0) → 1/(2α) (i.e. f(0) → 0). c1–c3, d1–d4: the 37 searches of §4.1. v: sympy residual 0 for the Y_k identity (k = 0, ±1), B_{−1}, the general-k z′ identity (random test functions, 30 digits), the adjoint identity of §4.3, H3 = 4T₂(P) and G = −2(Jg − P). w1: Schouten type and F on FRW_k and static charts (`Sch − lam g − c w w = ZERO` five times). e, g, h: §4.6 runs (Appendix C). i: ρ_cl for k = +1 by a linear solve (`c1 = −18, c2 = −6, c3 = 3, c4 = 6`: ρ_cl = 3X − 3βX² + α(−18H²Y − 6HẎ + 3Y² + 6Y/a²), equal to RefC's #393), the table of second-order coefficients (L − π)/ε² over 11 ratios × 7 values of F₀, the variants F, Q, G, βX, and the other sign classes. f: closed-form family search (de Sitter only). w2: z3 `unsat` for the two families; `sat` for F ≥ 0 at m = 2, h = 1, α = 1/4, β = 0 (item 4); W and cosh closed forms.

**MC[T_anom, A_F]: TRUE on {α = 0, all β: all metrics} (FORMAL) and on flat FRW charts for {β ≥ 0, all α} (FORMAL; static plane for β ≤ 0 by the same kernel and a sympy-verified duality; β = 0 on all metrics with f > 0 by hand proof) / FALSE on {α < 0, β ≥ 6|α|} (exact Λ-vacuum solutions on the closed k = +1 hemisphere chart: computer-assisted proof at (−1/100, 9/20) by RefB2, numerical by three parties at the other ratios; analytic kernel FORMAL; existence and chart chain not Lean) and, by the static AdS₃ duality, on {α > 0, β ≤ −6α} (sympy identity, not re-run by a second party) / OPEN on the rest of {αβ ≠ 0} outside the flat sectors.**

## Appendix A. Challenge text after the Master prelude (sha256 of the whole Challenge 1407629e…b590)
```lean
/-! ### Rung M4+: positive effective gravitational coupling `A_F` -/

/-- Admissibility criterion "the metric is a spatially flat FRW metric of the chart". -/
def A_frw : Admissibility := fun g _ =>
  ∃ a : ℝ → ℝ, ContDiff ℝ ∞ a ∧ (∀ t, 0 < a t) ∧ g = frw a

/-- Schouten tensor `P_ab = (R_ab - (R/6) g_ab) / 2`. -/
def Sch (g : Metric) (x : Pt) (i j : Fin 4) : ℝ := (Ric g x i j - scal g x / 6 * g x i j) / 2

/-- `P_ab = lam g_ab + c w_a w_b` at `x`: the Schouten tensor (equivalently the Ricci tensor) has
an eigenvalue `lam` of multiplicity at least three ("perfect-fluid type"; `c = 0` or `w = 0` at
Einstein points). -/
def SchDeg (g : Metric) (x : Pt) (lam c : ℝ) (w : Fin 4 → ℝ) : Prop :=
  ∀ i j : Fin 4, Sch g x i j = lam * g x i j + c * w i * w j

/-- **Positive effective gravitational coupling `A_F[α, β]`**: at every point the Schouten tensor
is of the form `lam g + c w ⊗ w`, and `F := 1 - (α/3) R - 4 β lam > 0`. By clause (1) of the
theorem below, `F` is the coefficient of `R_ab k^a k^b` in the null-null component of
`G_ab - T^Q_ab`; on flat FRW it is `1 - 2βH² - (α/3)R` (clause (2)). The predicate does not depend
on the stress tensor. -/
def A_F (α β : ℝ) : Admissibility := fun g _ =>
  ∀ x : Pt, ∃ (lam c : ℝ) (w : Fin 4 → ℝ), SchDeg g x lam c w ∧
    0 < 1 - α / 3 * scal g x - 4 * β * lam

/-- Hubble rate `H = ȧ/a` of a scale factor `a(t)` (cosmic time). -/
def hub (a : ℝ → ℝ) (t : ℝ) : ℝ := deriv a t / a t

/-- The effective coupling on flat FRW: `F_eff = 1 - 2βH² - 2α(Ḣ + 2H²) = 1 - 2βH² - (α/3)R`.
For `β = 0` it is `f := 1 - (α/3)R`. -/
def Feff (α β : ℝ) (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * hub a t ^ 2 - 2 * α * (deriv (hub a) t + 2 * hub a t ^ 2)

/-- **Rung M4+ of the Master Conjecture: positive effective gravitational coupling.**
(1) Meaning of `F`: where the Schouten tensor is `lam g + c w ⊗ w`, the null-null component of
`G_ab - T^Q_ab[α, β]` is `F · R_kk + (α/3) k^a k^b ∇_a ∇_b R` with `F = 1 - (α/3)R - 4β lam`.
(2) On a flat FRW metric, `A_F[α, β]` holds iff `F_eff = 1 - 2βH² - 2α(Ḣ + 2H²) > 0` at all times.
(3) For every `α` and every `β ≥ 0`: `MC[T_anom α β, A_frw ∧ A_F[α, β]]` is true.
(4) Rigidity behind (3): for `β ≥ 0`, a flat FRW metric that carries a member of `T_anom α β`
solving the Einstein equation, satisfies `A_F[α, β]` and has a complete null geodesic is static
(`ȧ ≡ 0`: Minkowski space).
(5) For `α = 0` and every `β`: `MC[T_anom 0 β, A_F[0, β]]` is true (all metrics of the chart).
(6) `A_F[α, 2α]` rejects the cosh bounce of rung M2 for every `α > 0`.
(7) `A_frw` and `A_F[α, β]` admit Minkowski space.
(8) For `β ≤ 0`: a flat FRW metric carrying a member of `T_anom α β` that solves the Einstein
equation and has `f = 1 - (α/3)R > 0` at all times cannot contract in the far past and expand in
the far future unless it is static. -/
theorem effective_coupling_rung :
    -- (1) F is the coefficient of R_kk in the null-null field equation
    (∀ (α β : ℝ) (g : Metric) (x : Pt) (lam c : ℝ) (w v : Fin 4 → ℝ), IsSpacetime g →
      SchDeg g x lam c w → ∑ i, ∑ j, g x i j * v i * v j = 0 →
      ∑ i, ∑ j, (Ein g x i j - TQ α β g x i j) * v i * v j =
        (1 - α / 3 * scal g x - 4 * β * lam) * ∑ i, ∑ j, Ric g x i j * v i * v j
          + α / 3 * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j) ∧
    -- (2) A_F on flat FRW
    (∀ (α β : ℝ) (a : ℝ → ℝ) (S : Stress), ContDiff ℝ ∞ a → (∀ t, 0 < a t) →
      (A_F α β (frw a) S ↔ ∀ t, 0 < Feff α β a t)) ∧
    -- (3) the rung on flat FRW charts, β ≥ 0
    (∀ α β : ℝ, 0 ≤ β → MC (T_anom α β) (fun g S => A_frw g S ∧ A_F α β g S)) ∧
    -- (4) rigidity
    (∀ (α β : ℝ) (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt), 0 ≤ β → ContDiff ℝ ∞ a →
      (∀ t, 0 < a t) → S ∈ T_anom α β (frw a) → FieldEq (frw a) S → A_F α β (frw a) S →
      IsCompleteGeodesic (frw a) Γ → IsNull (frw a) Γ → ∀ t, deriv a t = 0) ∧
    -- (5) α = 0, all metrics
    (∀ β : ℝ, MC (T_anom 0 β) (A_F 0 β)) ∧
    -- (6) the cosh bounce is rejected
    (∀ (α : ℝ) (S : Stress), 0 < α → ¬ A_F α (2 * α) (frw (aC α)) S) ∧
    -- (7) Minkowski space is admitted
    (∀ (α β : ℝ) (S : Stress),
      A_frw (frw (fun _ => 1)) S ∧ A_F α β (frw (fun _ => 1)) S) ∧
    -- (8) β ≤ 0: no bounce with positive scalar coupling
    (∀ (α β : ℝ) (a : ℝ → ℝ) (S : Stress), β ≤ 0 → ContDiff ℝ ∞ a → (∀ t, 0 < a t) →
      S ∈ T_anom α β (frw a) → FieldEq (frw a) S → (∀ t, 0 < Feff α 0 a t) →
      (∃ t₁ : ℝ, ∀ t, t₁ ≤ t → 0 ≤ deriv a t) → (∃ t₂ : ℝ, ∀ t, t ≤ t₂ → deriv a t ≤ 0) →
      ∀ t, deriv a t = 0) := by
  sorry

end MasterConjecture
```

## Appendix B. New proof source (follows the copied M2 lemmas in `src/Main.lean`)
```lean/-! ### Kernel: weighted Riccati inequality and flat-FRW effective-coupling rigidity -/

/-- If `w' ≤ -c a w²` on the whole line (`c > 0`, `a > 0` continuous) and the primitive of `a`
takes every real value, then `w ≡ 0`. -/
theorem riccati_weight {w w' a : ℝ → ℝ} {c : ℝ} (hc : 0 < c)
    (hw : ∀ t, HasDerivAt w (w' t) t) (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hineq : ∀ t, w' t ≤ -c * a t * w t ^ 2)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) : ∀ t, w t = 0 := by
  set A : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, a s with hA
  have hAd : ∀ t, HasDerivAt A (a t) t := fun t => (ha.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hAmono : StrictMono A :=
    strictMono_of_deriv_pos (fun t => by rw [(hAd t).deriv]; exact hapos t)
  have hwanti : Antitone w := antitone_of_deriv_nonpos (fun t => (hw t).differentiableAt)
    (fun t => by
      rw [(hw t).deriv]
      have h1 := hineq t
      have h2 : 0 ≤ c * a t * w t ^ 2 := mul_nonneg (mul_nonneg hc.le (hapos t).le) (sq_nonneg _)
      linarith)
  have hψd : ∀ t, w t ≠ 0 → HasDerivAt (fun t => (w t)⁻¹ - c * A t)
      (-w' t / w t ^ 2 - c * a t) t := fun t ht => ((hw t).inv ht).sub ((hAd t).const_mul c)
  have hψnn : ∀ t, w t ≠ 0 → 0 ≤ -w' t / w t ^ 2 - c * a t := fun t ht => by
    have hw2 : 0 < w t ^ 2 := by positivity
    have h1 := hineq t
    rw [sub_nonneg, le_div_iff₀ hw2]
    linarith
  intro t0
  by_contra hne
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · have hlt : ∀ t, t0 ≤ t → w t < 0 := fun t ht => lt_of_le_of_lt (hwanti ht) hneg
    have hψ : MonotoneOn (fun t => (w t)⁻¹ - c * A t) (Set.Ici t0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici t0)
      · intro t ht
        exact (hψd t (hlt t ht).ne).continuousAt.continuousWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        exact (hψd t (hlt t ht.le).ne).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hψd t (hlt t ht.le).ne).deriv]
        exact hψnn t (hlt t ht.le).ne
    obtain ⟨t1, ht1⟩ := hsurj (A t0 - (w t0)⁻¹ / c + 1)
    have hinv0 : (w t0)⁻¹ < 0 := inv_lt_zero.mpr hneg
    have hA1 : A t0 < A t1 := by
      have : A t1 = A t0 - (w t0)⁻¹ / c + 1 := ht1
      have h3 : (w t0)⁻¹ / c < 0 := div_neg_of_neg_of_pos hinv0 hc
      linarith
    have h01 : t0 ≤ t1 := (hAmono.lt_iff_lt.mp hA1).le
    have hm := hψ (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr h01) h01
    simp only at hm
    have hinv1 : (w t1)⁻¹ < 0 := inv_lt_zero.mpr (hlt t1 h01)
    have e : c * A t1 = c * A t0 - (w t0)⁻¹ + c := by
      have : A t1 = A t0 - (w t0)⁻¹ / c + 1 := ht1
      rw [this]; field_simp
    linarith
  · have hgt : ∀ t, t ≤ t0 → 0 < w t := fun t ht => lt_of_lt_of_le hpos (hwanti ht)
    have hψ : MonotoneOn (fun t => (w t)⁻¹ - c * A t) (Set.Iic t0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Iic t0)
      · intro t ht
        exact (hψd t (hgt t ht).ne').continuousAt.continuousWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        exact (hψd t (hgt t ht.le).ne').differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        rw [(hψd t (hgt t ht.le).ne').deriv]
        exact hψnn t (hgt t ht.le).ne'
    obtain ⟨t1, ht1⟩ := hsurj (A t0 - (w t0)⁻¹ / c - 1)
    have hinv0 : 0 < (w t0)⁻¹ := inv_pos.mpr hpos
    have hA1 : A t1 < A t0 := by
      have : A t1 = A t0 - (w t0)⁻¹ / c - 1 := ht1
      have h3 : 0 < (w t0)⁻¹ / c := div_pos hinv0 hc
      linarith
    have h10 : t1 ≤ t0 := (hAmono.lt_iff_lt.mp hA1).le
    have hm := hψ (Set.mem_Iic.mpr h10) (Set.mem_Iic.mpr le_rfl) h10
    simp only at hm
    have hinv1 : 0 < (w t1)⁻¹ := inv_pos.mpr (hgt t1 h10)
    have e : c * A t1 = c * A t0 - (w t0)⁻¹ - c := by
      have : A t1 = A t0 - (w t0)⁻¹ / c - 1 := ht1
      rw [this]; field_simp
    linarith

/-- **Flat-FRW rigidity under positive effective coupling** (ODE kernel; `β ≥ 0`).
`H = ȧ/a`, `N = ρ + p` of the classical part, `F = 1 - 2βH² - 2α(Ḣ + 2H²)`.
If `N ≥ 0` and `F > 0` at all times and the affine parameter `∫ a dt` of null geodesics is
onto `ℝ`, then `H ≡ 0`. -/
theorem feff_rigidity_kernel {α β : ℝ} (hβ : 0 ≤ β) {a H H1 H2 H3 : ℝ → ℝ}
    (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hH : ∀ t, HasDerivAt H (H1 t) t) (hH1 : ∀ t, HasDerivAt H1 (H2 t) t)
    (hH2 : ∀ t, HasDerivAt H2 (H3 t) t)
    (hN : ∀ t, 0 ≤ -2 * H1 t + 4 * β * H t ^ 2 * H1 t
      + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t))
    (hF : ∀ t, 0 < 1 - 2 * β * H t ^ 2 - 2 * α * (H1 t + 2 * H t ^ 2))
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) : ∀ t, H t = 0 := by
  set f : ℝ → ℝ := fun t => 1 - 2 * α * (H1 t + 2 * H t ^ 2) with hf
  set fd : ℝ → ℝ := fun t => -2 * α * (H2 t + 4 * (H t * H1 t)) with hfd
  set W : ℝ → ℝ := fun t => fd t + 2 * H t * f t - 4 * β / 3 * H t ^ 3 with hW
  set N : ℝ → ℝ := fun t => -2 * H1 t + 4 * β * H t ^ 2 * H1 t
      + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t) with hNdef
  have hμ : ∀ t, 0 ≤ 4 * β / 3 * H t ^ 2 := fun t => by positivity
  have hfpos : ∀ t, 0 < f t := fun t => by
    have h1 := hF t
    have h2 : 0 ≤ 2 * β * H t ^ 2 := by positivity
    simp only [hf]; linarith
  have hμf : ∀ t, 3 * (4 * β / 3 * H t ^ 2) < 2 * f t := fun t => by
    have h1 := hF t
    simp only [hf]; linarith
  have dfd : ∀ t, HasDerivAt f (fd t) t := fun t => by
    have := (((hH1 t).add (((hH t).pow 2).const_mul 2)).const_mul (2 * α)).const_sub 1
    refine this.congr_deriv ?_
    simp only [hfd]; ring
  have dfdd : ∀ t, HasDerivAt fd (-2 * α * (H3 t + 4 * H1 t ^ 2 + 4 * H t * H2 t)) t := fun t =>
    (((hH2 t).add (((hH t).mul (hH1 t)).const_mul 4)).const_mul (-2 * α)).congr_deriv (by ring)
  have dW : ∀ t, HasDerivAt W (-(N t) + 3 * H t * fd t) t := fun t =>
    (((dfdd t).add (((hH t).const_mul 2).mul (dfd t))).sub
      (((hH t).pow 3).const_mul (4 * β / 3))).congr_deriv (by simp only [hNdef, hf, hfd]; ring)
  set w : ℝ → ℝ := fun t => W t / (a t * f t) with hwdef
  have haf : ∀ t, a t * f t ≠ 0 := fun t => (mul_pos (hapos t) (hfpos t)).ne'
  have dw : ∀ t, HasDerivAt w
      (((-(N t) + 3 * H t * fd t) * (a t * f t) - W t * (H t * a t * f t + a t * fd t))
        / (a t * f t) ^ 2) t := fun t => (dW t).div ((hda t).mul (dfd t)) (haf t)
  have key : ∀ t, ((-(N t) + 3 * H t * fd t) * (a t * f t)
      - W t * (H t * a t * f t + a t * fd t)) / (a t * f t) ^ 2
      ≤ -(11 / 36) * a t * w t ^ 2 := fun t => by
    have hat := hapos t
    have hft := hfpos t
    have hNt : 0 ≤ N t := hN t
    have h1 := hμ t
    have h2 := hμf t
    have e : ((-(N t) + 3 * H t * fd t) * (a t * f t)
        - W t * (H t * a t * f t + a t * fd t)) / (a t * f t) ^ 2
        + 11 / 36 * a t * w t ^ 2
        = -(N t * f t + 25 / 36 * (fd t - (22 * f t + 7 * (4 * β / 3 * H t ^ 2)) * H t / 25) ^ 2
            + 3 / 25 * (f t + 4 * β / 3 * H t ^ 2) * (2 * f t - 3 * (4 * β / 3 * H t ^ 2))
              * H t ^ 2) / (a t * f t ^ 2) := by
      simp only [hwdef, hW]
      field_simp
      ring
    have hnum : 0 ≤ N t * f t
        + 25 / 36 * (fd t - (22 * f t + 7 * (4 * β / 3 * H t ^ 2)) * H t / 25) ^ 2
        + 3 / 25 * (f t + 4 * β / 3 * H t ^ 2) * (2 * f t - 3 * (4 * β / 3 * H t ^ 2))
          * H t ^ 2 := by
      have t1 : 0 ≤ N t * f t := mul_nonneg hNt hft.le
      have t2 : 0 ≤ 3 / 25 * (f t + 4 * β / 3 * H t ^ 2) * (2 * f t - 3 * (4 * β / 3 * H t ^ 2))
          * H t ^ 2 := by
        apply mul_nonneg _ (sq_nonneg _)
        apply mul_nonneg
        · apply mul_nonneg (by norm_num); linarith
        · linarith
      positivity
    have hden : 0 < a t * f t ^ 2 := by positivity
    have : ((-(N t) + 3 * H t * fd t) * (a t * f t)
        - W t * (H t * a t * f t + a t * fd t)) / (a t * f t) ^ 2
        + 11 / 36 * a t * w t ^ 2 ≤ 0 := by
      rw [e]
      exact div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hnum) hden.le
    linarith
  have hw0 := riccati_weight (c := 11 / 36) (by norm_num) dw ha hapos key hsurj
  have hW0 : ∀ t, W t = 0 := fun t => by
    have h := hw0 t
    simp only [hwdef] at h
    rcases div_eq_zero_iff.mp h with h | h
    · exact h
    · exact absurd h (haf t)
  intro t
  have hWd : -(N t) + 3 * H t * fd t = 0 := by
    have e : W = fun _ => 0 := funext hW0
    have h1 : HasDerivAt W 0 t := by rw [e]; exact hasDerivAt_const t 0
    exact (dW t).unique h1
  have hWt := hW0 t
  simp only [hW] at hWt
  have hNt : 0 ≤ N t := hN t
  have h2 := hμf t
  have hft := hfpos t
  have h1 := hμ t
  have hfd' : fd t = -(2 * H t * f t) + 4 * β / 3 * H t ^ 3 := by linarith
  have hsq : N t + 3 * H t ^ 2 * (2 * f t - 4 * β / 3 * H t ^ 2) = 0 := by
    rw [hfd'] at hWd
    linarith [hWd]
  have hpos2 : 0 < 2 * f t - 4 * β / 3 * H t ^ 2 := by linarith
  have hH2 : H t ^ 2 = 0 := by
    by_contra hne
    have hp : 0 < H t ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm hne)
    have := mul_pos (mul_pos (by norm_num : (0:ℝ) < 3) hp) hpos2
    linarith
  exact pow_eq_zero_iff (two_ne_zero) |>.mp hH2

/-- **No bounce for `β ≤ 0` under positive scalar coupling** (ODE kernel).
`f = 1 - 2α(Ḣ + 2H²)`. If `N ≥ 0`, `f > 0` at all times, `H ≥ 0` in the far future and `H ≤ 0` in
the far past, then `H ≡ 0`. The quantity `Y = (ḟ + 2Hf - (4β/3)H³)/a³` is non-increasing, and
`E = f a²` would become negative. -/
theorem no_bounce_kernel {α β : ℝ} (hβ : β ≤ 0) {a H H1 H2 H3 : ℝ → ℝ}
    (hapos : ∀ t, 0 < a t) (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hH : ∀ t, HasDerivAt H (H1 t) t) (hH1 : ∀ t, HasDerivAt H1 (H2 t) t)
    (hH2 : ∀ t, HasDerivAt H2 (H3 t) t)
    (hN : ∀ t, 0 ≤ -2 * H1 t + 4 * β * H t ^ 2 * H1 t
      + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t))
    (hfp : ∀ t, 0 < 1 - 2 * α * (H1 t + 2 * H t ^ 2))
    (hfut : ∃ t₁ : ℝ, ∀ t, t₁ ≤ t → 0 ≤ H t) (hpast : ∃ t₂ : ℝ, ∀ t, t ≤ t₂ → H t ≤ 0) :
    ∀ t, H t = 0 := by
  set f : ℝ → ℝ := fun t => 1 - 2 * α * (H1 t + 2 * H t ^ 2) with hf
  set fd : ℝ → ℝ := fun t => -2 * α * (H2 t + 4 * (H t * H1 t)) with hfd
  set W : ℝ → ℝ := fun t => fd t + 2 * H t * f t - 4 * β / 3 * H t ^ 3 with hW
  set N : ℝ → ℝ := fun t => -2 * H1 t + 4 * β * H t ^ 2 * H1 t
      + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t) with hNdef
  have dfd : ∀ t, HasDerivAt f (fd t) t := fun t => by
    have := (((hH1 t).add (((hH t).pow 2).const_mul 2)).const_mul (2 * α)).const_sub 1
    refine this.congr_deriv ?_
    simp only [hfd]; ring
  have dfdd : ∀ t, HasDerivAt fd (-2 * α * (H3 t + 4 * H1 t ^ 2 + 4 * H t * H2 t)) t := fun t =>
    (((hH2 t).add (((hH t).mul (hH1 t)).const_mul 4)).const_mul (-2 * α)).congr_deriv (by ring)
  have dW : ∀ t, HasDerivAt W (-(N t) + 3 * H t * fd t) t := fun t =>
    (((dfdd t).add (((hH t).const_mul 2).mul (dfd t))).sub
      (((hH t).pow 3).const_mul (4 * β / 3))).congr_deriv (by simp only [hNdef, hf, hfd]; ring)
  have ha3 : ∀ t, a t ^ 3 ≠ 0 := fun t => (pow_pos (hapos t) 3).ne'
  set Y : ℝ → ℝ := fun t => W t / a t ^ 3 with hY
  have dY : ∀ t, HasDerivAt Y
      (-(N t + 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2)) / a t ^ 3) t := fun t => by
    have h := (dW t).div ((hda t).pow 3) (ha3 t)
    refine h.congr_deriv ?_
    have hat := (hapos t).ne'
    simp only [hW, Pi.pow_apply]
    push_cast
    field_simp
    ring
  have hdiss : ∀ t, 0 ≤ N t + 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2) := fun t => by
    have h1 : 0 ≤ N t := hN t
    have h2 : 0 < f t := hfp t
    have h3 : 0 ≤ -(2 * β) * H t ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
    have h4 : 0 ≤ 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2) :=
      mul_nonneg (by positivity) (by linarith)
    linarith
  have hYanti : Antitone Y := antitone_of_deriv_nonpos (fun t => (dY t).differentiableAt)
    (fun t => by
      rw [(dY t).deriv]
      exact div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (hdiss t)) (pow_pos (hapos t) 3).le)
  set E : ℝ → ℝ := fun t => f t * a t ^ 2 with hE
  have dE : ∀ t, HasDerivAt E (a t ^ 5 * Y t + 4 * β / 3 * a t ^ 2 * H t ^ 3) t := fun t => by
    have h := (dfd t).mul ((hda t).pow 2)
    refine h.congr_deriv ?_
    have hat := (hapos t).ne'
    simp only [hY, hW, Pi.pow_apply]
    push_cast
    field_simp
    ring
  have hEpos : ∀ t, 0 < E t := fun t => mul_pos (hfp t) (pow_pos (hapos t) 2)
  have hEcont : Continuous E := continuous_iff_continuousAt.2 fun t => (dE t).continuousAt
  have hacont : Continuous a := continuous_iff_continuousAt.2 fun t => (hda t).continuousAt
  -- Y ≥ 0 everywhere
  have hYnn : ∀ t, 0 ≤ Y t := by
    intro t0
    by_contra hneg
    push_neg at hneg
    obtain ⟨t1, ht1⟩ := hfut
    set T := max t0 t1 with hT
    have haMono : MonotoneOn a (Set.Ici T) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici T) hacont.continuousOn
      · exact fun t _ => (hda t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hda t).deriv]
        exact mul_nonneg (ht1 t (le_trans (le_max_right _ _) ht.le)) (hapos t).le
    have hbound : ∀ t ∈ interior (Set.Ici T), deriv E t ≤ a T ^ 5 * Y t0 := by
      intro t ht
      rw [interior_Ici] at ht
      rw [(dE t).deriv]
      have hH0 : 0 ≤ H t := ht1 t (le_trans (le_max_right _ _) ht.le)
      have hY1 : Y t ≤ Y t0 := hYanti (le_trans (le_max_left _ _) ht.le)
      have ha5 : a T ^ 5 ≤ a t ^ 5 :=
        pow_le_pow_left₀ (hapos T).le (haMono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr ht.le) ht.le) 5
      have k1 : a t ^ 5 * Y t ≤ a t ^ 5 * Y t0 :=
        mul_le_mul_of_nonneg_left hY1 (pow_pos (hapos t) 5).le
      have k2 : a t ^ 5 * Y t0 ≤ a T ^ 5 * Y t0 := mul_le_mul_of_nonpos_right ha5 hneg.le
      have k3 : 4 * β / 3 * a t ^ 2 * H t ^ 3 ≤ 0 := by
        have : 0 ≤ a t ^ 2 * H t ^ 3 := mul_nonneg (sq_nonneg _) (pow_nonneg hH0 3)
        have e : 4 * β / 3 * a t ^ 2 * H t ^ 3 = (4 * β / 3) * (a t ^ 2 * H t ^ 3) := by ring
        rw [e]
        exact mul_nonpos_of_nonpos_of_nonneg (by linarith) this
      linarith
    have hκ : a T ^ 5 * Y t0 < 0 := mul_neg_of_pos_of_neg (pow_pos (hapos T) 5) hneg
    have hmv := (convex_Ici T).image_sub_le_mul_sub_of_deriv_le hEcont.continuousOn
      (fun t _ => (dE t).differentiableAt.differentiableWithinAt) hbound
      T (Set.mem_Ici.mpr le_rfl) (T + E T / (-(a T ^ 5 * Y t0)) + 1)
      (Set.mem_Ici.mpr (by
        have : 0 ≤ E T / (-(a T ^ 5 * Y t0)) := div_nonneg (hEpos T).le (by linarith)
        linarith))
      (by
        have : 0 ≤ E T / (-(a T ^ 5 * Y t0)) := div_nonneg (hEpos T).le (by linarith)
        linarith)
    have hpos1 := hEpos (T + E T / (-(a T ^ 5 * Y t0)) + 1)
    have e : a T ^ 5 * Y t0 * (T + E T / (-(a T ^ 5 * Y t0)) + 1 - T)
        = -(E T) + a T ^ 5 * Y t0 := by
      have hne : -(a T ^ 5 * Y t0) ≠ 0 := neg_ne_zero.mpr hκ.ne
      linear_combination (-1 : ℝ) * (div_mul_cancel₀ (E T) hne)
    rw [e] at hmv
    linarith
  -- Y ≤ 0 everywhere
  have hYnp : ∀ t, Y t ≤ 0 := by
    intro t0
    by_contra hpos0
    push_neg at hpos0
    obtain ⟨t2, ht2⟩ := hpast
    set T := min t0 t2 with hT
    have haAnti : AntitoneOn a (Set.Iic T) := by
      apply antitoneOn_of_deriv_nonpos (convex_Iic T) hacont.continuousOn
      · exact fun t _ => (hda t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        rw [(hda t).deriv]
        exact mul_nonpos_of_nonpos_of_nonneg (ht2 t (le_trans ht.le (min_le_right _ _)))
          (hapos t).le
    have hbound : ∀ t ∈ interior (Set.Iic T), a T ^ 5 * Y t0 ≤ deriv E t := by
      intro t ht
      rw [interior_Iic] at ht
      rw [(dE t).deriv]
      have hH0 : H t ≤ 0 := ht2 t (le_trans ht.le (min_le_right _ _))
      have hY1 : Y t0 ≤ Y t := hYanti (le_trans ht.le (min_le_left _ _))
      have ha5 : a T ^ 5 ≤ a t ^ 5 :=
        pow_le_pow_left₀ (hapos T).le (haAnti (Set.mem_Iic.mpr ht.le) (Set.mem_Iic.mpr le_rfl) ht.le) 5
      have k1 : a t ^ 5 * Y t0 ≤ a t ^ 5 * Y t :=
        mul_le_mul_of_nonneg_left hY1 (pow_pos (hapos t) 5).le
      have k2 : a T ^ 5 * Y t0 ≤ a t ^ 5 * Y t0 := mul_le_mul_of_nonneg_right ha5 hpos0.le
      have k3 : 0 ≤ 4 * β / 3 * a t ^ 2 * H t ^ 3 := by
        have h3 : H t ^ 3 ≤ 0 := by
          have : H t ^ 3 = H t * H t ^ 2 := by ring
          rw [this]
          exact mul_nonpos_of_nonpos_of_nonneg hH0 (sq_nonneg _)
        have : a t ^ 2 * H t ^ 3 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) h3
        have e : 4 * β / 3 * a t ^ 2 * H t ^ 3 = (4 * β / 3) * (a t ^ 2 * H t ^ 3) := by ring
        rw [e]
        exact mul_nonneg_of_nonpos_of_nonpos (by linarith) this
      linarith
    have hκ : 0 < a T ^ 5 * Y t0 := mul_pos (pow_pos (hapos T) 5) hpos0
    have hmv := (convex_Iic T).mul_sub_le_image_sub_of_le_deriv hEcont.continuousOn
      (fun t _ => (dE t).differentiableAt.differentiableWithinAt) hbound
      (T - E T / (a T ^ 5 * Y t0) - 1)
      (Set.mem_Iic.mpr (by
        have : 0 ≤ E T / (a T ^ 5 * Y t0) := div_nonneg (hEpos T).le hκ.le
        linarith))
      T (Set.mem_Iic.mpr le_rfl)
      (by
        have : 0 ≤ E T / (a T ^ 5 * Y t0) := div_nonneg (hEpos T).le hκ.le
        linarith)
    have hpos1 := hEpos (T - E T / (a T ^ 5 * Y t0) - 1)
    have e : a T ^ 5 * Y t0 * (T - (T - E T / (a T ^ 5 * Y t0) - 1))
        = E T + a T ^ 5 * Y t0 := by
      have hne : a T ^ 5 * Y t0 ≠ 0 := hκ.ne'
      linear_combination (1 : ℝ) * (div_mul_cancel₀ (E T) hne)
    rw [e] at hmv
    linarith
  intro t
  have hY0 : ∀ s, Y s = 0 := fun s => le_antisymm (hYnp s) (hYnn s)
  have hd0 : -(N t + 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2)) / a t ^ 3 = 0 := by
    have e : Y = fun _ => 0 := funext hY0
    have h1 : HasDerivAt Y 0 t := by rw [e]; exact hasDerivAt_const t 0
    exact (dY t).unique h1
  have hnum : N t + 2 * H t ^ 2 * (3 * f t - 2 * β * H t ^ 2) = 0 := by
    rcases div_eq_zero_iff.mp hd0 with h | h
    · linarith
    · exact absurd h (ha3 t)
  have h1 : 0 ≤ N t := hN t
  have h2 : 0 < f t := hfp t
  have h3 : 0 ≤ -(2 * β) * H t ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
  have hpos2 : 0 < 3 * f t - 2 * β * H t ^ 2 := by linarith
  have hH2 : H t ^ 2 = 0 := by
    by_contra hne
    have hp : 0 < H t ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm hne)
    have := mul_pos (mul_pos (by norm_num : (0:ℝ) < 2) hp) hpos2
    linarith
  exact pow_eq_zero_iff (two_ne_zero) |>.mp hH2

/-! ### Bridge 1: algebra of the null-null component of `Ein - TQ` -/

lemma spacetime_det {g : Metric} (hg : IsSpacetime g) (x : Pt) : IsUnit (g x).det := by
  obtain ⟨P, hP⟩ := hg.lorentz x
  have h := congrArg Matrix.det hP
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_diagonal] at h
  refine isUnit_iff_ne_zero.mpr fun h0 => ?_
  rw [h0] at h
  simp [Fin.prod_univ_four] at h

lemma spacetime_symm {g : Metric} (hg : IsSpacetime g) (x : Pt) (i j : Fin 4) :
    g x i j = g x j i := by
  obtain ⟨P, hP⟩ := hg.lorentz x
  have hdet := congrArg Matrix.det hP
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_diagonal] at hdet
  have hPu : IsUnit P.det := by
    refine isUnit_iff_ne_zero.mpr fun h0 => ?_
    rw [h0] at hdet
    simp [Fin.prod_univ_four] at hdet
  have hPtu : IsUnit P.transpose.det := by rw [Matrix.det_transpose]; exact hPu
  have hT : P.transpose * ((g x).transpose * P) = P.transpose * (g x * P) := by
    have h1 := congrArg Matrix.transpose hP
    rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose,
      Matrix.diagonal_transpose] at h1
    rw [h1, ← Matrix.mul_assoc, hP]
  have e1 : (g x).transpose * P = g x * P := by
    have h2 := congrArg (fun M => P.transpose⁻¹ * M) hT
    simpa only [Matrix.nonsing_inv_mul_cancel_left _ _ hPtu] using h2
  have e2 : (g x).transpose = g x := by
    have h3 := congrArg (fun M => M * P⁻¹) e1
    simpa only [Matrix.mul_nonsing_inv_cancel_right _ _ hPu] using h3
  have h4 := congrFun (congrFun e2 j) i
  simpa only [Matrix.transpose_apply] using h4

lemma sum2_lin4 (A B C D : Fin 4 → Fin 4 → ℝ) (a b c d : ℝ) :
    ∑ i, ∑ j, (a * A i j + b * B i j + c * C i j + d * D i j)
      = a * ∑ i, ∑ j, A i j + b * ∑ i, ∑ j, B i j + c * ∑ i, ∑ j, C i j
        + d * ∑ i, ∑ j, D i j := by
  simp only [Finset.sum_add_distrib, Finset.mul_sum]

lemma sum2_lin2 (A B : Fin 4 → Fin 4 → ℝ) (a b : ℝ) :
    ∑ i, ∑ j, (a * A i j + b * B i j) = a * ∑ i, ∑ j, A i j + b * ∑ i, ∑ j, B i j := by
  simp only [Finset.sum_add_distrib, Finset.mul_sum]

/-- Null-null component of `Ein - TQ` for an arbitrary metric: no derivative of the curvature
other than the Hessian of `R` survives on the null cone. -/
lemma nullnull_general (α β : ℝ) (g : Metric) (x : Pt) (v : Fin 4 → ℝ)
    (hnull : ∑ i, ∑ j, g x i j * v i * v j = 0) :
    ∑ i, ∑ j, (Ein g x i j - TQ α β g x i j) * v i * v j
      = (1 - α / 3 * scal g x - 2 / 3 * β * scal g x) * ∑ i, ∑ j, Ric g x i j * v i * v j
        + β * ∑ i, ∑ j, (∑ c, ∑ e, (g x)⁻¹ c e * Ric g x i c * Ric g x e j) * v i * v j
        + α / 3 * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j := by
  have key : ∀ i j, (Ein g x i j - TQ α β g x i j) * v i * v j
      = (1 - α / 3 * scal g x - 2 / 3 * β * scal g x) * (Ric g x i j * v i * v j)
        + β * ((∑ c, ∑ e, (g x)⁻¹ c e * Ric g x i c * Ric g x e j) * v i * v j)
        + α / 3 * (hess g (scal g) x i j * v i * v j)
        + (-(scal g x) / 2 + α / 6 * (-2 * box g (scal g) x + scal g x ^ 2 / 2)
            + β * (-(1 / 2) * (∑ c, ∑ d, ∑ e, ∑ f,
                (g x)⁻¹ c e * (g x)⁻¹ d f * Ric g x c d * Ric g x e f) + 1 / 4 * scal g x ^ 2))
          * (g x i j * v i * v j) := by
    intro i j
    simp only [Ein, TQ, H1, H3]
    ring
  rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => key i j))]
  rw [sum2_lin4, hnull]
  ring

/-- Where the Schouten tensor is `lam g + c w ⊗ w`, the quadratic Ricci term is proportional to
`R_kk` on the null cone. -/
lemma ricSq_deg {g : Metric} (hg : IsSpacetime g) {x : Pt} {lam c : ℝ} {w : Fin 4 → ℝ}
    (hdeg : SchDeg g x lam c w) (v : Fin 4 → ℝ)
    (hnull : ∑ i, ∑ j, g x i j * v i * v j = 0) :
    ∑ i, ∑ j, (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j) * v i * v j
      = (2 / 3 * scal g x - 4 * lam) * ∑ i, ∑ j, Ric g x i j * v i * v j := by
  have hR : ∀ i j, Ric g x i j
      = (2 * lam + scal g x / 6) * g x i j + 2 * c * (w i * w j) := fun i j => by
    have h := hdeg i j
    simp only [Sch] at h
    linarith
  have hdet := spacetime_det hg x
  have e1 : g x * (g x)⁻¹ = 1 := Matrix.mul_nonsing_inv (g x) hdet
  have e2 : (g x)⁻¹ * g x = 1 := Matrix.nonsing_inv_mul (g x) hdet
  have HL : ∀ (T : Matrix (Fin 4) (Fin 4) ℝ) (i j : Fin 4),
      ∑ e, (∑ c', g x i c' * (g x)⁻¹ c' e) * T e j = T i j := fun T i j => by
    have h := congrFun (congrFun (show g x * (g x)⁻¹ * T = T by rw [e1, Matrix.one_mul]) i) j
    simpa only [Matrix.mul_apply] using h
  have HR : ∀ (T : Matrix (Fin 4) (Fin 4) ℝ) (i j : Fin 4),
      ∑ c', T i c' * (∑ e, (g x)⁻¹ c' e * g x e j) = T i j := fun T i j => by
    have h := congrFun (congrFun (show T * ((g x)⁻¹ * g x) = T by rw [e2, Matrix.mul_one]) i) j
    simpa only [Matrix.mul_apply] using h
  have hRR : ∀ i j, (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j)
      = (2 * lam + scal g x / 6) ^ 2 * g x i j
        + (2 * (2 * lam + scal g x / 6) * (2 * c)
            + (2 * c) ^ 2 * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e) * (w i * w j) := fun i j => by
    have r : (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j)
        = (2 * lam + scal g x / 6) ^ 2 * ∑ e, (∑ c', g x i c' * (g x)⁻¹ c' e) * g x e j
          + (2 * lam + scal g x / 6) * (2 * c) * ∑ e, (∑ c', g x i c' * (g x)⁻¹ c' e)
              * (Matrix.of (fun a b => w a * w b) : Matrix (Fin 4) (Fin 4) ℝ) e j
          + (2 * lam + scal g x / 6) * (2 * c)
              * ∑ c', (Matrix.of (fun a b => w a * w b) : Matrix (Fin 4) (Fin 4) ℝ) i c'
                * (∑ e, (g x)⁻¹ c' e * g x e j)
          + (2 * c) ^ 2 * (w i * w j) * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e := by
      simp only [hR, Fin.sum_univ_four, Matrix.of_apply]
      ring
    rw [r, HL (g x) i j, HL, HR]
    simp only [Matrix.of_apply]
    ring
  have htr : ∑ i, ∑ j, (g x)⁻¹ i j * g x i j = 4 := by
    have h := congrArg Matrix.trace e2
    rw [Matrix.trace_one] at h
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Fintype.card_fin] at h
    calc ∑ i, ∑ j, (g x)⁻¹ i j * g x i j = ∑ i, ∑ j, (g x)⁻¹ i j * g x j i :=
          Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => by
            rw [spacetime_symm hg x i j]))
      _ = 4 := by rw [h]; norm_num
  have hscal : scal g x = 4 * (2 * lam + scal g x / 6)
      + 2 * c * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e := by
    have h0 : scal g x = ∑ i, ∑ j, (g x)⁻¹ i j * Ric g x i j := rfl
    have h1 : ∀ i j, (g x)⁻¹ i j * Ric g x i j
        = (2 * lam + scal g x / 6) * ((g x)⁻¹ i j * g x i j)
          + 2 * c * ((g x)⁻¹ i j * w i * w j) := fun i j => by rw [hR i j]; ring
    have h2 : ∑ i, ∑ j, (g x)⁻¹ i j * Ric g x i j
        = (2 * lam + scal g x / 6) * 4 + 2 * c * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e := by
      rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => h1 i j)),
        sum2_lin2, htr]
    linarith
  have hQ2 : ∑ i, ∑ j, Ric g x i j * v i * v j
      = 2 * c * ∑ i, ∑ j, w i * w j * (v i * v j) := by
    have h1 : ∀ i j, Ric g x i j * v i * v j
        = (2 * lam + scal g x / 6) * (g x i j * v i * v j)
          + 2 * c * (w i * w j * (v i * v j)) := fun i j => by rw [hR i j]; ring
    rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => h1 i j)),
      sum2_lin2, hnull]
    ring
  have hQ1 : ∑ i, ∑ j, (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j) * v i * v j
      = (2 * (2 * lam + scal g x / 6) * (2 * c)
            + (2 * c) ^ 2 * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e)
          * ∑ i, ∑ j, w i * w j * (v i * v j) := by
    have h1 : ∀ i j, (∑ c', ∑ e, (g x)⁻¹ c' e * Ric g x i c' * Ric g x e j) * v i * v j
        = (2 * lam + scal g x / 6) ^ 2 * (g x i j * v i * v j)
          + (2 * (2 * lam + scal g x / 6) * (2 * c)
            + (2 * c) ^ 2 * ∑ c', ∑ e, (g x)⁻¹ c' e * w c' * w e)
            * (w i * w j * (v i * v j)) := fun i j => by rw [hRR i j]; ring
    rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => h1 i j)),
      sum2_lin2, hnull]
    ring
  rw [hQ1, hQ2]
  linear_combination (-(2 * c * ∑ i, ∑ j, w i * w j * (v i * v j))) * hscal

/-- Clause (1). -/
lemma nullnull_deg (α β : ℝ) {g : Metric} (hg : IsSpacetime g) {x : Pt} {lam c : ℝ}
    {w : Fin 4 → ℝ} (hdeg : SchDeg g x lam c w) (v : Fin 4 → ℝ)
    (hnull : ∑ i, ∑ j, g x i j * v i * v j = 0) :
    ∑ i, ∑ j, (Ein g x i j - TQ α β g x i j) * v i * v j =
      (1 - α / 3 * scal g x - 4 * β * lam) * ∑ i, ∑ j, Ric g x i j * v i * v j
        + α / 3 * ∑ i, ∑ j, hess g (scal g) x i j * v i * v j := by
  rw [nullnull_general α β g x v hnull, ricSq_deg hg hdeg v hnull]
  ring

/-! ### Bridge 2: flat FRW -/

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

/-- Schouten tensor of flat FRW: `P = (H²/2) g - Ḣ dt ⊗ dt`. -/
lemma sch_frw (y : Pt) : SchDeg (frw a) y (hub a (y 0) ^ 2 / 2) (-(deriv (hub a) (y 0)))
    ![1, 0, 0, 0] := by
  intro i j
  simp only [Sch, ric_frw ha hpos, scal_frw ha hpos, frw_apply, lift, scalF]
  fin_cases i <;> fin_cases j <;> simp [RicF, gF] <;> ring

lemma sch_frw_diag (y : Pt) (i j : Fin 4) :
    Sch (frw a) y i j = if i = j then
      (if i = 0 then -(deriv (hub a) (y 0)) - hub a (y 0) ^ 2 / 2
       else hub a (y 0) ^ 2 / 2 * a (y 0) ^ 2)
    else 0 := by
  simp only [Sch, ric_frw ha hpos, scal_frw ha hpos, frw_apply, lift, scalF]
  fin_cases i <;> fin_cases j <;> simp [RicF, gF] <;> ring

/-- Clause (2). -/
lemma A_F_frw_iff (α β : ℝ) (S : Stress) :
    A_F α β (frw a) S ↔ ∀ t, 0 < Feff α β a t := by
  constructor
  · intro h t
    obtain ⟨lam, c, w, hdeg, hF⟩ := h (fun _ => t)
    have hat : a t ≠ 0 := (hpos t).ne'
    have h11 : hub a t ^ 2 / 2 * a t ^ 2 = lam * a t ^ 2 + c * w 1 * w 1 := by
      have h := hdeg 1 1
      rw [sch_frw_diag ha hpos, frw_apply] at h
      simpa [gF] using h
    have h22 : hub a t ^ 2 / 2 * a t ^ 2 = lam * a t ^ 2 + c * w 2 * w 2 := by
      have h := hdeg 2 2
      rw [sch_frw_diag ha hpos, frw_apply] at h
      simpa [gF] using h
    have h12 : c * w 1 * w 2 = 0 := by
      have h := hdeg 1 2
      rw [sch_frw_diag ha hpos, frw_apply] at h
      have h' : (0 : ℝ) = lam * 0 + c * w 1 * w 2 := by simpa [gF] using h
      linarith
    have hlam : lam = hub a t ^ 2 / 2 := by
      have hp : (c * w 1 * w 1) * (c * w 2 * w 2) = 0 := by
        have e : (c * w 1 * w 1) * (c * w 2 * w 2) = (c * w 1 * w 2) ^ 2 := by ring
        rw [e, h12]; ring
      have ha2 : a t ^ 2 ≠ 0 := pow_ne_zero 2 hat
      rcases mul_eq_zero.mp hp with h | h
      · have h0 : (lam - hub a t ^ 2 / 2) * a t ^ 2 = 0 := by
          linear_combination (-1 : ℝ) * h11 - h
        have := (mul_eq_zero.mp h0).resolve_right ha2
        linarith
      · have h0 : (lam - hub a t ^ 2 / 2) * a t ^ 2 = 0 := by
          linear_combination (-1 : ℝ) * h22 - h
        have := (mul_eq_zero.mp h0).resolve_right ha2
        linarith
    have hs : scal (frw a) (fun _ => t) = 6 * (deriv (hub a) t + 2 * hub a t ^ 2) := by
      rw [scal_frw ha hpos]; rfl
    rw [hs, hlam] at hF
    simp only [Feff]
    linarith
  · intro h x
    refine ⟨hub a (x 0) ^ 2 / 2, -(deriv (hub a) (x 0)), ![1, 0, 0, 0], sch_frw ha hpos x, ?_⟩
    have h1 := h (x 0)
    have hs : scal (frw a) x = 6 * (deriv (hub a) (x 0) + 2 * hub a (x 0) ^ 2) := by
      rw [scal_frw ha hpos]; rfl
    rw [hs]
    simp only [Feff] at h1
    linarith

lemma frw_surj {Γ : ℝ → Pt} (hgeo : IsCompleteGeodesic (frw a) Γ) (hnull : IsNull (frw a) Γ) :
    ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M := by
  obtain ⟨⟨q0, c, hq0, hLτ⟩, -⟩ := frw_null_geodesic ha hpos hgeo hnull
  intro M
  refine ⟨Γ ((M - c) / q0) 0, ?_⟩
  rw [hLτ]
  field_simp
  ring

lemma frw_static_of_AF {α β : ℝ} (hβ : 0 ≤ β) {S : Stress} (hS : S ∈ T_anom α β (frw a))
    (hE : FieldEq (frw a) S) (hF : ∀ t, 0 < Feff α β a t)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) : ∀ t, hub a t = 0 :=
  feff_rigidity_kernel hβ ha.continuous hpos (hasDerivAt_a ha hpos) (hasDerivAt_hub ha hpos)
    (hasDerivAt_hub1 ha hpos) (hasDerivAt_hub2 ha hpos)
    (fun t => Nfun_nonneg_of_mem ha hpos hS hE t) hF hsurj

lemma deriv_zero_of_hub_zero (h : ∀ t, hub a t = 0) : ∀ t, deriv a t = 0 := fun t => by
  rw [(hasDerivAt_a ha hpos t).deriv, h t, zero_mul]

end

/-- Clause (3). -/
lemma clause3 (α β : ℝ) (hβ : 0 ≤ β) :
    MC (T_anom α β) (fun g S => A_frw g S ∧ A_F α β g S) := by
  rintro g S Γ hg hS hE ⟨⟨a, ha, hpos, rfl⟩, hAF⟩ hgeo hnull hach hint
  have hF := (A_F_frw_iff ha hpos α β S).mp hAF
  obtain ⟨-, hal⟩ := frw_null_geodesic ha hpos hgeo hnull
  have hH := frw_static_of_AF ha hpos hβ hS hE hF (frw_surj ha hpos hgeo hnull)
  have hSE : S = Ein (frw a) := by
    funext x i j
    exact (hE x i j).symm
  have hd : ∀ t, deriv (hub a) t = 0 := fun t => by
    have e : hub a = fun _ => 0 := funext hH
    rw [e]; simp
  unfold anec
  refine integral_nonneg fun l => ?_
  rw [hSE, hal l, hd]
  simp

/-- Clause (4). -/
lemma clause4 (α β : ℝ) (a : ℝ → ℝ) (S : Stress) (Γ : ℝ → Pt) (hβ : 0 ≤ β)
    (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t) (hS : S ∈ T_anom α β (frw a))
    (hE : FieldEq (frw a) S) (hAF : A_F α β (frw a) S) (hgeo : IsCompleteGeodesic (frw a) Γ)
    (hnull : IsNull (frw a) Γ) : ∀ t, deriv a t = 0 :=
  deriv_zero_of_hub_zero ha hpos (frw_static_of_AF ha hpos hβ hS hE
    ((A_F_frw_iff ha hpos α β S).mp hAF) (frw_surj ha hpos hgeo hnull))

/-- Clause (5). -/
lemma clause5 (β : ℝ) : MC (T_anom 0 β) (A_F 0 β) := by
  rintro g S Γ hg hS hE hAF hgeo hnull hach hint
  obtain ⟨-, -, Scl, ⟨-, hnec⟩, hdec⟩ := hS
  unfold anec
  refine integral_nonneg fun l => ?_
  obtain ⟨lam, c, w, hdeg, hF⟩ := hAF (Γ l)
  have hn := (hnull l).2
  have h1 := nullnull_deg 0 β hg hdeg (vel Γ l) hn
  have h2 := hnec (Γ l) (vel Γ l) hn
  have hScl : ∀ i j, Scl (Γ l) i j * vel Γ l i * vel Γ l j
      = (Ein g (Γ l) i j - TQ 0 β g (Γ l) i j) * vel Γ l i * vel Γ l j := fun i j => by
    have e1 := hdec (Γ l) i j
    have e2 := hE (Γ l) i j
    have e3 : Scl (Γ l) i j = Ein g (Γ l) i j - TQ 0 β g (Γ l) i j := by linarith
    rw [e3]
  rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => hScl i j)), h1] at h2
  have hF' : 0 < 1 - 4 * β * lam := by
    have e : (1 : ℝ) - 0 / 3 * scal g (Γ l) - 4 * β * lam = 1 - 4 * β * lam := by ring
    rw [e] at hF; exact hF
  have hRic : 0 ≤ ∑ i, ∑ j, Ric g (Γ l) i j * vel Γ l i * vel Γ l j := by
    by_contra hneg
    push_neg at hneg
    have := mul_neg_of_pos_of_neg hF' hneg
    have e : (1 - 0 / 3 * scal g (Γ l) - 4 * β * lam)
        * ∑ i, ∑ j, Ric g (Γ l) i j * vel Γ l i * vel Γ l j
        + 0 / 3 * ∑ i, ∑ j, hess g (scal g) (Γ l) i j * vel Γ l i * vel Γ l j
        = (1 - 4 * β * lam) * ∑ i, ∑ j, Ric g (Γ l) i j * vel Γ l i * vel Γ l j := by ring
    rw [e] at h2
    linarith
  have hS' : along S Γ l = ∑ i, ∑ j, Ric g (Γ l) i j * vel Γ l i * vel Γ l j := by
    unfold along
    have e : ∀ i j, S (Γ l) i j * vel Γ l i * vel Γ l j
        = 1 * (Ric g (Γ l) i j * vel Γ l i * vel Γ l j)
          + (-(scal g (Γ l)) / 2) * (g (Γ l) i j * vel Γ l i * vel Γ l j) := fun i j => by
      rw [← hE (Γ l) i j]
      simp only [Ein]
      ring
    rw [Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => e i j)), sum2_lin2, hn]
    ring
  rw [hS']
  exact hRic

/-- Clause (6). -/
lemma clause6 (α : ℝ) (S : Stress) (hα : 0 < α) : ¬ A_F α (2 * α) (frw (aC α)) S := by
  have ha : ContDiff ℝ ∞ (aC α) := contDiff_cosh_mul (hC α)
  have hpos : ∀ t, 0 < aC α t := fun t => Real.cosh_pos _
  rw [A_F_frw_iff ha hpos]
  intro h
  have h0 := h 0
  have e1 : hub (aC α) 0 = 0 := by
    have := congrFun (hub_cosh (hC α)) 0
    have e : hub (aC α) 0 = hub (fun t => Real.cosh (hC α * t)) 0 := rfl
    rw [e, this]; simp [Th]
  have e2 : deriv (hub (aC α)) 0 = hC α ^ 2 := by
    have := congrFun (deriv_hub_cosh (hC α)) 0
    have e : deriv (hub (aC α)) 0 = deriv (hub (fun t => Real.cosh (hC α * t))) 0 := rfl
    rw [e, this]; simp [Th]
  have hh : α * hC α ^ 2 = 1 / 2 := by
    unfold hC
    rw [div_pow, Real.sq_sqrt (by positivity)]
    field_simp
  simp only [Feff, e1, e2] at h0
  nlinarith

/-- Clause (7). -/
lemma clause7 (α β : ℝ) (S : Stress) :
    A_frw (frw (fun _ => 1)) S ∧ A_F α β (frw (fun _ => 1)) S := by
  have ha : ContDiff ℝ ∞ (fun _ : ℝ => (1 : ℝ)) := contDiff_const
  have hpos : ∀ t : ℝ, 0 < (fun _ : ℝ => (1 : ℝ)) t := fun _ => one_pos
  refine ⟨⟨fun _ => 1, ha, hpos, rfl⟩, (A_F_frw_iff ha hpos α β S).mpr fun t => ?_⟩
  have e1 : hub (fun _ : ℝ => (1 : ℝ)) = fun _ => 0 := by
    funext s; simp [hub]
  simp [Feff, e1]

/-- Clause (8). -/
lemma clause8 (α β : ℝ) (a : ℝ → ℝ) (S : Stress) (hβ : β ≤ 0) (ha : ContDiff ℝ ∞ a)
    (hpos : ∀ t, 0 < a t) (hS : S ∈ T_anom α β (frw a)) (hE : FieldEq (frw a) S)
    (hf : ∀ t, 0 < Feff α 0 a t) (hfut : ∃ t₁ : ℝ, ∀ t, t₁ ≤ t → 0 ≤ deriv a t)
    (hpast : ∃ t₂ : ℝ, ∀ t, t ≤ t₂ → deriv a t ≤ 0) : ∀ t, deriv a t = 0 := by
  apply deriv_zero_of_hub_zero ha hpos
  refine no_bounce_kernel hβ hpos (hasDerivAt_a ha hpos) (hasDerivAt_hub ha hpos)
    (hasDerivAt_hub1 ha hpos) (hasDerivAt_hub2 ha hpos)
    (fun t => Nfun_nonneg_of_mem ha hpos hS hE t) (fun t => ?_) ?_ ?_
  · have h := hf t
    simp only [Feff] at h
    linarith
  · obtain ⟨t₁, h⟩ := hfut
    exact ⟨t₁, fun t ht => div_nonneg (h t ht) (hpos t).le⟩
  · obtain ⟨t₂, h⟩ := hpast
    exact ⟨t₂, fun t ht => div_nonpos_of_nonpos_of_nonneg (h t ht) (hpos t).le⟩

-- root theorem (statement as in Appendix A), proved by:
  exact ⟨fun α β g x lam c w v hg hdeg hnull => nullnull_deg α β hg hdeg v hnull,
    fun α β a S ha hpos => A_F_frw_iff ha hpos α β S, clause3, clause4, clause5, clause6,
    clause7, clause8⟩

end MasterConjecture
```

## Appendix C. Script of §4.6 (math_python; scipy)
```python
import numpy as np
from scipy.integrate import solve_ivp
def run(alpha, beta, eps, tmax=45.0):
    def rhs(t, u):
        a, H, H1, H2, L, An, FR = u
        kap = 1/a**2; X = H*H + kap; Y = H1 - kap
        F = 1 - 2*beta*X - 2*alpha*(Y + 2*X)
        H3 = (2*Y - 4*beta*X*Y)/(2*alpha) - 6*H1**2 - 3*H*H2 + 2*kap*(H1 - H*H + kap)   # N_{k=+1} = 0
        return [a*H, H1, H2, H3, 1/a, -2*Y/a, -2*F*Y/a]
    s = solve_ivp(rhs, [0, tmax], [1, 0, 1 + eps, 0, 0, 0, 0], method='DOP853', rtol=1e-12, atol=1e-14, max_step=0.01)
    a, H, H1, H2, L, An, FR = s.y
    X = H*H + 1/a**2; Y = H1 - 1/a**2; f = 1 - 2*alpha*(Y + 2*X); F = f - 2*beta*X
    return 2*L[-1] - np.pi, 2*An[-1], 2*FR[-1], F.min(), F.max(), f.min(), a[-1]
print(run(-0.01, 0.45, 0.4))   # (-1.6821e-02, -4.7064e-02, -2.6e-17, 0.111, 0.259, 1.032, 3.5e+18)
```

## Appendix D. Challenge of `anec-effective-coupling-ripple` (sha256 fbc94533a1f70eedc5aa64f46812ed6d9d57e6cad8f1601d138b9b6b10abb9de)
```lean
import Mathlib

open MeasureTheory Filter Topology

namespace EffCouplingRipple

/-- Linearised `N = ρ + p` of the classical part about closed de Sitter space `a = cosh(ht)/h`
(divided by 2): `𝓛y = α (ÿ + 3h tanh(ht) ẏ + 4h² (1 - 2 tanh²(ht)) y) - F₀ y`, where `y` is the
first-order `Y = Ḣ - 1/a²` and `F₀ = 1 - (2β + 4α) h²` the effective coupling of de Sitter. -/
noncomputable def Lin (α F0 h : ℝ) (y y1 y2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  α * (y2 t + 3 * h * Real.tanh (h * t) * y1 t + 4 * h ^ 2 * (1 - 2 * Real.tanh (h * t) ^ 2) * y t)
    - F0 * y t

/-- **Kernel of the closed-FRW ripple counterexample to the effective-coupling rescue.**
(I) Exact identity. Along an affinely parametrised null geodesic let `r = R_kk`, `F` the effective
coupling and `f1 = d/dl (1 - (α/3)R)`. If the classical part has `S_cl,kk ≡ 0` on the geodesic
(null-null field equation `F·r = f''`), `f1 → 0` at both ends and the integrals converge, then
`∫ F r = 0`, hence `F₀ ∫ r = -∫ (F - F₀) r` for every constant `F₀`: the ANEC integral is of second
order in the deviation from a solution with constant `F`.
(II) First order about closed de Sitter. For every perturbation `y` whose boundary term vanishes,
`∫ sech(ht)·𝓛y dt = -F₀ ∫ sech(ht)·y dt`; so if `𝓛y ≥ 0` (null energy condition at first order) and
`F₀ > 0` then `∫ sech(ht)·y dt ≤ 0`.
(III) With `y = ξ̈ + 2h² sech²(ht) ξ` (the first-order `Y` of `a = (cosh(ht)/h)(1 + ξ)`),
`∫ sech(ht)·y dt = h² ∫ sech(ht)·ξ dt`; the first-order change of the conformal diameter
`L = ∫ dt/a` is `-h ∫ sech(ht) ξ dt`, so by (II) it is non-negative: no first-order violation. -/
theorem ripple_kernel :
    (∀ (F f1 r : ℝ → ℝ) (F0 : ℝ), (∀ l, HasDerivAt f1 (F l * r l) l) →
      Tendsto f1 atTop (𝓝 0) → Tendsto f1 atBot (𝓝 0) →
      Integrable (fun l => F l * r l) → Integrable r →
      (∫ l, F l * r l) = 0 ∧ F0 * ∫ l, r l = -∫ l, (F l - F0) * r l) ∧
    (∀ (α F0 h : ℝ) (y y1 y2 : ℝ → ℝ), (∀ t, HasDerivAt y (y1 t) t) →
      (∀ t, HasDerivAt y1 (y2 t) t) →
      Tendsto (fun t => (y1 t + 4 * h * (Real.tanh (h * t) * y t)) / Real.cosh (h * t))
        atTop (𝓝 0) →
      Tendsto (fun t => (y1 t + 4 * h * (Real.tanh (h * t) * y t)) / Real.cosh (h * t))
        atBot (𝓝 0) →
      Integrable (fun t => y t / Real.cosh (h * t)) →
      Integrable (fun t => (y2 t + 3 * h * Real.tanh (h * t) * y1 t
        + 4 * h ^ 2 * (1 - 2 * Real.tanh (h * t) ^ 2) * y t) / Real.cosh (h * t)) →
      (∫ t, Lin α F0 h y y1 y2 t / Real.cosh (h * t)) = -F0 * ∫ t, y t / Real.cosh (h * t) ∧
      ((∀ t, 0 ≤ Lin α F0 h y y1 y2 t) → 0 < F0 → ∫ t, y t / Real.cosh (h * t) ≤ 0)) ∧
    (∀ (h : ℝ) (ξ ξ1 ξ2 : ℝ → ℝ), (∀ t, HasDerivAt ξ (ξ1 t) t) → (∀ t, HasDerivAt ξ1 (ξ2 t) t) →
      Tendsto (fun t => (ξ1 t + h * (Real.tanh (h * t) * ξ t)) / Real.cosh (h * t)) atTop (𝓝 0) →
      Tendsto (fun t => (ξ1 t + h * (Real.tanh (h * t) * ξ t)) / Real.cosh (h * t)) atBot (𝓝 0) →
      Integrable (fun t => ξ t / Real.cosh (h * t)) →
      Integrable (fun t => (ξ2 t + 2 * h ^ 2 / Real.cosh (h * t) ^ 2 * ξ t) / Real.cosh (h * t)) →
      (∫ t, (ξ2 t + 2 * h ^ 2 / Real.cosh (h * t) ^ 2 * ξ t) / Real.cosh (h * t))
        = h ^ 2 * ∫ t, ξ t / Real.cosh (h * t)) := by
  sorry

end EffCouplingRipple
```

## Appendix E. Proof of `ripple_kernel` (continues the statement of Appendix D after `:= by`)
```lean
  have hT : ∀ h t : ℝ, HasDerivAt (fun s => Real.tanh (h * s)) (h * (1 - Real.tanh (h * t) ^ 2)) t := by
    intro h t
    have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
    have h1 : HasDerivAt (fun s => h * s) h t := by simpa using (hasDerivAt_id t).const_mul h
    have hs : HasDerivAt (fun s => Real.sinh (h * s)) (Real.cosh (h * t) * h) t :=
      (Real.hasDerivAt_sinh _).comp t h1
    have hcs : HasDerivAt (fun s => Real.cosh (h * s)) (Real.sinh (h * t) * h) t :=
      (Real.hasDerivAt_cosh _).comp t h1
    have hq := hs.div hcs hc
    have e : (fun s => Real.tanh (h * s)) = fun s => Real.sinh (h * s) / Real.cosh (h * s) := by
      funext s; exact Real.tanh_eq_sinh_div_cosh _
    rw [e]
    convert hq using 1
    rw [Real.tanh_eq_sinh_div_cosh]
    field_simp
    try ring
  have hC : ∀ h t : ℝ, HasDerivAt (fun s => Real.cosh (h * s)) (h * Real.sinh (h * t)) t := by
    intro h t
    have h1 : HasDerivAt (fun s => h * s) h t := by simpa using (hasDerivAt_id t).const_mul h
    exact ((Real.hasDerivAt_cosh _).comp t h1).congr_deriv (by ring)
  have hsinh : ∀ h t : ℝ, Real.sinh (h * t) = Real.tanh (h * t) * Real.cosh (h * t) := by
    intro h t
    have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
    rw [Real.tanh_eq_sinh_div_cosh]; field_simp
  refine ⟨?_, ?_, ?_⟩
  · intro F f1 r F0 hd htop hbot hint hr
    have h0 : (∫ l, F l * r l) = 0 := by
      have := integral_of_hasDerivAt_of_tendsto hd hint hbot htop
      simpa using this
    refine ⟨h0, ?_⟩
    have e : (fun l => (F l - F0) * r l) = fun l => F l * r l - F0 * r l := by
      funext l; ring
    rw [e, integral_sub hint (hr.const_mul F0), h0, integral_const_mul]
    ring
  · intro α F0 h y y1 y2 hy hy1 htop hbot hiy hiA
    have hΦ : ∀ t, HasDerivAt
        (fun t => (y1 t + 4 * h * (Real.tanh (h * t) * y t)) / Real.cosh (h * t))
        ((y2 t + 3 * h * Real.tanh (h * t) * y1 t
          + 4 * h ^ 2 * (1 - 2 * Real.tanh (h * t) ^ 2) * y t) / Real.cosh (h * t)) t := by
      intro t
      have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
      have hnum := (hy1 t).add ((((hT h t).mul (hy t))).const_mul (4 * h))
      have hq := hnum.div (hC h t) hc
      refine hq.congr_deriv ?_
      simp only [Pi.add_apply, Pi.mul_apply]
      rw [hsinh h t]
      field_simp
      ring
    have hI : (∫ t, (y2 t + 3 * h * Real.tanh (h * t) * y1 t
        + 4 * h ^ 2 * (1 - 2 * Real.tanh (h * t) ^ 2) * y t) / Real.cosh (h * t)) = 0 := by
      have := integral_of_hasDerivAt_of_tendsto hΦ hiA hbot htop
      simpa using this
    have key : (∫ t, Lin α F0 h y y1 y2 t / Real.cosh (h * t))
        = -F0 * ∫ t, y t / Real.cosh (h * t) := by
      have e : (fun t => Lin α F0 h y y1 y2 t / Real.cosh (h * t))
          = fun t => α * ((y2 t + 3 * h * Real.tanh (h * t) * y1 t
              + 4 * h ^ 2 * (1 - 2 * Real.tanh (h * t) ^ 2) * y t) / Real.cosh (h * t))
            - F0 * (y t / Real.cosh (h * t)) := by
        funext t
        simp only [Lin]
        ring
      rw [e, integral_sub (hiA.const_mul α) (hiy.const_mul F0), integral_const_mul,
        integral_const_mul, hI]
      ring
    refine ⟨key, fun hpos hF0 => ?_⟩
    have hnn : 0 ≤ ∫ t, Lin α F0 h y y1 y2 t / Real.cosh (h * t) :=
      integral_nonneg fun t => div_nonneg (hpos t) (Real.cosh_pos _).le
    rw [key] at hnn
    nlinarith
  · intro h ξ ξ1 ξ2 hξ hξ1 htop hbot hiξ hiB
    have hΨ : ∀ t, HasDerivAt
        (fun t => (ξ1 t + h * (Real.tanh (h * t) * ξ t)) / Real.cosh (h * t))
        ((ξ2 t + 2 * h ^ 2 / Real.cosh (h * t) ^ 2 * ξ t) / Real.cosh (h * t)
          - h ^ 2 * (ξ t / Real.cosh (h * t))) t := by
      intro t
      have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
      have hnum := (hξ1 t).add ((((hT h t).mul (hξ t))).const_mul h)
      have hq := hnum.div (hC h t) hc
      refine hq.congr_deriv ?_
      have hsq : Real.tanh (h * t) ^ 2 = 1 - 1 / Real.cosh (h * t) ^ 2 := by
        have e := Real.cosh_sq (h * t)
        rw [Real.tanh_eq_sinh_div_cosh]
        field_simp
        linarith
      have hS : 2 * h ^ 2 / Real.cosh (h * t) ^ 2 = 2 * h ^ 2 * (1 - Real.tanh (h * t) ^ 2) := by
        rw [hsq]; ring
      have e2 : (ξ2 t + 2 * h ^ 2 / Real.cosh (h * t) ^ 2 * ξ t) / Real.cosh (h * t)
          - h ^ 2 * (ξ t / Real.cosh (h * t))
          = (ξ2 t + h ^ 2 * (1 - 2 * Real.tanh (h * t) ^ 2) * ξ t) / Real.cosh (h * t) := by
        rw [hS]; field_simp; ring
      simp only [Pi.add_apply, Pi.mul_apply]
      rw [e2, hsinh h t]
      field_simp
      ring
    have hI := integral_of_hasDerivAt_of_tendsto hΨ (hiB.sub (hiξ.const_mul (h ^ 2))) hbot htop
    rw [integral_sub hiB (hiξ.const_mul (h ^ 2)), integral_const_mul] at hI
    linarith

end EffCouplingRipple
```
