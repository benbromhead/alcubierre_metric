# r2/qei.md — task #72, lane QEI, rung M6 (QEI)

## 0. Verdict
1. **The 2D route has no 4D analogue at line level.** A null-line QEI (twod-qei-implies-anec's hypothesis `hQ`) is FALSE for the free massless scalar in 4D Minkowski: weighted null averages are unbounded below on Hadamard states (THEOREM Fewster–Roman gr-qc/0209036 Thm II.1).
2. **Strongest candidate that implies ANEC (PROVED, FORMAL):** the *global* double-smeared null energy condition DSNEC(r, C) on a tube |v| < r around Γ: every product window φ(u)ψ(v), every boost a > 0, every window size: ∫∫T φ²ψ² ≥ −C·dsQ_a(φ,ψ), dsQ in FFK eq. (119) form. Then (A1) windows of length L obey a −C·L⁻² bound, (A2) transversally smeared ANEC, (A3) ANEC on Γ given continuity + an integrable majorant. FORMAL: `null-qei-implies-anec-4d` (§1).
3. **It is not a theorem for the fields of the counterexamples, and the cosh bounce violates it.** DSNEC is a THEOREM only in Minkowski: minimally coupled free scalar (FFK 2111.05772 eqs. (49), (119)) and free Dirac (Fragoso–Guo 2405.10228, abstract); it is FALSE for conformally coupled free bosons, unbounded by raising particle number (FFKP 2412.10618, abstract); no curved-spacetime version is proved (Kontou 2405.05963 §6.3: "Neither the SNEC nor the DNSEC have been proven for curved spacetimes"). FORMAL (B, B′): on a tube whose geodesics share an integrable profile with negative integral, DSNEC fails for every C; the cosh profile −2h²/(1+h²u²)² is such a profile.
4. **Every scale-restricted QEI is satisfied by the cosh bounce, so none implies MC (DISPROVED, reduction).** FORMAL (C1, C2): any continuous null energy T ≥ −m satisfies the line (SNEC-form) inequality on windows of half-width ρ with 4mρ² ≤ C, and the double-smeared inequality on boxes ρu×ρv with 16mρu³ρv ≤ C. With m = 2h² (B′), the cosh solution satisfies SNEC/DSNEC on every window smaller than a fixed fraction of the curvature radius 1/h, while ∫T_kk dλ = −πh (capstone). Exact thresholds (VERIFIED §3): SNEC holds on centred windows up to ρ*h = 1.278 at Ch² = 1 (B = 1/32π, 8πG = 1); DSNEC (C h² = 30, reference value) holds on every box with ρh ≤ 0.984 and is first violated by Gaussian windows of along-width s ≳ 1/h with transverse width w ≫ 1/h.
5. **KO15 route (timelike null-projected QI + NCC on the tube) is empty self-consistently (PROVED, trivial).** KO15 Thm 1 (1507.00297 §II A–B) assumes R_ab V^aV^b ≥ 0 for null V in the tube. On shell R_kk = T_kk (8πG = 1), so this hypothesis is the pointwise NEC on Γ and ∫T_kk ≥ 0 is immediate (Mathlib `integral_nonneg`); the QI does no work. Cosh violates NCC everywhere (R_kk = −2h²/(1+h²λ²)² < 0). KO15 §VIII itself lists the self-sourced case as open, argued against "on dimensional grounds".
6. **Mechanism located.** The cosh bounce evades every QEI route through the same door: the null energy is O(h²) ~ curvature, so (i) any bound valid below the curvature scale holds automatically (C1, C2), and (ii) ANEC needs windows ≫ 1/h, where the hypotheses of every proved QEI fail: no curved-space DSNEC/SNEC, KO15 needs NCC, KO14/KO15 work to first order in curvature with the curvature scale fixed while the window shrinks (KO15 eq. (160)–(161): t₀ → 0 at fixed R_max; here the needed windows are ≥ 1/√R).

Final line: **MC[T_QEI(4d)]: PROVED under the global (all-scale, all-boost) double-smeared null QEI on a tube around Γ, plus continuity and an integrable majorant (theorem for free fields: NO — Minkowski-only, minimally coupled scalar and Dirac; false for conformally coupled bosons; not proved in curved spacetime; violated by the cosh bounce) / DISPROVED for every scale-restricted (SNEC or DSNEC below the curvature scale) T_QEI, which the cosh anomaly solution satisfies (reduction: Lean kernel C1, C2, B′ + capstone `frw-cosh-tensor-counterexample`).**

## 1. Formal status
- **`null-qei-implies-anec-4d` FORMALLY PROVED.** Statement audited SOUND by RefB (#244, #254) → `proof_create_project` (Challenge sha256 09ba422f…c07c2) → `proof_submit_lemma` root `NullQEI4d.null_qei_implies_anec_4d`: `accepted: true`, stage `proved`, axioms `[propext, Classical.choice, Quot.sound]` → `proof_verify` plain, verification id 24: **status `accepted`, exit_code 0, kernels `[nanoda, lean-default]`**, solution sha256 1ae0d4da…d8d77b (src/Main.lean = Appendix). Scratch check before lock: 0 errors, 0 sorry, `#print axioms` → `[propext, Classical.choice, Quot.sound]`.
- Certifies: §L "What it certifies". Does NOT certify (in addition to §L): that the (u,v) chart and profile of the cosh bounce are the capstone's (chart-level link: closed formally in §6); that FK's SNEC or a curved-space DSNEC holds for the anomaly fields (no such theorem exists); the constant identifications of §3 (INFERENCE); KO15's theorem (literature). The trivial NCC step (§0 item 5) is not in the locked theorem; it is Mathlib's `integral_nonneg`.
- Master interface: instantiated in §6 (task #80): `¬ MC (T_QEIloc C κ) A_true` for 4κ ≤ C is a Lean theorem (`qei-cosh-chart-link`, verification id 29).

## 2. Hand proofs (each is the Lean proof in §L/Appendix; INFERENCE outside Lean only where marked)
- (A1) φ = F(·/L), a = 1/L: ‖φ‖² = L‖F‖², ‖φ′‖² = L⁻¹‖F′‖², ‖φ″‖² = L⁻³‖F″‖², so dsQ_{1/L}(φ,ψ) = L⁻²dsQ₁(F,ψ). (A2) F = bump equal to 1 on [−1,1]; dominated convergence (majorant |Tψ²|) on ℝ², L = n+1; the lower bound −C·dsQ₁/(n+1)² → 0. (A3) I(v) = ∫T(u,v)du is continuous at 0 (dominated by G); if I(0) < 0, I < I(0)/2 on |v| < δ; a bump ψ in |v| < min(δ, r) gives ∫ψ²I ≤ (I(0)/2)∫ψ² < 0 (Fubini), contradicting (A2). (B) ∫∫τ(u)ψ(v)² = (∫τ)(∫ψ²) < 0 contradicts (A2). (B′) |τ_h| ≤ 2h²(1+h²u²)⁻¹ integrable; τ_h < 0 everywhere; (1+h²u²)² ≥ 1.
- (C1) Poincaré with weight w = −(u−u₀)/(2ρ²): φ′² = (φ′ − wφ)² + (wφ²)′ − (w′ + w²)φ², and −(w′+w²) ≥ 1/(4ρ²) on |u−u₀| < ρ, so ‖φ‖² ≤ 4ρ²‖φ′‖²; then ∫τφ² ≥ −m‖φ‖² ≥ −C‖φ′‖². (C2) ‖φ′‖² = −∫φφ″ and 2σ|φφ″| ≤ σ²φ² + φ″² give ‖φ″‖² ≥ ‖φ′‖²/(4ρu²) ≥ ‖φ‖²/(16ρu⁴); dropping the a³ term, dsQ_a ≥ 6a‖φ′‖²‖ψ′‖² + a⁻¹‖φ″‖²‖ψ‖² ≥ ‖φ‖²‖ψ‖²(6a²ρu² + ρv²)/(16aρu⁴ρv²) ≥ ‖φ‖²‖ψ‖²/(16ρu³ρv), since 6a²ρu² − aρuρv + ρv² > 0; then C·dsQ ≥ m‖φ‖²‖ψ‖² ≥ −∫∫Tφ²ψ² bound.
- Chart reading of (B) for the cosh bounce (was INFERENCE, RefB note 1; now FORMAL, §6 clause (1)–(2)): x-translations are isometries of flat FRW, so the null geodesics Γ_v(λ) = Γ(λ) + (0, v, 0, 0) with k = (1/a, 1/a², 0, 0), λ = 0 at t = 0, all carry T_kk = τ_h(λ) (capstone "along stress" clause for v = 0). In this (u,v) chart (u = λ) the u = const curves are not null; "global DSNEC in curved spacetime" is not a literature object. (A3) covers any chart with u affine on each geodesic: the ANEC integral of each geodesic is c(v)·(−πh) < 0 for an affine rescaling c(v) > 0, so global DSNEC fails in every such chart.

## 3. Numerics (VERIFIED: `mcp__proof_finder_proof_finder_math_python @/tmp/r2_72.py`, exit 0, script deleted)
Units h = 1, τ(x) = −2/(1+x²)². Output: `int tau = -3.14159265358979 -pi = -3.14159265358979`.
- SNEC on centred windows supported in [−ρ, ρ]: critical ρ* = first zero of the even zero-energy solution of φ″ = (τ/C)φ (RK4, step 5e−4). `C h^2=0.033333: rho* h = 0.20388 ; C1 sufficient sqrt(C/8) = 0.06455` · `C h^2=1: rho* h = 1.2782 ; 0.35355` · `C h^2=30: rho* h = 20.032 ; 1.9365`. Ch² = 1 is FK's SNEC with B = 1/(32π) (the value Kontou 2405.05963 quotes as saturating the SNEC) at 8πG = 1, i.e. C = 4B/G.
- DSNEC with Gaussian windows e^{−u²/2s²}, e^{−v²/2w²}, boost minimised on a 20001-point log grid in [e⁻¹⁵, e¹⁵]; the number is the least C h² that would make the inequality hold (violation if > 30): s=0.25: w=0.25…100 → 0.0032, 0.0128, 0.0511, 0.128, 1.28 (all ok) · s=1: 0.134, 0.538, 2.15, 5.38, 53.8 (VIOL at w=100) · s=4: 2.94, 11.7, 47, 117, 1170 (VIOL from w=4) · s=10: 19, 76.1, 304, 761, 7610 (VIOL from w=1).
- Reference constant: C h² = 30 N_s/N_α for N_s minimally coupled scalars with FFK's constant 1/(48π²) per field (RefB's derivation, INFERENCE) and h²G = 180π/N_α (verdict.md §2); it is N-independent, so the violation scale s, w ~ 1/h does not move with N. This is a comparison value only: the anomaly model's fields are conformal, for which DSNEC is not a theorem (verdict item 3).

## 4. Literature (fetched this session)
Fewster–Roman gr-qc/0209036: abstract; Thm II.1 (null-averaged T_kk unbounded below, massless minimal scalar, 4D Minkowski); Thm III.1, eq. (III.10) (timelike-averaged null-projected QEI in any globally hyperbolic spacetime; flat massless bound −(v·ℓ)²/(12π²)∫g″²); §II.D: the states obey ANEC. Fewster–Olum–Pfenning gr-qc/0609007: Thm II.1, ANEC cannot be uniformly violated on a null geodesic with a flat tubular neighbourhood (boundaries allowed; condition (2) forces achronality). Kontou–Olum 1212.2290: Thm 1 conditional on their Conjecture 1 (curved-space QI); §VI dimensional argument against self-consistent violation. Kontou–Olum 1410.0665: abstract + eq. (3), QI to first order in curvature on timelike geodesics, bounds on Ricci only. Kontou–Olum 1507.00297: §II A assumptions (tubular neighbourhood, NCC in M′, curvature bounds (3)–(4), minimal massless scalar in M′); Thm 1 ("cannot converge uniformly to negative values on all geodesics in M′"); eqs. (155), (160)–(161); §VIII. Freivogel–Krommydas 1807.03808: abstract, §3.2 conjecture (36), validity "on scales small compared to the radius of curvature". Fliss–Freivogel 2108.06068: abstract, (1.2)–(1.3) (SNEC with UV cutoff; light-sheet smearing cannot improve it). Fliss–Freivogel–Kontou 2111.05772: abstract, eqs. (49), (51), (53)–(54) (ANEC from DSNEC), (115), (119), (121), (136), §VI (curved case open). Kontou–Sanders 2003.01815: passages on Fewster–Roman (no null QEI in 4D), on FOP's ANEC proof, and on the Graham–Olum self-consistent AANEC. Kontou 2405.05963: §6.3 ("Neither the SNEC nor the DNSEC have been proven for curved spacetimes"), §3.4. Fragoso–Guo 2405.10228 and FFKP 2412.10618: abstracts. Urban–Olum 0910.5925: abstract, eq. (3) (4D conformal ANEC weight Ω⁻⁴).

## 5. Dead ends
- A 4D line QEI (twod form) as hypothesis: excluded by Fewster–Roman; would be vacuous for free fields.
- KO15 + NCC: hypothesis implies the conclusion pointwise on shell (§0 item 5).

## L. Locked statement (Challenge.lean, audited SOUND by RefB) (slug `null-qei-implies-anec-4d`, scratch rel_path `src/Scratch_r2_null_qei_4d.lean`)
lean_check of exactly this text: compiles true, error_count 0, sorry_count 1 (the root). Audited SOUND by RefB (#244 on the 5-import text, #254 on this import-extended text: +3 Mathlib imports, no other token changed).
```lean
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Calculus.Deriv.Support
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

open MeasureTheory Filter Topology

noncomputable section
namespace NullQEI4d

/-- Smooth, compactly supported real test function on the line. -/
def IsTest (φ : ℝ → ℝ) : Prop :=
  ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ ∧ HasCompactSupport φ

/-- Quadratic form of the d = 4 double-smeared null-energy bound on a product window
`g(u,v) = φ(u) ψ(v)` with boost parameter `a = e^{2η} > 0`:
`a³ ‖φ‖² ‖ψ''‖² + 6 a ‖φ'‖² ‖ψ'‖² + a⁻¹ ‖φ''‖² ‖ψ‖²` (L² norms on ℝ).
`u` is the affine parameter along the null geodesics, `v` the transverse null coordinate. -/
def dsQ (a : ℝ) (φ ψ : ℝ → ℝ) : ℝ :=
  a ^ 3 * ((∫ u, (φ u) ^ 2) * ∫ v, (deriv (deriv ψ) v) ^ 2)
    + 6 * a * ((∫ u, (deriv φ u) ^ 2) * ∫ v, (deriv ψ v) ^ 2)
    + a⁻¹ * ((∫ u, (deriv (deriv φ) u) ^ 2) * ∫ v, (ψ v) ^ 2)

/-- Global (all scales) flat-form double-smeared null energy condition with constant `C` for the
null energy `T u v` on the tube `|v| < r`: for every product window and every boost `a > 0`,
`∫∫ T φ(u)² ψ(v)² du dv ≥ - C · dsQ a φ ψ`. -/
def DSNEC (r : ℝ) (T : ℝ → ℝ → ℝ) (C : ℝ) : Prop :=
  ∀ φ ψ : ℝ → ℝ, IsTest φ → IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) → ∀ a : ℝ, 0 < a →
    -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2

/-- Null energy along the null geodesics of the flat-FRW `cosh` bounce (`a(t) = cosh (h t)`),
as a function of the affine parameter: `-2h² / (1 + (h u)²)²`. -/
def coshProfile (h u : ℝ) : ℝ := -(2 * h ^ 2) / (1 + (h * u) ^ 2) ^ 2

theorem null_qei_implies_anec_4d :
    -- (A) the global double-smeared inequality implies ANEC
    (∀ (r : ℝ) (T : ℝ → ℝ → ℝ) (C : ℝ), 0 < r → DSNEC r T C →
      -- (A1) window bound, decaying like `L⁻²`
      (∀ F ψ : ℝ → ℝ, IsTest F → IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) → ∀ L : ℝ, 0 < L →
        -(C / L ^ 2 * dsQ 1 F ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (F (p.1 / L)) ^ 2 * (ψ p.2) ^ 2) ∧
      -- (A2) transversally smeared ANEC
      (∀ ψ : ℝ → ℝ, IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) →
        Integrable (fun p : ℝ × ℝ => T p.1 p.2 * (ψ p.2) ^ 2) →
        0 ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (ψ p.2) ^ 2) ∧
      -- (A3) ANEC on the central geodesic `v = 0`
      (Continuous (fun p : ℝ × ℝ => T p.1 p.2) →
        (∃ G : ℝ → ℝ, Integrable G ∧ ∀ u v, |v| < r → |T u v| ≤ G u) →
        0 ≤ ∫ u, T u 0)) ∧
    -- (B) it fails, for every constant, on any tube of geodesics sharing a profile of negative total
    (∀ (r : ℝ) (τ : ℝ → ℝ) (C : ℝ), 0 < r → Integrable τ → (∫ u, τ u) < 0 →
      ¬ DSNEC r (fun u _ => τ u) C) ∧
    -- (B') the cosh profile is such a profile, and is bounded below by `-2h²`
    (∀ h : ℝ, 0 < h → Integrable (coshProfile h) ∧ (∫ u, coshProfile h u) < 0 ∧
      ∀ u, -(2 * h ^ 2) ≤ coshProfile h u) ∧
    -- (C1) scale-restricted line inequality (SNEC form) is automatic for null energy bounded below
    (∀ (τ : ℝ → ℝ) (m C ρ u₀ : ℝ), Continuous τ → 0 ≤ m → (∀ u, -m ≤ τ u) → 4 * m * ρ ^ 2 ≤ C →
      ∀ φ : ℝ → ℝ, IsTest φ → (∀ u, ρ ≤ |u - u₀| → φ u = 0) →
        -(C * ∫ u, (deriv φ u) ^ 2) ≤ ∫ u, τ u * (φ u) ^ 2) ∧
    -- (C2) scale-restricted double-smeared inequality is automatic for null energy bounded below
    (∀ (T : ℝ → ℝ → ℝ) (m C ρu ρv u₀ v₀ : ℝ), Continuous (fun p : ℝ × ℝ => T p.1 p.2) →
      0 ≤ m → (∀ u v, -m ≤ T u v) → 0 < ρu → 0 < ρv → 16 * m * ρu ^ 3 * ρv ≤ C →
      ∀ φ ψ : ℝ → ℝ, IsTest φ → IsTest ψ →
        (∀ u, ρu ≤ |u - u₀| → φ u = 0) → (∀ v, ρv ≤ |v - v₀| → ψ v = 0) →
        ∀ a : ℝ, 0 < a →
          -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) := by
  sorry

end NullQEI4d
```
### Plain-English reading
`u` = affine parameter along a one-parameter family of null geodesics, `v` = label of the geodesic (transverse null coordinate on a null 2-surface through Γ = {v = 0}), `T u v` = T_ab k^a k^b there. `IsTest` = smooth with compact support. `dsQ a φ ψ = a³‖φ‖²‖ψ''‖² + 6a‖φ'‖²‖ψ'‖² + a⁻¹‖φ''‖²‖ψ‖²` (L² norms): for a = e^{2η} this is 48π² times the right side of Fliss–Freivogel–Kontou arXiv:2111.05772 eq. (119) (d = 4 massless scalar, product windows, boost η) in position space. `DSNEC r T C` = "for all product windows φ(u)ψ(v) with ψ supported in |v| < r and all boosts a > 0: ∫∫ T φ²ψ² du dv ≥ −C·dsQ a φ ψ" (no restriction on the size of the window in u).
- (A1) DSNEC ⇒ for every window F, ψ and L > 0: ∫∫ T F(u/L)²ψ(v)² ≥ −(C/L²)·dsQ 1 F ψ.
- (A2) DSNEC ⇒ transversally smeared ANEC: if T(u,v)ψ(v)² is integrable on the plane then ∫∫ T ψ(v)² du dv ≥ 0.
- (A3) DSNEC + T continuous + an integrable majorant G(u) ≥ |T(u,v)| for |v| < r ⇒ ∫ T(u,0) du ≥ 0 (ANEC on Γ).
- (B) If all geodesics of the tube carry the same profile τ(u), τ integrable with ∫τ < 0, then DSNEC fails for every C and r > 0.
- (B') The cosh profile τ_h(u) = −2h²/(1+h²u²)² (capstone `frw-cosh-tensor-counterexample`, clause "along stress") is integrable, has negative integral, and is ≥ −2h².
- (C1) If τ is continuous and ≥ −m (m ≥ 0), then the line inequality ∫τφ² ≥ −C∫φ'² holds for all windows φ vanishing outside |u−u₀| < ρ as soon as 4mρ² ≤ C.
- (C2) If T is continuous and ≥ −m, the double-smeared inequality with constant C holds for all product windows of radii ρu, ρv and all boosts as soon as 16·m·ρu³·ρv ≤ C.
### What it certifies / does NOT certify
Certifies: the analytic step "global double-smeared null QEI with decaying bound ⇒ ANEC" (A); that this hypothesis is violated by the null-energy profile of the round-1 counterexample (B, B'); that scale-restricted QEIs (SNEC form C1, DSNEC form C2) hold for any null energy bounded below, so they cannot imply ANEC (C + B').
Does NOT certify: that any quantum field satisfies `DSNEC` (literature: free massless scalar in Minkowski only); that `T u v` is the null energy of a metric/state (the chart, the geodesic family and T_kk are inputs); that the cosh null energy equals `coshProfile` (that is the capstone's clause); anything about Hadamard states. Bochner caveat: `∫` is Mathlib's integral (0 on non-integrable integrands). In `DSNEC` the reading holds for locally integrable T (e.g. continuous); (A2) carries its integrability hypothesis explicitly; (A3), (C1), (C2) assume continuity; (B) has τ integrable, so every integral there is genuine.
Satisfiability: `DSNEC r T C` holds for every T ≥ 0 measurable with C ≥ 0 (trivially) and, by (C2), for every continuous bounded-below T on windows below a size threshold; global non-trivial instances (T negative somewhere) are supplied by the literature theorem, not by Lean.

## Appendix. src/Main.lean (verified, sha256 1ae0d4da…d8d77b)
```lean
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Calculus.Deriv.Support
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

open MeasureTheory Filter Topology

noncomputable section
namespace NullQEI4d

/-- Smooth, compactly supported real test function on the line. -/
def IsTest (φ : ℝ → ℝ) : Prop :=
  ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ ∧ HasCompactSupport φ

/-- Quadratic form of the d = 4 double-smeared null-energy bound on a product window
`g(u,v) = φ(u) ψ(v)` with boost parameter `a = e^{2η} > 0`:
`a³ ‖φ‖² ‖ψ''‖² + 6 a ‖φ'‖² ‖ψ'‖² + a⁻¹ ‖φ''‖² ‖ψ‖²` (L² norms on ℝ).
`u` is the affine parameter along the null geodesics, `v` the transverse null coordinate. -/
def dsQ (a : ℝ) (φ ψ : ℝ → ℝ) : ℝ :=
  a ^ 3 * ((∫ u, (φ u) ^ 2) * ∫ v, (deriv (deriv ψ) v) ^ 2)
    + 6 * a * ((∫ u, (deriv φ u) ^ 2) * ∫ v, (deriv ψ v) ^ 2)
    + a⁻¹ * ((∫ u, (deriv (deriv φ) u) ^ 2) * ∫ v, (ψ v) ^ 2)

/-- Global (all scales) flat-form double-smeared null energy condition with constant `C` for the
null energy `T u v` on the tube `|v| < r`: for every product window and every boost `a > 0`,
`∫∫ T φ(u)² ψ(v)² du dv ≥ - C · dsQ a φ ψ`. -/
def DSNEC (r : ℝ) (T : ℝ → ℝ → ℝ) (C : ℝ) : Prop :=
  ∀ φ ψ : ℝ → ℝ, IsTest φ → IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) → ∀ a : ℝ, 0 < a →
    -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2

/-- Null energy along the null geodesics of the flat-FRW `cosh` bounce (`a(t) = cosh (h t)`),
as a function of the affine parameter: `-2h² / (1 + (h u)²)²`. -/
def coshProfile (h u : ℝ) : ℝ := -(2 * h ^ 2) / (1 + (h * u) ^ 2) ^ 2

lemma IsTest.comp_div {F : ℝ → ℝ} (hF : IsTest F) {L : ℝ} (hL : 0 < L) :
    IsTest (fun x => F (x / L)) := by
  refine ⟨hF.1.comp (contDiff_id.div_const L), ?_⟩
  have := hF.2.comp_homeomorph (Homeomorph.mulRight₀ L⁻¹ (inv_ne_zero hL.ne'))
  simpa [Function.comp_def, div_eq_mul_inv] using this

lemma IsTest.deriv {F : ℝ → ℝ} (hF : IsTest F) : IsTest (deriv F) :=
  ⟨(contDiff_infty_iff_deriv.mp hF.1).2, hF.2.deriv⟩

lemma deriv_comp_div {F : ℝ → ℝ} (hF : IsTest F) (L : ℝ) (x : ℝ) :
    deriv (fun x : ℝ => F (x / L)) x = deriv F (x / L) * (1 / L) :=
  (((hF.1.differentiable (by simp)) (x / L)).hasDerivAt.comp x ((hasDerivAt_id x).div_const L)).deriv

lemma deriv2_comp_div {F : ℝ → ℝ} (hF : IsTest F) (L : ℝ) (x : ℝ) :
    deriv (deriv (fun x : ℝ => F (x / L))) x = deriv (deriv F) (x / L) * (1 / L) ^ 2 := by
  have h1 : deriv (fun x : ℝ => F (x / L)) = fun x => deriv F (x / L) * (1 / L) :=
    funext (deriv_comp_div hF L)
  rw [h1]
  have hd := hF.deriv
  have := ((((hd.1.differentiable (by simp)) (x / L)).hasDerivAt.comp x
    ((hasDerivAt_id x).div_const L)).mul_const (1 / L))
  simp only [Function.comp_def, id] at this
  rw [this.deriv]; ring

lemma int_sq_comp_div (f : ℝ → ℝ) {L : ℝ} (hL : 0 < L) :
    ∫ x, (f (x / L)) ^ 2 = L * ∫ x, (f x) ^ 2 := by
  rw [Measure.integral_comp_div (fun y => (f y) ^ 2) L, abs_of_pos hL, smul_eq_mul]


lemma dsQ_scale {F : ℝ → ℝ} (hF : IsTest F) (ψ : ℝ → ℝ) {L : ℝ} (hL : 0 < L) :
    dsQ (1 / L) (fun x => F (x / L)) ψ = 1 / L ^ 2 * dsQ 1 F ψ := by
  have e0 := int_sq_comp_div F hL
  have e1 : ∫ x, (deriv (fun x : ℝ => F (x / L)) x) ^ 2 = L * (1 / L) ^ 2 * ∫ x, (deriv F x) ^ 2 := by
    simp_rw [deriv_comp_div hF L, mul_pow]
    rw [integral_mul_const, int_sq_comp_div (deriv F) hL]; ring
  have e2 : ∫ x, (deriv (deriv (fun x : ℝ => F (x / L))) x) ^ 2
      = L * ((1 / L) ^ 2) ^ 2 * ∫ x, (deriv (deriv F) x) ^ 2 := by
    simp_rw [deriv2_comp_div hF L, mul_pow]
    rw [integral_mul_const, int_sq_comp_div (deriv (deriv F)) hL]; ring
  unfold dsQ
  rw [e0, e1, e2]
  field_simp

lemma window_bound {r : ℝ} {T : ℝ → ℝ → ℝ} {C : ℝ} (h : DSNEC r T C) {F ψ : ℝ → ℝ}
    (hF : IsTest F) (hψ : IsTest ψ) (hψr : ∀ v, r ≤ |v| → ψ v = 0) {L : ℝ} (hL : 0 < L) :
    -(C / L ^ 2 * dsQ 1 F ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (F (p.1 / L)) ^ 2 * (ψ p.2) ^ 2 := by
  have := h (fun x => F (x / L)) ψ (hF.comp_div hL) hψ hψr (1 / L) (by positivity)
  rw [dsQ_scale hF ψ hL] at this
  have e : C / L ^ 2 * dsQ 1 F ψ = C * (1 / L ^ 2 * dsQ 1 F ψ) := by ring
  rw [e]; exact this

/-- the fixed window -/
def bump0 : ContDiffBump (0 : ℝ) := ⟨1, 2, one_pos, one_lt_two⟩

lemma bump0_test : IsTest (bump0 : ℝ → ℝ) := ⟨bump0.contDiff, bump0.hasCompactSupport⟩

lemma window_tendsto {α : Type*} [MeasurableSpace α] (μ : Measure α) (f : α → ℝ) (hf : Integrable f μ)
    (g : α → ℝ) (hg : Measurable g) :
    Tendsto (fun n : ℕ => ∫ a, f a * (bump0 (g a / ((n : ℝ) + 1))) ^ 2 ∂μ) atTop (𝓝 (∫ a, f a ∂μ)) := by
  refine tendsto_integral_of_dominated_convergence (fun x => ‖f x‖) (fun n => ?_) hf.norm (fun n => ?_) ?_
  · exact hf.aestronglyMeasurable.mul
      (((bump0.continuous.measurable.comp (hg.div_const _)).pow_const 2).aestronglyMeasurable)
  · refine Eventually.of_forall fun x => ?_
    have h0 := bump0.nonneg (x := g x / ((n : ℝ) + 1)); have h1 := bump0.le_one (x := g x / ((n : ℝ) + 1))
    rw [norm_mul, Real.norm_eq_abs ((bump0 (g x / ((n : ℝ) + 1))) ^ 2), abs_of_nonneg (by positivity)]
    exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ h0 h1)
  · refine Eventually.of_forall fun x => ?_
    have hev : ∀ᶠ n : ℕ in atTop, f x * (bump0 (g x / ((n : ℝ) + 1))) ^ 2 = f x := by
      filter_upwards [eventually_ge_atTop ⌈|g x|⌉₊] with n hn
      have hx : |g x| ≤ (n : ℝ) + 1 := by
        have h1 := Nat.le_ceil |g x|; have h2 : (⌈|g x|⌉₊ : ℝ) ≤ n := by exact_mod_cast hn
        linarith
      have h1 : bump0 (g x / ((n : ℝ) + 1)) = 1 := by
        apply bump0.one_of_mem_closedBall
        rw [mem_closedBall_zero_iff, Real.norm_eq_abs, abs_div,
          abs_of_pos (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
        exact (div_le_one (by positivity)).mpr hx
      rw [h1]; ring
    exact tendsto_const_nhds.congr' (hev.mono fun n h => h.symm)

lemma lower_tendsto (K : ℝ) : Tendsto (fun n : ℕ => -(K / ((n : ℝ) + 1) ^ 2)) atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ => (1 / ((n : ℝ) + 1))) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have := (h.pow 2).const_mul K
  simp only [zero_pow two_ne_zero, mul_zero] at this
  simpa [div_eq_mul_inv, inv_pow] using this.neg

/-- (A2) transversally smeared ANEC -/
lemma smeared_anec {r : ℝ} {T : ℝ → ℝ → ℝ} {C : ℝ} (h : DSNEC r T C) {ψ : ℝ → ℝ}
    (hψ : IsTest ψ) (hψr : ∀ v, r ≤ |v| → ψ v = 0)
    (hi : Integrable (fun p : ℝ × ℝ => T p.1 p.2 * (ψ p.2) ^ 2)) :
    0 ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (ψ p.2) ^ 2 := by
  have hw : ∀ n : ℕ, -(C * dsQ 1 bump0 ψ / ((n : ℝ) + 1) ^ 2) ≤
      ∫ p : ℝ × ℝ, (T p.1 p.2 * (ψ p.2) ^ 2) * (bump0 (p.1 / ((n : ℝ) + 1))) ^ 2 := fun n => by
    have := window_bound h bump0_test hψ hψr (L := (n : ℝ) + 1) (by positivity)
    have e : C * dsQ 1 bump0 ψ / ((n : ℝ) + 1) ^ 2 = C / ((n : ℝ) + 1) ^ 2 * dsQ 1 bump0 ψ := by ring
    rw [e]; refine this.trans (le_of_eq (integral_congr_ae (Eventually.of_forall fun p => ?_)))
    simp only; ring
  exact le_of_tendsto_of_tendsto' (lower_tendsto _)
    (window_tendsto _ _ hi Prod.fst measurable_fst) hw


lemma cs_of_factor {φ f : ℝ → ℝ} (hφ : HasCompactSupport φ) (h : ∀ x, φ x = 0 → f x = 0) :
    HasCompactSupport f :=
  hφ.mono' fun x hx => subset_tsupport _ fun h0 => hx (h x h0)

lemma IsTest.sq_integrable {φ : ℝ → ℝ} (hφ : IsTest φ) : Integrable (fun x => (φ x) ^ 2) :=
  (hφ.1.continuous.pow 2).integrable_of_hasCompactSupport (cs_of_factor hφ.2 fun x h => by simp [h])

lemma IsTest.int_sq_nonneg {φ : ℝ → ℝ} : 0 ≤ ∫ x, (φ x) ^ 2 := integral_nonneg fun x => sq_nonneg _

/-- Poincaré inequality on an interval of half-width `ρ` -/
lemma poincare {φ : ℝ → ℝ} (hφ : IsTest φ) {ρ u₀ : ℝ} (hρ : 0 < ρ)
    (hs : ∀ u, ρ ≤ |u - u₀| → φ u = 0) :
    ∫ u, (φ u) ^ 2 ≤ 4 * ρ ^ 2 * ∫ u, (deriv φ u) ^ 2 := by
  set w : ℝ → ℝ := fun u => -(1 / (2 * ρ ^ 2)) * (u - u₀) with hw
  set F : ℝ → ℝ := fun u => w u * (φ u) ^ 2 with hF
  set F' : ℝ → ℝ := fun u => -(1 / (2 * ρ ^ 2)) * (φ u) ^ 2 + w u * (2 * φ u * deriv φ u) with hF'
  have hd1 : Differentiable ℝ φ := hφ.1.differentiable (by simp)
  have hderiv : ∀ u, HasDerivAt F (F' u) u := fun u => by
    have h1 : HasDerivAt w (-(1 / (2 * ρ ^ 2))) u := by
      have := ((hasDerivAt_id' u).sub_const u₀).const_mul (-(1 / (2 * ρ ^ 2)))
      convert this using 1; ring
    have h2 : HasDerivAt (fun x => (φ x) ^ 2) (2 * φ u * deriv φ u) u := by
      convert (hd1 u).hasDerivAt.pow 2 using 1; ring
    convert h1.mul h2 using 1
  have cφ := hφ.1.continuous
  have cφ1 := hφ.deriv.1.continuous
  have cw : Continuous w := by rw [hw]; fun_prop
  have iF : Integrable F := (cw.mul (cφ.pow 2)).integrable_of_hasCompactSupport
    (cs_of_factor hφ.2 fun x h => by simp [h])
  have iF' : Integrable F' := (((continuous_const.mul (cφ.pow 2))).add
    (cw.mul ((continuous_const.mul cφ).mul cφ1))).integrable_of_hasCompactSupport
    (cs_of_factor hφ.2 fun x h => by simp [h])
  have hzero : ∫ u, F' u = 0 := integral_eq_zero_of_hasDerivAt_of_integrable hderiv iF' iF
  have i2 := hφ.sq_integrable
  have i1 := hφ.deriv.sq_integrable
  have hpt : ∀ u, F' u + 1 / (4 * ρ ^ 2) * (φ u) ^ 2 ≤ (deriv φ u) ^ 2 := fun u => by
    by_cases h0 : φ u = 0
    · simp [hF', h0]; positivity
    · have hlt : |u - u₀| < ρ := lt_of_not_ge fun h => h0 (hs u h)
      have hsq : (u - u₀) ^ 2 ≤ ρ ^ 2 := by
        have := sq_abs (u - u₀); nlinarith [abs_nonneg (u - u₀)]
      simp only [hF', hw]
      have hρ2 : 0 < ρ ^ 2 := by positivity
      have key : 0 ≤ (deriv φ u - (-(1 / (2 * ρ ^ 2)) * (u - u₀)) * φ u) ^ 2
          + (φ u) ^ 2 * ((ρ ^ 2 - (u - u₀) ^ 2) / (4 * ρ ^ 4)) := by
        have : 0 ≤ (ρ ^ 2 - (u - u₀) ^ 2) / (4 * ρ ^ 4) := by
          apply div_nonneg <;> nlinarith
        positivity
      have expand : (deriv φ u) ^ 2 - ((-(1 / (2 * ρ ^ 2)) * (φ u) ^ 2
          + (-(1 / (2 * ρ ^ 2)) * (u - u₀)) * (2 * φ u * deriv φ u)) + 1 / (4 * ρ ^ 2) * (φ u) ^ 2)
          = (deriv φ u - (-(1 / (2 * ρ ^ 2)) * (u - u₀)) * φ u) ^ 2
          + (φ u) ^ 2 * ((ρ ^ 2 - (u - u₀) ^ 2) / (4 * ρ ^ 4)) := by
        field_simp; ring
      linarith
  have hmono := integral_mono (f := fun u => F' u + 1 / (4 * ρ ^ 2) * (φ u) ^ 2)
    (iF'.add (i2.const_mul (1 / (4 * ρ ^ 2)))) i1 hpt
  rw [integral_add iF' (i2.const_mul _), hzero, zero_add, integral_const_mul] at hmono
  have hρ2 : 0 < 4 * ρ ^ 2 := by positivity
  have := mul_le_mul_of_nonneg_left hmono hρ2.le
  rwa [← mul_assoc, mul_one_div_cancel hρ2.ne', one_mul] at this

/-- integration by parts: `∫ φ'² = -∫ φ φ''` -/
lemma ibp {φ : ℝ → ℝ} (hφ : IsTest φ) :
    ∫ u, (deriv φ u) ^ 2 = -∫ u, φ u * deriv (deriv φ) u := by
  have hd1 : Differentiable ℝ φ := hφ.1.differentiable (by simp)
  have hd2 : Differentiable ℝ (deriv φ) := hφ.deriv.1.differentiable (by simp)
  have cφ := hφ.1.continuous; have cφ1 := hφ.deriv.1.continuous
  have cφ2 := hφ.deriv.deriv.1.continuous
  have hderiv : ∀ u, HasDerivAt (fun u => φ u * deriv φ u)
      ((deriv φ u) ^ 2 + φ u * deriv (deriv φ) u) u := fun u => by
    convert (hd1 u).hasDerivAt.mul (hd2 u).hasDerivAt using 1; ring
  have i1 := hφ.deriv.sq_integrable
  have i3 : Integrable (fun u => φ u * deriv (deriv φ) u) :=
    (cφ.mul cφ2).integrable_of_hasCompactSupport (cs_of_factor hφ.2 fun x h => by simp [h])
  have iF : Integrable (fun u => φ u * deriv φ u) :=
    (cφ.mul cφ1).integrable_of_hasCompactSupport (cs_of_factor hφ.2 fun x h => by simp [h])
  have h0 := integral_eq_zero_of_hasDerivAt_of_integrable hderiv (i1.add i3) iF
  rw [integral_add i1 i3] at h0
  linarith

/-- second-order Poincaré: `∫ φ''² ≥ (1/(4ρ²)) ∫ φ'²` -/
lemma poincare2 {φ : ℝ → ℝ} (hφ : IsTest φ) {ρ u₀ : ℝ} (hρ : 0 < ρ)
    (hs : ∀ u, ρ ≤ |u - u₀| → φ u = 0) :
    1 / (4 * ρ ^ 2) * ∫ u, (deriv φ u) ^ 2 ≤ ∫ u, (deriv (deriv φ) u) ^ 2 := by
  set σ : ℝ := 1 / (4 * ρ ^ 2) with hσ
  have hσp : 0 < σ := by positivity
  have hP := poincare hφ hρ hs
  have hI := ibp hφ
  have cφ := hφ.1.continuous; have cφ2 := hφ.deriv.deriv.1.continuous
  have i2 := hφ.sq_integrable
  have i3 : Integrable (fun u => φ u * deriv (deriv φ) u) :=
    (cφ.mul cφ2).integrable_of_hasCompactSupport (cs_of_factor hφ.2 fun x h => by simp [h])
  have i4 := hφ.deriv.deriv.sq_integrable
  have hpt : ∀ u, -(2 * σ) * (φ u * deriv (deriv φ) u) - σ ^ 2 * (φ u) ^ 2 ≤ (deriv (deriv φ) u) ^ 2 :=
    fun u => by nlinarith [sq_nonneg (deriv (deriv φ) u + σ * φ u)]
  have hm := integral_mono (f := fun u => -(2 * σ) * (φ u * deriv (deriv φ) u) - σ ^ 2 * (φ u) ^ 2)
    ((i3.const_mul _).sub (i2.const_mul _)) i4 hpt
  rw [integral_sub (i3.const_mul _) (i2.const_mul _), integral_const_mul, integral_const_mul] at hm
  have hA : ∫ u, (φ u) ^ 2 ≤ (∫ u, (deriv φ u) ^ 2) / σ := by
    rw [hσ, div_div_eq_mul_div, div_one]; linarith
  have hA' : σ ^ 2 * ∫ u, (φ u) ^ 2 ≤ σ * ∫ u, (deriv φ u) ^ 2 := by
    have := mul_le_mul_of_nonneg_left hA (sq_nonneg σ)
    rwa [show σ ^ 2 * ((∫ u, (deriv φ u) ^ 2) / σ) = σ * ∫ u, (deriv φ u) ^ 2 by
      field_simp] at this
  nlinarith


/-- (C1) -/
lemma snec_local (τ : ℝ → ℝ) (m C ρ u₀ : ℝ) (hτ : Continuous τ) (hm : 0 ≤ m) (hlow : ∀ u, -m ≤ τ u)
    (hC : 4 * m * ρ ^ 2 ≤ C) (φ : ℝ → ℝ) (hφ : IsTest φ) (hs : ∀ u, ρ ≤ |u - u₀| → φ u = 0) :
    -(C * ∫ u, (deriv φ u) ^ 2) ≤ ∫ u, τ u * (φ u) ^ 2 := by
  rcases le_or_gt ρ 0 with hρ | hρ
  · have h0 : φ = 0 := funext fun u => hs u (hρ.trans (abs_nonneg _))
    subst h0; simp
  have i2 := hφ.sq_integrable
  have iτ : Integrable (fun u => τ u * (φ u) ^ 2) :=
    (hτ.mul (hφ.1.continuous.pow 2)).integrable_of_hasCompactSupport
      (cs_of_factor hφ.2 fun x h => by simp [h])
  have hmono := integral_mono (f := fun u => -m * (φ u) ^ 2) (i2.const_mul _) iτ
    (fun u => mul_le_mul_of_nonneg_right (hlow u) (sq_nonneg _))
  rw [integral_const_mul] at hmono
  have hP := poincare hφ hρ hs
  have hA' : 0 ≤ ∫ u, (deriv φ u) ^ 2 := integral_nonneg fun u => sq_nonneg _
  nlinarith

lemma dsQ_lower {φ ψ : ℝ → ℝ} (hφ : IsTest φ) (hψ : IsTest ψ) {ρu ρv u₀ v₀ a : ℝ}
    (hu : 0 < ρu) (hv : 0 < ρv) (ha : 0 < a)
    (hsφ : ∀ u, ρu ≤ |u - u₀| → φ u = 0) (hsψ : ∀ v, ρv ≤ |v - v₀| → ψ v = 0) :
    (∫ u, (φ u) ^ 2) * (∫ v, (ψ v) ^ 2) / (16 * ρu ^ 3 * ρv) ≤ dsQ a φ ψ := by
  set A := ∫ u, (φ u) ^ 2; set A1 := ∫ u, (deriv φ u) ^ 2; set A2 := ∫ u, (deriv (deriv φ) u) ^ 2
  set B := ∫ v, (ψ v) ^ 2; set B1 := ∫ v, (deriv ψ v) ^ 2; set B2 := ∫ v, (deriv (deriv ψ) v) ^ 2
  have hA : 0 ≤ A := integral_nonneg fun u => sq_nonneg _
  have hB : 0 ≤ B := integral_nonneg fun u => sq_nonneg _
  have hB2 : 0 ≤ B2 := integral_nonneg fun u => sq_nonneg _
  have pA : A ≤ 4 * ρu ^ 2 * A1 := poincare hφ hu hsφ
  have pB : B ≤ 4 * ρv ^ 2 * B1 := poincare hψ hv hsψ
  have pA2 : 1 / (4 * ρu ^ 2) * A1 ≤ A2 := poincare2 hφ hu hsφ
  have hdef : dsQ a φ ψ = a ^ 3 * (A * B2) + 6 * a * (A1 * B1) + a⁻¹ * (A2 * B) := rfl
  have t1 : 0 ≤ a ^ 3 * (A * B2) := by positivity
  have hA1 : A / (4 * ρu ^ 2) ≤ A1 := by rw [div_le_iff₀ (by positivity)]; linarith
  have hB1 : B / (4 * ρv ^ 2) ≤ B1 := by rw [div_le_iff₀ (by positivity)]; linarith
  have hA2 : A / (16 * ρu ^ 4) ≤ A2 := by
    have : A / (16 * ρu ^ 4) = 1 / (4 * ρu ^ 2) * (A / (4 * ρu ^ 2)) := by field_simp; ring
    rw [this]; exact (mul_le_mul_of_nonneg_left hA1 (by positivity)).trans pA2
  have t2 : 6 * a * ((A / (4 * ρu ^ 2)) * (B / (4 * ρv ^ 2))) ≤ 6 * a * (A1 * B1) :=
    mul_le_mul_of_nonneg_left (mul_le_mul hA1 hB1 (by positivity) ((div_nonneg hA (by positivity)).trans hA1))
      (by positivity)
  have t3 : a⁻¹ * ((A / (16 * ρu ^ 4)) * B) ≤ a⁻¹ * (A2 * B) :=
    mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hA2 hB) (by positivity)
  have key : A * B / (16 * ρu ^ 3 * ρv) ≤
      6 * a * ((A / (4 * ρu ^ 2)) * (B / (4 * ρv ^ 2))) + a⁻¹ * ((A / (16 * ρu ^ 4)) * B) := by
    have hX : 0 ≤ A * B := mul_nonneg hA hB
    have e : 6 * a * ((A / (4 * ρu ^ 2)) * (B / (4 * ρv ^ 2))) + a⁻¹ * ((A / (16 * ρu ^ 4)) * B)
        = A * B * ((6 * a ^ 2 * ρu ^ 2 + ρv ^ 2) / (16 * a * ρu ^ 4 * ρv ^ 2)) := by
      field_simp; ring
    have e2 : A * B / (16 * ρu ^ 3 * ρv) = A * B * (a * ρu * ρv / (16 * a * ρu ^ 4 * ρv ^ 2)) := by
      field_simp
    rw [e, e2]
    apply mul_le_mul_of_nonneg_left _ hX
    apply div_le_div_of_nonneg_right _ (by positivity)
    nlinarith [sq_nonneg (a * ρu - ρv), mul_pos ha hu, mul_pos (mul_pos ha hu) hv]
  rw [hdef]; linarith

/-- (C2) -/
lemma dsnec_local (T : ℝ → ℝ → ℝ) (m C ρu ρv u₀ v₀ : ℝ) (hT : Continuous (fun p : ℝ × ℝ => T p.1 p.2))
    (hm : 0 ≤ m) (hlow : ∀ u v, -m ≤ T u v) (hu : 0 < ρu) (hv : 0 < ρv) (hC : 16 * m * ρu ^ 3 * ρv ≤ C)
    (φ ψ : ℝ → ℝ) (hφ : IsTest φ) (hψ : IsTest ψ)
    (hsφ : ∀ u, ρu ≤ |u - u₀| → φ u = 0) (hsψ : ∀ v, ρv ≤ |v - v₀| → ψ v = 0) (a : ℝ) (ha : 0 < a) :
    -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2 := by
  have hcs : HasCompactSupport (fun p : ℝ × ℝ => T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) := by
    refine HasCompactSupport.intro ((isCompact_closedBall u₀ ρu).prod (isCompact_closedBall v₀ ρv))
      fun p hp => ?_
    rw [Set.mem_prod, not_and_or] at hp
    rcases hp with h | h
    · rw [Metric.mem_closedBall, Real.dist_eq, not_le] at h; simp [hsφ p.1 h.le]
    · rw [Metric.mem_closedBall, Real.dist_eq, not_le] at h; simp [hsψ p.2 h.le]
  have hcont : Continuous (fun p : ℝ × ℝ => T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) :=
    (hT.mul ((hφ.1.continuous.comp continuous_fst).pow 2)).mul ((hψ.1.continuous.comp continuous_snd).pow 2)
  have iT : Integrable (fun p : ℝ × ℝ => T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) (volume : Measure (ℝ × ℝ)) :=
    hcont.integrable_of_hasCompactSupport hcs
  have iP : Integrable (fun p : ℝ × ℝ => (-m * (φ p.1) ^ 2) * (ψ p.2) ^ 2) :=
    (hφ.sq_integrable.const_mul _).mul_prod hψ.sq_integrable
  have hmono := integral_mono iP iT fun p => by
    have := hlow p.1 p.2
    have h1 : 0 ≤ (φ p.1) ^ 2 * (ψ p.2) ^ 2 := by positivity
    nlinarith
  have hprod : ∫ p : ℝ × ℝ, (-m * (φ p.1) ^ 2) * (ψ p.2) ^ 2
      = -m * (∫ u, (φ u) ^ 2) * ∫ v, (ψ v) ^ 2 := by
    rw [Measure.volume_eq_prod, integral_prod_mul (fun u => -m * (φ u) ^ 2) (fun v => (ψ v) ^ 2),
      integral_const_mul]
  rw [hprod] at hmono
  have hd := dsQ_lower hφ hψ hu hv ha hsφ hsψ
  have hA : 0 ≤ ∫ u, (φ u) ^ 2 := integral_nonneg fun u => sq_nonneg _
  have hB : 0 ≤ ∫ v, (ψ v) ^ 2 := integral_nonneg fun u => sq_nonneg _
  have hpos : 0 < 16 * ρu ^ 3 * ρv := by positivity
  have h2 : m * ((∫ u, (φ u) ^ 2) * ∫ v, (ψ v) ^ 2) ≤ C * dsQ a φ ψ := by
    have h3 : (∫ u, (φ u) ^ 2) * (∫ v, (ψ v) ^ 2) ≤ 16 * ρu ^ 3 * ρv * dsQ a φ ψ := by
      rwa [div_le_iff₀ hpos, mul_comm (dsQ a φ ψ)] at hd
    have h4 : 0 ≤ dsQ a φ ψ := (div_nonneg (mul_nonneg hA hB) hpos.le).trans hd
    calc m * ((∫ u, (φ u) ^ 2) * ∫ v, (ψ v) ^ 2) ≤ m * (16 * ρu ^ 3 * ρv * dsQ a φ ψ) :=
          mul_le_mul_of_nonneg_left h3 hm
      _ = (16 * m * ρu ^ 3 * ρv) * dsQ a φ ψ := by ring
      _ ≤ C * dsQ a φ ψ := mul_le_mul_of_nonneg_right hC h4
  linarith


/-- a transverse bump of outer radius `r` -/
def bumpR {r : ℝ} (hr : 0 < r) : ContDiffBump (0 : ℝ) := ⟨r / 2, r, by positivity, by linarith⟩

lemma bumpR_test {r : ℝ} (hr : 0 < r) : IsTest (bumpR hr : ℝ → ℝ) :=
  ⟨(bumpR hr).contDiff, (bumpR hr).hasCompactSupport⟩

lemma bumpR_zero {r : ℝ} (hr : 0 < r) {s : ℝ} (hs : r ≤ s) : ∀ v, s ≤ |v| → (bumpR hr : ℝ → ℝ) v = 0 :=
  fun v hv => (bumpR hr).zero_of_le_dist (by rw [Real.dist_eq, sub_zero]; exact hs.trans hv)

lemma bumpR_int_pos {r : ℝ} (hr : 0 < r) : 0 < ∫ v, ((bumpR hr : ℝ → ℝ) v) ^ 2 := by
  have h1 : (bumpR hr : ℝ → ℝ) 0 = 1 := (bumpR hr).one_of_mem_closedBall (Metric.mem_closedBall_self (by
    show (0 : ℝ) ≤ r / 2; positivity))
  exact Continuous.integral_pos_of_hasCompactSupport_nonneg_nonzero (x := 0)
    ((bumpR hr).continuous.pow 2) (cs_of_factor (bumpR hr).hasCompactSupport fun x h => by simp [h])
    (fun x => sq_nonneg _) (by simp [h1])

/-- (B) -/
lemma not_dsnec_profile (r : ℝ) (τ : ℝ → ℝ) (C : ℝ) (hr : 0 < r) (hτ : Integrable τ)
    (hneg : (∫ u, τ u) < 0) : ¬ DSNEC r (fun u _ => τ u) C := by
  intro h
  set ψ : ℝ → ℝ := (bumpR hr : ℝ → ℝ)
  have hi : Integrable (fun p : ℝ × ℝ => τ p.1 * (ψ p.2) ^ 2) := by
    have := hτ.mul_prod (bumpR_test hr).sq_integrable
    rwa [← Measure.volume_eq_prod] at this
  have h0 := smeared_anec h (bumpR_test hr) (bumpR_zero hr le_rfl) hi
  have e : ∫ p : ℝ × ℝ, τ p.1 * (ψ p.2) ^ 2 = (∫ u, τ u) * ∫ v, (ψ v) ^ 2 := by
    rw [Measure.volume_eq_prod, integral_prod_mul τ (fun v => (ψ v) ^ 2)]
  rw [e] at h0
  linarith [mul_neg_of_neg_of_pos hneg (bumpR_int_pos hr)]

/-- (B') -/
lemma cosh_profile_facts (h : ℝ) (hh : 0 < h) : Integrable (coshProfile h) ∧ (∫ u, coshProfile h u) < 0 ∧
    ∀ u, -(2 * h ^ 2) ≤ coshProfile h u := by
  have hq : ∀ u : ℝ, 1 ≤ 1 + (h * u) ^ 2 := fun u => by nlinarith [sq_nonneg (h * u)]
  have cont : Continuous (fun u => 2 * h ^ 2 / (1 + (h * u) ^ 2) ^ 2) := by
    apply Continuous.div continuous_const (by fun_prop)
    intro u; have := hq u; positivity
  have hg : Integrable (fun u : ℝ => 2 * h ^ 2 * (1 + (h * u) ^ 2)⁻¹) :=
    (integrable_inv_one_add_sq.comp_mul_left' hh.ne').const_mul _
  have hpos : Integrable (fun u => 2 * h ^ 2 / (1 + (h * u) ^ 2) ^ 2) := by
    refine hg.mono' cont.aestronglyMeasurable (Eventually.of_forall fun u => ?_)
    have h1 := hq u
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity), div_eq_mul_inv]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply inv_anti₀ (by positivity); nlinarith
  have e : coshProfile h = fun u => -(2 * h ^ 2 / (1 + (h * u) ^ 2) ^ 2) := by
    funext u; unfold coshProfile; rw [neg_div]
  refine ⟨e ▸ hpos.neg, ?_, ?_⟩
  · rw [e, integral_neg, neg_lt_zero, integral_pos_iff_support_of_nonneg (fun u => by
      have := hq u; positivity) hpos]
    have : Function.support (fun u => 2 * h ^ 2 / (1 + (h * u) ^ 2) ^ 2) = Set.univ :=
      Set.eq_univ_of_forall fun u => by
        have := hq u; simp only [Function.mem_support]; positivity
    rw [this, Real.volume_univ]; exact ENNReal.zero_lt_top
  · intro u; rw [e, neg_le_neg_iff]
    have := hq u
    exact div_le_self (by positivity) (by nlinarith)

/-- (A3) -/
lemma anec_central (r : ℝ) (T : ℝ → ℝ → ℝ) (C : ℝ) (hr : 0 < r) (h : DSNEC r T C)
    (hT : Continuous (fun p : ℝ × ℝ => T p.1 p.2))
    (hG : ∃ G : ℝ → ℝ, Integrable G ∧ ∀ u v, |v| < r → |T u v| ≤ G u) :
    0 ≤ ∫ u, T u 0 := by
  obtain ⟨G, hGi, hGb⟩ := hG
  by_contra hneg; push_neg at hneg
  set I : ℝ → ℝ := fun v => ∫ u, T u v with hI
  have hcu : ∀ v, Continuous (fun u => T u v) := fun v => hT.comp (continuous_id.prodMk continuous_const)
  have hcv : ∀ u, Continuous (fun v => T u v) := fun u => hT.comp (continuous_const.prodMk continuous_id)
  have hball : ∀ᶠ v in 𝓝 (0 : ℝ), |v| < r := by
    filter_upwards [Metric.ball_mem_nhds (0 : ℝ) hr] with v hv
    rwa [Metric.mem_ball, Real.dist_eq, sub_zero] at hv
  have hcont : ContinuousAt I 0 :=
    continuousAt_of_dominated (Eventually.of_forall fun v => (hcu v).aestronglyMeasurable)
      (hball.mono fun v hv => Eventually.of_forall fun u => by rw [Real.norm_eq_abs]; exact hGb u v hv)
      hGi (Eventually.of_forall fun u => (hcv u).continuousAt)
  have hev : ∀ᶠ v in 𝓝 (0 : ℝ), I v < I 0 / 2 :=
    hcont.eventually (gt_mem_nhds (by linarith : I 0 < I 0 / 2))
  obtain ⟨δ, hδ, hδb⟩ := Metric.eventually_nhds_iff.mp hev
  set d := min δ r with hd
  have hd0 : 0 < d := lt_min hδ hr
  set ψ : ℝ → ℝ := (bumpR hd0 : ℝ → ℝ) with hψ
  have hψt := bumpR_test hd0
  have hψd : ∀ v, d ≤ |v| → ψ v = 0 := bumpR_zero hd0 le_rfl
  have hψr : ∀ v, r ≤ |v| → ψ v = 0 := bumpR_zero hd0 (min_le_right _ _)
  have hbound : Integrable (fun p : ℝ × ℝ => G p.1 * (ψ p.2) ^ 2) := by
    have := hGi.mul_prod hψt.sq_integrable; rwa [← Measure.volume_eq_prod] at this
  have hi : Integrable (fun p : ℝ × ℝ => T p.1 p.2 * (ψ p.2) ^ 2) := by
    refine hbound.mono' (hT.mul ((hψt.1.continuous.comp continuous_snd).pow 2)).aestronglyMeasurable
      (Eventually.of_forall fun p => ?_)
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (sq_nonneg (ψ p.2))]
    by_cases hp : |p.2| < r
    · exact mul_le_mul_of_nonneg_right (hGb p.1 p.2 hp) (sq_nonneg _)
    · simp [hψr p.2 (not_lt.mp hp)]
  have h0 := smeared_anec h hψt hψr hi
  have e1 : ∫ p : ℝ × ℝ, T p.1 p.2 * (ψ p.2) ^ 2 = ∫ v, I v * (ψ v) ^ 2 := by
    rw [Measure.volume_eq_prod, integral_prod_symm _ (by rwa [← Measure.volume_eq_prod])]
    refine integral_congr_ae (Eventually.of_forall fun v => ?_)
    simp only [hI]; rw [integral_mul_const]
  have iI : Integrable (fun v => I v * (ψ v) ^ 2) := by
    have := (show Integrable (fun p : ℝ × ℝ => T p.1 p.2 * (ψ p.2) ^ 2) (volume.prod volume) by
      rwa [← Measure.volume_eq_prod]).integral_prod_right
    refine this.congr (Eventually.of_forall fun v => ?_)
    simp only [hI]; rw [integral_mul_const]
  have hmono := integral_mono iI (hψt.sq_integrable.const_mul (I 0 / 2)) fun v => by
    by_cases hv : |v| < d
    · show I v * (ψ v) ^ 2 ≤ I 0 / 2 * (ψ v) ^ 2
      have : I v < I 0 / 2 := hδb (by
        rw [Real.dist_eq, sub_zero]; exact lt_of_lt_of_le hv (min_le_left _ _))
      exact mul_le_mul_of_nonneg_right this.le (sq_nonneg _)
    · show I v * (ψ v) ^ 2 ≤ I 0 / 2 * (ψ v) ^ 2
      rw [hψd v (not_lt.mp hv)]; simp
  rw [integral_const_mul] at hmono
  have hpos := bumpR_int_pos hd0
  rw [e1] at h0
  have : I 0 / 2 * ∫ v, (ψ v) ^ 2 < 0 := mul_neg_of_neg_of_pos (by linarith) hpos
  linarith

theorem null_qei_implies_anec_4d :
    -- (A) the global double-smeared inequality implies ANEC
    (∀ (r : ℝ) (T : ℝ → ℝ → ℝ) (C : ℝ), 0 < r → DSNEC r T C →
      -- (A1) window bound, decaying like `L⁻²`
      (∀ F ψ : ℝ → ℝ, IsTest F → IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) → ∀ L : ℝ, 0 < L →
        -(C / L ^ 2 * dsQ 1 F ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (F (p.1 / L)) ^ 2 * (ψ p.2) ^ 2) ∧
      -- (A2) transversally smeared ANEC
      (∀ ψ : ℝ → ℝ, IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) →
        Integrable (fun p : ℝ × ℝ => T p.1 p.2 * (ψ p.2) ^ 2) →
        0 ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (ψ p.2) ^ 2) ∧
      -- (A3) ANEC on the central geodesic `v = 0`
      (Continuous (fun p : ℝ × ℝ => T p.1 p.2) →
        (∃ G : ℝ → ℝ, Integrable G ∧ ∀ u v, |v| < r → |T u v| ≤ G u) →
        0 ≤ ∫ u, T u 0)) ∧
    -- (B) it fails, for every constant, on any tube of geodesics sharing a profile of negative total
    (∀ (r : ℝ) (τ : ℝ → ℝ) (C : ℝ), 0 < r → Integrable τ → (∫ u, τ u) < 0 →
      ¬ DSNEC r (fun u _ => τ u) C) ∧
    -- (B') the cosh profile is such a profile, and is bounded below by `-2h²`
    (∀ h : ℝ, 0 < h → Integrable (coshProfile h) ∧ (∫ u, coshProfile h u) < 0 ∧
      ∀ u, -(2 * h ^ 2) ≤ coshProfile h u) ∧
    -- (C1) scale-restricted line inequality (SNEC form) is automatic for null energy bounded below
    (∀ (τ : ℝ → ℝ) (m C ρ u₀ : ℝ), Continuous τ → 0 ≤ m → (∀ u, -m ≤ τ u) → 4 * m * ρ ^ 2 ≤ C →
      ∀ φ : ℝ → ℝ, IsTest φ → (∀ u, ρ ≤ |u - u₀| → φ u = 0) →
        -(C * ∫ u, (deriv φ u) ^ 2) ≤ ∫ u, τ u * (φ u) ^ 2) ∧
    -- (C2) scale-restricted double-smeared inequality is automatic for null energy bounded below
    (∀ (T : ℝ → ℝ → ℝ) (m C ρu ρv u₀ v₀ : ℝ), Continuous (fun p : ℝ × ℝ => T p.1 p.2) →
      0 ≤ m → (∀ u v, -m ≤ T u v) → 0 < ρu → 0 < ρv → 16 * m * ρu ^ 3 * ρv ≤ C →
      ∀ φ ψ : ℝ → ℝ, IsTest φ → IsTest ψ →
        (∀ u, ρu ≤ |u - u₀| → φ u = 0) → (∀ v, ρv ≤ |v - v₀| → ψ v = 0) →
        ∀ a : ℝ, 0 < a →
          -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) := by
  refine ⟨fun r T C hr h => ⟨fun F ψ hF hψ hψr L hL => window_bound h hF hψ hψr hL,
      fun ψ hψ hψr hi => smeared_anec h hψ hψr hi, fun hT hG => anec_central r T C hr h hT hG⟩,
    fun r τ C hr hτ hneg => not_dsnec_profile r τ C hr hτ hneg, fun h hh => cosh_profile_facts h hh,
    fun τ m C ρ u₀ hτ hm hlow hC φ hφ hs => snec_local τ m C ρ u₀ hτ hm hlow hC φ hφ hs,
    fun T m C ρu ρv u₀ v₀ hT hm hlow hu hv hC φ ψ hφ hψ hsφ hsψ a ha =>
      dsnec_local T m C ρu ρv u₀ v₀ hT hm hlow hu hv hC φ ψ hφ hψ hsφ hsψ a ha⟩

end NullQEI4d
```


## 6. Task #80: chart link closed formally (slug `qei-cosh-chart-link`) — FORMALLY PROVED
Challenge.lean = lines 1–222 of the locked Challenge of `anec-master-conjecture` (the Master prelude, verbatim, namespace `MasterConjecture`) followed by exactly this text (lean_check scratch `src/Scratch_r2_qei_cosh_chart_link.lean`: 0 errors, 1 sorry = root). Audited SOUND by RefB (#263). Locked: Challenge sha256 3a49a8aa…c297f. Root `MasterConjecture.qei_cosh_chart_link`: `proof_submit_lemma` accepted, stage proved, axioms `[propext, Classical.choice, Quot.sound]`; proof_verify plain id 29: **status `accepted`, exit_code 0, kernels `[nanoda, lean-default]`**. Solution src/Main.lean (2154 lines, sha256 3d4165cc…9e07f) = anec-master-conjecture src/Main.lean lines 1–1619 (its verified proofs, unchanged) + the definitions below + the analytic lemmas of `null-qei-implies-anec-4d` (§Appendix, unchanged) + `gamV_eq`, `profile_le`, `gamV_facts` (translation via the capstone's `geodesic_curve`, `null_curve`, `along_stress_curve`, `achronal_conf` with η + v), `snecloc_of_onshell` (Poincaré + on-shell R_kk = S_kk). Scratch check before lock: 0 errors, 0 sorry.
```lean
/-! ### Rung M6 (lane QEI): scale-restricted null quantum energy inequalities and the cosh tube -/

/-- Smooth, compactly supported real test function on the line. -/
def IsTest (φ : ℝ → ℝ) : Prop := ContDiff ℝ ∞ φ ∧ HasCompactSupport φ

/-- Quadratic form of the d = 4 double-smeared null-energy bound on a product window
`φ(u) ψ(v)` with boost parameter `a = e^{2η} > 0` (Fliss–Freivogel–Kontou, arXiv:2111.05772,
eq. (119), position space, up to the constant): `a³ ‖φ‖² ‖ψ''‖² + 6 a ‖φ'‖² ‖ψ'‖² + a⁻¹ ‖φ''‖² ‖ψ‖²`. -/
def dsQ (a : ℝ) (φ ψ : ℝ → ℝ) : ℝ :=
  a ^ 3 * ((∫ u, (φ u) ^ 2) * ∫ v, (deriv (deriv ψ) v) ^ 2)
    + 6 * a * ((∫ u, (deriv φ u) ^ 2) * ∫ v, (deriv ψ v) ^ 2)
    + a⁻¹ * ((∫ u, (deriv (deriv φ) u) ^ 2) * ∫ v, (ψ v) ^ 2)

/-- Global (all window sizes, all boosts) double-smeared null energy condition with constant `C`
for a null energy `T u v` (`u` affine along each geodesic, `v` labels the geodesics) on `|v| < r`. -/
def DSNEC (r : ℝ) (T : ℝ → ℝ → ℝ) (C : ℝ) : Prop :=
  ∀ φ ψ : ℝ → ℝ, IsTest φ → IsTest ψ → (∀ v, r ≤ |v| → ψ v = 0) → ∀ a : ℝ, 0 < a →
    -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ, T p.1 p.2 * (φ p.1) ^ 2 * (ψ p.2) ^ 2

/-- Scale-restricted smeared null energy condition (SNEC form) along `Γ` with constant `C` and
scale bound `κ`: for every window `φ` supported in an affine interval `|l - u₀| < ρ` on which the
null curvature obeys `|R_ab k^a k^b| ≤ M` with `M ρ² ≤ κ` (window small compared with the local
curvature scale, a reparametrisation-invariant condition),
`∫ S_ab k^a k^b φ² dl ≥ -C ∫ φ'² dl`. -/
def SNECloc (C κ : ℝ) (g : Metric) (S : Stress) (Γ : ℝ → Pt) : Prop :=
  ∀ (M ρ u₀ : ℝ) (φ : ℝ → ℝ), 0 < ρ → (∀ l, |l - u₀| < ρ → |along (Ric g) Γ l| ≤ M) →
    M * ρ ^ 2 ≤ κ → IsTest φ → (∀ l, ρ ≤ |l - u₀| → φ l = 0) →
    -(C * ∫ l, (deriv φ l) ^ 2) ≤ ∫ l, along S Γ l * (φ l) ^ 2

/-- Matter law of rung M6, scale-restricted form: smooth symmetric conserved stress tensors that
obey `SNECloc C κ` along every affinely complete null geodesic. -/
def T_QEIloc (C κ : ℝ) : MatterLaw := fun g =>
  {S | IsStressTensor g S ∧ ∀ Γ : ℝ → Pt, IsCompleteGeodesic g Γ → IsNull g Γ → SNECloc C κ g S Γ}

/-- The null geodesic `gamC α` of the cosh bounce translated by `v` in the `x`-direction. -/
def gamV (α v : ℝ) : ℝ → Pt := fun l => gamC α l + ![0, v, 0, 0]

/-- **Rung M6 (scale-restricted null QEIs) is false; the chart link of the cosh tube.**
`S` below is the cosh bounce's stress tensor `T^rad + T^Q` (`α > 0`, `β = 2α`, `ρr = 3/(4α)`,
`a = cosh (h t)`, `h = 1/√(2α)`).
(1) For every `v`, the translate `gamV α v` of `gamC α` is an affinely parametrised complete null
geodesic, achronal, with `S_kk = -2h²/(1+h²l²)²` along it, integrable, and ANEC integral `-π h`.
(2) On the tube `{gamV α v}`, in the chart `(u, v) ↦ gamV α v u`: `|S_kk| ≤ 2h²`, with equality at
the bounce; `S_kk` is jointly continuous; the line inequality `∫ S_kk φ² ≥ -C ∫ φ'²` holds on every
window of half-width `ρ` with `8h²ρ² ≤ C`; the double-smeared inequality holds with constant `C` on
every box `ρu × ρv` with `32 h² ρu³ ρv ≤ C`, for every boost; and the global double-smeared null
energy condition fails on every tube `|v| < r`, for every constant.
(3) If `4κ ≤ C`, every smooth symmetric conserved stress tensor solving the Einstein equation lies in
`T_QEIloc C κ`; hence `MC[T_QEIloc C κ, A_true]` is false. -/
theorem qei_cosh_chart_link :
    -- (1) the translated geodesics
    (∀ α : ℝ, 0 < α → ∀ v : ℝ,
      IsCompleteGeodesic (frw (aC α)) (gamV α v) ∧ IsNull (frw (aC α)) (gamV α v) ∧
      Achronal (frw (aC α)) (gamV α v) ∧
      (∀ l : ℝ, along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) l =
        -2 * hC α ^ 2 / (1 + (hC α * l) ^ 2) ^ 2) ∧
      Integrable (along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v)) ∧
      anec (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) = -π * hC α) ∧
    -- (2) the tube
    (∀ α : ℝ, 0 < α →
      (∀ u v : ℝ, |along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u| ≤ 2 * hC α ^ 2) ∧
      along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α 0) 0 = -(2 * hC α ^ 2) ∧
      Continuous (fun p : ℝ × ℝ => along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α p.2) p.1) ∧
      (∀ (v C ρ u₀ : ℝ) (φ : ℝ → ℝ), 8 * hC α ^ 2 * ρ ^ 2 ≤ C → IsTest φ →
        (∀ u, ρ ≤ |u - u₀| → φ u = 0) →
        -(C * ∫ u, (deriv φ u) ^ 2) ≤
          ∫ u, along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u * (φ u) ^ 2) ∧
      (∀ (C ρu ρv u₀ v₀ : ℝ) (φ ψ : ℝ → ℝ), 0 < ρu → 0 < ρv → 32 * hC α ^ 2 * ρu ^ 3 * ρv ≤ C →
        IsTest φ → IsTest ψ → (∀ u, ρu ≤ |u - u₀| → φ u = 0) → (∀ v, ρv ≤ |v - v₀| → ψ v = 0) →
        ∀ a : ℝ, 0 < a →
          -(C * dsQ a φ ψ) ≤ ∫ p : ℝ × ℝ,
            along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α p.2) p.1 * (φ p.1) ^ 2 * (ψ p.2) ^ 2) ∧
      (∀ r C : ℝ, 0 < r →
        ¬ DSNEC r (fun u v => along (stress α (2 * α) (3 / (4 * α)) (aC α)) (gamV α v) u) C)) ∧
    -- (3) rung M6, scale-restricted form
    (∀ C κ : ℝ, 4 * κ ≤ C →
      (∀ (g : Metric) (S : Stress), IsStressTensor g S → FieldEq g S → S ∈ T_QEIloc C κ g) ∧
      ¬ MC (T_QEIloc C κ) A_true) := by
  sorry

end MasterConjecture
```
Plain-English reading. S = the cosh bounce's T^rad + T^Q (α > 0, β = 2α, ρr = 3/(4α), h = 1/√(2α)). (1) Every x-translate gamV α v of the round-1 geodesic is a complete affinely parametrised null geodesic of frw(aC α), achronal (capstone predicate), with S_kk = −2h²/(1+h²l²)² along it, integrable, ANEC integral −πh: this replaces the INFERENCE of §2 (last item). (2) In the chart (u,v) ↦ gamV α v u: |S_kk| ≤ 2h² with equality at the bounce (so m = sup|S_kk| = 2h²); S_kk is jointly continuous; the line inequality holds on windows with 8h²ρ² ≤ C (kernel C1 with m = 2h²); the double-smeared inequality holds on boxes with 32h²ρu³ρv ≤ C for every boost (kernel C2); the global DSNEC fails on every tube for every C (kernel B). (3) T_QEIloc C κ: stress tensors obeying, along every complete null geodesic, ∫S_kk φ² ≥ −C∫φ′² for windows of half-width ρ on which |R_kk| ≤ M with Mρ² ≤ κ (reparametrisation invariant: under l → λl, M → M/λ², ρ → λρ). If 4κ ≤ C every smooth symmetric conserved on-shell S belongs to it (so on shell the rung equals T_any), and MC[T_QEIloc C κ, A_true] is false (witness: the cosh bounce).
Certifies: the chart link of §2 and the M6 disproof for scale-restricted null QEIs in the Master interface, with the semiclassical anomaly field equation. Does NOT certify: that T^Q is the stress tensor of a quantum state (decision 7); that FK's SNEC constant (C = 32πB in 8πG = 1, B = 1/32π → C = 1) or its validity range is "Mρ² ≤ 1/4"; the reading of the rung for κ > C/4 (the cosh bounce still satisfies SNEC there up to ρ*h = 1.278 at C = 1 on centred windows, §3, numerical only). Bochner: all integrands in (2)–(3) are continuous with compact support or integrable, so all integrals are genuine.
Consequence for the verdict (RefB note, #263): for 4κ ≤ C the scale-restricted rung contains every on-shell conserved S, so there MC[T_QEIloc C κ, A_true] coincides with M0; the content of the disproof is that a scale-restricted QEI is no constraint at all on shell, and the cosh witness satisfies it with the semiclassical anomaly equation.
Final line (task #80): **MC[T_QEIloc C κ, A_true]: DISPROVED for every C, κ with 4κ ≤ C (FORMAL, qei-cosh-chart-link); the cosh tube satisfies SNEC on windows with 8h²ρ² ≤ C and DSNEC on boxes with 32h²ρu³ρv ≤ C (all boosts), sup|S_kk| = 2h² attained at the bounce, ANEC = −πh on every translate, global DSNEC false for every C (FORMAL).**
