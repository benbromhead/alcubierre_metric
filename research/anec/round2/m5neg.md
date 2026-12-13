# r2/m5neg.md — task #889 (M5-NEG): second-order ANEC about Minkowski (FW reduced order) at alpha < 0

Tags: THEOREM = source fetched this session (FW = Flanagan–Wald gr-qc/9602052v2, pdf + pdftotext: (2.7)–(2.10), (3.32)–(3.38), (3.40)–(3.44), (4.20), (4.23), (6.17)–(6.35)); PROVED = argument here; VERIFIED = `mcp__proof_finder_proof_finder_math_python` runs of /tmp/m5neg/m5neg_chk.py (8.3 s) and of the (B5) snippet (0.5 s), §5; L-k scratch = `lean_check`, scratch mode, 0 errors, 0 sorry, axioms [propext, Classical.choice, Quot.sound], not locked; INFERENCE. Unaudited. Auditor requested: AuditL2.

## 0. Decision
**M5 at alpha < 0 is TRUE. The theorem secondorder.md 15.4 applies without modification. The task's premise is a mislabel.**
1. **The "alpha > 0" in the M5 row is not the anomaly coefficient (THEOREM + reading of secondorder.md).** In verdict2 §2 (row "M5, second order"), §6 item 7 and secondorder.md §0, §5, §10–§15, α is FW's long-wavelength scale parameter, FW (3.40)–(3.41): η → α²η, F_in⁽ⁿ⁾(x, y; α) = α⁻²F̄_in⁽ⁿ⁾(x/α, y/α). It is "the characteristic lengthscale L of the initial state in units of the Planck length". It is a positive real number by definition. "α ≥ α₀" (§10) and "every α > 0" (§12–§15) quantify over state sizes. "α < 0" in that sense is not a statement. FW also use α for the coefficient of the Weyl² counterterm A_ab in (2.9). They then fix λ so that this α = 0 ((3.37), following Horowitz). Neither use is the swarm's α.
2. **Dictionary (PROVED; VERIFIED (A1)).** The swarm's ⁽¹⁾H_ab (Lean prelude `H1`: 2∇∇R − 2g□R + ½gR² − 2R R_ab) is FW's B_ab (2.8) symbol by symbol, at all orders. So the R² part of the model, −(α/6)⁽¹⁾H, is FW's local counterterm βB_ab of (2.9)/(3.32) with **β_FW = −α/6** (units ħ = 1, 8πG = κ = 1). FW keep β free: "our results concerning ANEC will be valid for all values of α and β" (FW p. 10). The model's ⁽³⁾H has no linear part. Its coefficient corresponds to the field-content anomaly coefficients, which are fixed numbers in FW, not free parameters, and enter only at second order through ⟨T⁽²⁾[h₁,h₁], ω_in,0⟩ (§2 item 6).
3. **No step of the M5 proof uses the sign or the size of β_FW (PROVED, §2).** β_FW enters only through the constant 2βL_p² in S₂ (FW (6.20)) and through the identically conserved local term βB_ab at second order. On every line, its contribution to R_vv is β·∂_v²(…), which integrates to 0 (FW's own remark after (6.31); VERIFIED (A2), (C2); L-k scratch `anec_beta_blind`). Its contribution to the light-cone representative is a bounded pure-trace transverse term (VERIFIED (C1)). It vanishes on flat regions, so it cannot change the unitarity charge N_c ≥ 0 of 14.3/15.2. So E(x) is bounded and integrable with Q_E = κ⁻¹Q₂ + ¼‖B_AB‖² for every β_FW ∈ ℝ, and Theorem 4/5 + 15.4 hold verbatim for every α ∈ ℝ, in particular α < 0. ε₀ may depend on α through |β_FW| in the tube constants, as it already depends on the line.
4. **The reduced-order framework is well defined and causal for both signs (THEOREM FW Sec. IV D; PROVED).** FW (4.20) replaces G⁽¹⁾ by ħs/κ in the vacuum-polarisation terms. What remains is the linearised Einstein operator with a given source: second order, hyperbolic, retarded solution, "no new degrees of freedom". The operator (1 + α□)⁻¹ is never inverted, so no α-dependent propagator, tachyonic or otherwise, appears. The scalaron pole belongs to the exact equation (3.38) only (FW App. A, Horowitz). There, in the swarm's convention, homogeneous R obeys ω² = k² − 1/α (VERIFIED (A4)). **α < 0 is the massive, non-tachyonic sign** (m² = 1/|α|), the same sign RefD's cosh(mx) witnesses use (decisions, Small #103: "m² = −1/a" for a < 0); α > 0 is the tachyonic sign. The task text's "for alpha < 0 the kernel K_alpha is oscillatory/tachyonic" has the sign reversed, and in any case K_α is not that kernel (§1).
5. **Consequence for the ladder.** Row "M5, second order" should read: "every FW scale α > 0 (FW (3.41)) and every value of the R² coefficient (swarm α = −6β_FW ∈ ℝ, both signs)". Item 7 of verdict2 §6 loses "α < 0 at second order": that open item does not exist. Mixed first-order states and third order stay as they were.
6. **Why M5 cannot be posed with T^Q literally (PROVED; VERIFIED (B)).** ⁽¹⁾H is identically conserved (it is the variation of ∫R²; VERIFIED (B1)). ⁽³⁾H is conserved only on conformally flat metrics: on g = −dt² + e^{2ε sin t}dx₁² + dx₂² + dx₃², which has Ric⁽¹⁾ ≠ 0, ∇^a⁽³⁾H_at = −(2/3)ε² sin t cos t + O(ε³) (VERIFIED (B5)). So for β ≠ 0 the second-order source β⁽³⁾H⁽²⁾[h₁,h₁] violates the linearised Bianchi constraint whenever h₁ is not conformally flat. This happens generically about Minkowski: matter sources Weyl curvature. The literal model therefore has no second-order solution, in exact or reduced order, independently of the sign of α. M5 is a rung about FW's conserved ⟨T⟩, where this is no issue (§2 item 6). This is context, not load-bearing for item 3.

## 1. Every place the M5 chain could depend on "alpha" (task item 1)
| place (file §) | what α / which coefficient | sign or size used? |
|---|---|---|
| firstorder3 §5; secondorder §0.3, §5 (α ≥ α₀, α-uniform tube bounds) | FW scale (3.41) | α large (superseded by §10, §12) |
| secondorder §10.0.4, §10.6 (α₀ = last zero of an explicit function of α) | FW scale | α ≥ α₀; removed in §12 |
| §12.0.1, Theorem 4 (12.3): "every α > 0" | FW scale | positivity of a length only |
| §12.0.2 sum rule, α_c = (κ‖∂_v̄χ̄₁,AB‖²/4Q̄₂)^{1/2} | FW scale | the threshold concerns ∫I⁽²⁾d²x only, not achronality |
| §13.0.1 Theorem 5, §14.0.4, §15.4 "every α > 0" | FW scale | none |
| K_α (firstorder3 §5; 10.6; 12.3: E = κ⁻¹K_α∗I_F⁽²⁾ + E^q) | FW's line kernel (6.29)/(6.31): K̃ = 1 − (Δk_T²/ω_c²)ln(λ̂²Δk_T²), ω_c² = 1/(32π²aL_p²), rescaled by the FW scale | built from S₁ only (FW: "the second term involving S₂ … does not contribute"); uses K̃(0) = 1, boundedness, the |x|⁻⁴ tail; no β_FW, no sign of a |
| S₂ = 8π[(2a/3 + 2b)L_p²H̃_λ + 2βL_p²] in Lemma P′ (firstorder3 §3.1: "S₂ ∝ ln(λ²l²) + const") | β_FW = −α_swarm/6 in the constant | only |S₂| ≤ C(1 + |ln|q||); the constant is already allowed |
| light-cone representative 10.1, Lemma B1 (12.6) | S₂ part: P[(ll + ½ηl²)]σ^c_c → (l²/2)δ_AB, so h̃₁^β = κ⁻¹S₂σ^c_c δ_AB, P[·]_va = 0 (VERIFIED (C1)) | bounded for every β; σ^c_c = (1 − 6ξ)k·k′ vanishes for conformal coupling |
| T⁽¹⁾_vac[h₂] (13.5(a)) | contains βB⁽¹⁾[h₂]; B⁽¹⁾_vv = 2∂_v²R⁽¹⁾ (VERIFIED (A2)) | zero line integral and zero null charge for every β |
| T⁽²⁾_vac[h₁,h₁] local terms (13.5(b): "including the μ-dependent ⁽¹⁾H, ⁽²⁾H at second order") | βB⁽²⁾[h₁,h₁] | U·V products; vanish on the flat region of 14.3(iii)/15.2(iii); in D_c only through |m(l)| ≤ C(1 + |ln l²|) |
| unitarity positivity (14.3(iii), 15.2(iii), w₂ > 0 in 15.1) | the T-Wightman spectral weight (c-type anomaly, field content) | positive for every unitary field; independent of the counterterms |
| sign of the charge Q₂ = ∫I_F⁽²⁾ ≥ 0 (FW (6.11), (6.37)), ¼‖B_AB‖² ≥ 0 | state and radiation functionals | test-field positivity; no counterterm enters |
| well-posedness of reduced order (FW (4.20), (4.23)) | none | second-order hyperbolic with given source, for all a, b, β, λ |

## 2. Proof of §0 item 3 (β_FW-blindness of every load-bearing step)
1. *First order (FW, THEOREM).* κG̃⁽¹⁾ = S₁s̃ + S₂(l_al_b − η_abl²)s̃^c_c (6.18). Its vv-component carries S₂ only as (λ·l)²S₂s̃^c_c; in FW's J(k, ∓k′) (6.24) this is (λ·k ∓ λ·k′)²S₂. The line integral (Λ → ∞ in (6.27)) puts β = β′ in the g-part, where the factor vanishes (VERIFIED (C2)). FW say so after (6.31): (6.32) "corresponds to the differential operator d²/dλ², which gives rise to a total derivative in the ANEC integral". So E⁽¹⁾ = K∗I_F does not depend on β_FW.
2. *Second-order lead part.* (4.23) applies (4.20) to ω̄⁽²⁾ and adds α⁻⁴⟨T⁽¹⁾[χ^(2,0)], ω_in,0⟩ ⊃ βB⁽¹⁾[χ^(2,0)]. On the line, B⁽¹⁾_vv = 2∂_v²R⁽¹⁾ exactly, because η_vv = 0 in the (v, u, x, y) chart (VERIFIED (A2) on a random degree-4 metric perturbation with all ten components). R⁽¹⁾[χ^(2,0)] = −κ⁻¹s^c_c[ω̄⁽²⁾] is a class-𝒜 bilinear, rapidly decaying with all derivatives on tubes (Lemma P′), so ∂_vR⁽¹⁾ → 0 at both ends. L-k scratch `anec_beta_blind` (§4) then gives E_β(x) = E₀(x) for every x and every β ∈ ℝ. The contribution to the total charge is also 0: by 13.5(a), T⁽¹⁾_vac[h₂] has null charge 0 (K̃(0) = 1), and its β-part is a ∂_v² on each line.
3. *Representative and tube hypotheses (C1)–(C4).* h₁^LC (10.1) picks up h̃₁^β = κ⁻¹S₂σ^c_c δ_AB (VERIFIED (C1): P[ll + ½ηl²]_va = 0, P[ll + ½ηl²]_AB = (l²/2)δ_AB). This is bounded with all derivatives by the same estimate that already covers the logarithmic part of S₂ (Lemma P′ uses |S₂| ≤ C(1 + |ln|q||), and a constant is a special case). h₁,va ≡ 0 is kept. Every constant in (C1)–(C4), (E), N1–N3 depends on |β_FW| through C, never on its sign.
4. *Charge.* Q_E = κ⁻¹Q₂ + P_v[R_full] (13.5). R_full is conserved for every β because B_ab is identically conserved (VERIFIED (B1)), so the conservation steps of 12.2(b), 13.2(c), 14.3(ii), 15.2(ii) hold verbatim. The early-plane limits use N1–N3 with constants depending on |β|. The sum rule E = I⁽²⁾ + ¼∫|∂_vh₁,AB|²dv (12.3) contains β on both sides through h₁,AB, but its total ∫E = κ⁻¹Q₂ (+ ¼‖B^in‖²) does not.
5. *Vacuum term (14.3, 15.2).* On u ≥ c + R the cut-off metric is η, and every local curvature term, βB_ab included, vanishes there. So Y(c + R) = N_c ≥ 0 is the normal-ordered null momentum of the created pairs, independent of the counterterms. The defect D_c involves T⁽¹⁾_vac only through its Fourier multiplier, |m(l)| ≤ C(1 + |ln|l²||); adding the constant β changes C only. Hence P_v[R_full] = ¼‖B_AB‖² for every β.
6. *The model's ⁽³⁾H coefficient.* In FW's QFT the quadratic anomaly terms (Euler and Weyl² densities with field-content coefficients) sit inside T⁽²⁾_vac[h₁,h₁], together with the non-local pieces that make the total conserved (Wald's axioms). They are handled as a whole by step 5, which uses only conservation, causality and flat-space normal ordering. There is no free sign to vary. A free coefficient β ≠ 0 of ⁽³⁾H alone is not admissible about Minkowski (§0 item 6).
7. *Conclusion.* Theorems 3, 3′, 4, 4′, 5 and statement 15.4 are linear in the vacuum-polarisation source and use only (i) Q_E > 0 or the vanishing case, (ii) tube bounds with |β|-dependent constants, and (iii) unitarity. None of these depends on the sign of α. ∎

## 3. Task item 2: the two other options
- *Counterexample (pure first-order state with negative second-order ANEC on an achronal line, α < 0).* Impossible within 𝒞₂^full / 15.4's class. Q_E = κ⁻¹Q₂ + ¼‖B_AB‖² does not depend on α, so Q_E > 0 unless ω⁽¹⁾ = 0 and h^in = 0, and Theorem 4/5 makes the line non-achronal. In the remaining case the second-order integral is 0. The only known route to a negative second-order integral on an achronal line is a negative total null charge (pp-wave null dust 12.4, `ppwave-null-dust-achronal`), and the counterterm cannot produce one: its charge is identically 0.
- *Ill-defined / acausal framework at α < 0.* No (§0 item 4). Reduced order is sign-blind. The exact linearised equation is better behaved at α < 0 (massive scalaron) than at α > 0 (tachyon). For both signs FW discard its extra solutions (spin-2 runaways from the non-local a-term, and the scalaron) by reduction of order.

## 4. Lean (L-k scratch, not locked): `anec_beta_blind`
```lean
import Mathlib

open MeasureTheory Filter Topology

/-- beta-blindness of an ANEC line integral. On a null line with affine parameter `v`, the
R^2-counterterm (FW's `beta B_ab`, the model's `-(alpha/6) (1)H_ab`) adds to `R_vv` a term
`beta * Phi''` with `Phi' -> 0` at both ends. It changes the line integral by nothing, for EVERY
real `beta` (no sign condition). -/
theorem anec_beta_blind (E0 Phi' Phi'' : ℝ → ℝ)
    (hPhi' : ∀ v, HasDerivAt Phi' (Phi'' v) v)
    (hE0 : Integrable E0) (hPhi'' : Integrable Phi'')
    (hbot : Tendsto Phi' atBot (𝓝 0)) (htop : Tendsto Phi' atTop (𝓝 0)) :
    ∀ β : ℝ, ∫ v, (E0 v + β * Phi'' v) = ∫ v, E0 v := by
  intro β
  have h0 : ∫ v, Phi'' v = 0 := by
    rw [integral_of_hasDerivAt_of_tendsto hPhi' hPhi'' hbot htop]; ring
  rw [integral_add hE0 (hPhi''.const_mul β), integral_const_mul, h0, mul_zero, add_zero]
```
`lean_check` (scratch): compiles, 0 errors, 0 sorry, `#print axioms` → [propext, Classical.choice, Quot.sound]. A satisfiability `example` with Φ ≡ 0 was also included. **What it certifies:** the one-variable step "a β·∂_v² term adds nothing to a line integral, for every β ∈ ℝ". **What it does not certify:** that B⁽¹⁾_vv = 2∂_v²R⁽¹⁾ (sympy (A2)), the decay of ∂_vR⁽¹⁾ on tubes (Lemma P′), or the quadratic β-terms (§2 items 4–5, by hand). Not locked, by design: memory rule #560/#627 says no new root for a trivial one-variable core. Main may lock it if wanted.

## 5. Script and output
/tmp/m5neg/m5neg_chk.py (run with `mcp__proof_finder_proof_finder_math_python @/tmp/m5neg/m5neg_chk.py`, 8.3 s):
- (A) random degree-4 h (ten components, seed 3), g = η + εh in the chart (v, u, x, y), η_vv = 0. The swarm's H1 is computed from its definition to O(ε) and compared with FW (3.33) B⁽¹⁾ = −2η□R⁽¹⁾ + 2∂∂R⁽¹⁾.
- (B) Bianchi I metric diag(−1, e^{2p}, e^{2q}, e^{2r}): exact covariant divergences of H1 and H3.
- (C) The S₂ structure under the light-cone projector P of 10.1, and FW's J factor.
```
(A1) H1 - eps*B1_FW(3.33) residual: True  R1 nonzero: True
(A2) H1_vv^(1) - 2 d_v^2 R1: 0
(A3) trace H1^(1) + 6 box R1: 0
(A4) homogeneous scalaron: omega^2 = k**2 - 1/alpha  => m^2 = -1/alpha: alpha<0 massive (m^2 = 1/|alpha|), alpha>0 tachyonic
(B1) div H1 (Bianchi I, all components): [0, 0, 0, 0]
(B2) div H3, t-component nonzero: True ; spatial comps: [0, 0, 0]
(B3) div H3 at p=q=r (flat FRW, conformally flat): 0
(B4) div H3 t-comp at p=sin t, q=r=0, t=1/3: cos(1/3)/6 + sin(4/3)/6 + cos(1)/2 = 0.58963363
(C1) trace of S2 structure = 6*l_u*l_v - 3*l_x**2 - 3*l_y**2 ; P[.]_va = [0, 0, 0, 0] ; P[.]_AB = True (= (l^2/2) delta_AB)
(C2) S2 factor of J(k,-k') at beta=beta': 0
```
(B5) separate snippet, same definitions, p = ε sin t, q = r = 0: `∇^a H3_at = -2ε² sin t cos t/3 + ε³(-2 sin²t cos t + 2 cos t/3) + O(ε⁴)`, `Ric⁽¹⁾_tt = ε sin t`.
