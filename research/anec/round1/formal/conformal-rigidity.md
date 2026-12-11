# formal/conformal-rigidity.md — FORMAL target of task #33 (slug `conformal-rigidity`, auditor Referee)
## 0. Status
- **Scratch-clean** (decision 4): `lean_check --rel-path src/Scratch_conf_rigidity.lean` on the source of §4: `error_count 0, sorry_count 0, warning_count 0`; with the auxiliary block of §5 appended: `error_count 0, sorry_count 0`, and `'ConformalRigidity.conformal_rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]`, `'ConformalRigidity.deSitter_flat_chart' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Challenge draft `d-393560a8` (`proof_propose_challenge`). **Statement audit: SOUND** (Referee, board post #84, on the challenge text with sha256 9ba6150f…; the Referee also re-ran the §4 source on its own rel_path: 0 errors, 0 warnings, 0 sorries, same axioms).
- **Project locked:** `proof_create_project` → project id `conformal-rigidity`, `challenge_sha256` 9ba6150f2edf7e42408ecb03101a49c111d6aa7551512a9a9602b492b5d70bd3, root `ConformalRigidity.conformal_rigidity` in `src/Main.lean`.
- **`proof_submit_lemma`: `accepted: true`, stage `proved`**, axioms `[propext, Classical.choice, Quot.sound]` (build + axiom audit + kernel replay, 7.4 s); solution sha256 025bb846… = the §4 source.
- **`proof_verify` (plain), verification id 5: `status: accepted`, `exit_code: 0`, kernels `[nanoda, lean-default]`**, challenge sha256 9ba6150f…, solution sha256 025bb846…. **FORMALLY PROVED** in the sense of decisions 4 and 8: terminal state (a).
- Length: this file exceeds 150 lines only because decision 5 requires the final source in it (137 lines of Lean).
## 1. Lean statement (the exact `Challenge.lean`; sha256 9ba6150f2edf7e42408ecb03101a49c111d6aa7551512a9a9602b492b5d70bd3)
```lean
import Mathlib

open MeasureTheory intervalIntegral

namespace ConformalRigidity

/-- Null-null Ricci component along a null geodesic of `Ω² η`, with `w = log Ω` as a function of the
affine parameter: `R_kk = -2 (w'' + w'^2)`. -/
noncomputable def Rkk (w : ℝ → ℝ) (x : ℝ) : ℝ := -2 * (deriv (deriv w) x + (deriv w x) ^ 2)

/-- **Conformally flat rigidity (strict form).** `w = log Ω` along a complete null geodesic of a
spacetime conformal to Minkowski, as a function of the affine parameter on all of `ℝ`. -/
theorem conformal_rigidity (w : ℝ → ℝ) (hw : ContDiff ℝ 2 w) :
    (∀ a b : ℝ, ∫ x in a..b, Rkk w x =
        -2 * (deriv w b - deriv w a) - 2 * ∫ x in a..b, (deriv w x) ^ 2) ∧
    ((∀ x, deriv w x = 0) ∨
        ∃ ε : ℝ, 0 < ε ∧ ∀ T₀ : ℝ, ∃ T : ℝ, T₀ ≤ T ∧ ∫ x in (-T)..T, Rkk w x < -ε) ∧
    ((∀ ε : ℝ, 0 < ε → ∃ T₀ : ℝ, ∀ a b : ℝ, a ≤ -T₀ → T₀ ≤ b → -ε ≤ ∫ x in a..b, Rkk w x) →
        ∀ x, deriv w x = 0) ∧
    ((∀ x, deriv w x = 0) → ∀ a b : ℝ, ∫ x in a..b, Rkk w x = 0) := by
  sorry

end ConformalRigidity
```
## 2. Plain-English reading
`w : ℝ → ℝ` is any C² function on the whole real line; think of `w = log Ω` along a null geodesic of `Ω²η`, as a function of the affine parameter of `Ω²η`, the geodesic being complete so that the parameter runs over all of ℝ. `Rkk w = −2(w″ + w′²)`. The theorem is a conjunction of four statements:
1. (identity) for all real a, b: `∫_a^b Rkk = −2(w′(b) − w′(a)) − 2∫_a^b w′²`.
2. (strict rigidity, symmetric cut-offs) either `w′ ≡ 0`, or there is ε > 0 such that for every T₀ there is T ≥ T₀ with `∫_{−T}^{T} Rkk < −ε`; i.e. `liminf_{T→∞} ∫_{−T}^{T} Rkk < 0`.
3. (independent cut-offs, the form proved in verify-proof.md §1) if for every ε > 0 there is T₀ with `∫_a^b Rkk ≥ −ε` whenever `a ≤ −T₀` and `b ≥ T₀` (i.e. `liminf_{a→−∞, b→+∞} ∫_a^b Rkk ≥ 0`), then `w′ ≡ 0`.
4. (the alternatives exclude each other) if `w′ ≡ 0` then every `∫_a^b Rkk` is 0.
Item 2 is stronger than item 3: the symmetric liminf is ≥ the independent one, so "symmetric liminf ≥ 0 ⇒ w′ ≡ 0" (what the proof establishes, `core_rigidity`) implies item 3 by restricting to a = −T, b = T. No convergence of the integral is assumed anywhere.
## 3. What it certifies and what it does not
- Certifies: the real-analysis core of the conformally flat Lemma (violations.md §2, verify-proof.md §1). Given the bridge below, on every complete null geodesic of a spacetime conformal to (a region of) Minkowski, the ANEC integral of `R_kk` has strictly negative liminf (symmetric and a fortiori independent cut-offs) unless Ω is constant along the geodesic; it can never be positive or zero with Ω varying.
- Does NOT certify (bridges, verified elsewhere by sympy, not in Lean): (a) `R_kk = −2(w″ + w′²)` along null geodesics of `Ω²η` with ′ = d/d(affine parameter) (violations.md §2, verify-proof.md §1); (b) that those geodesics are achronal; (c) that the on-shell ANEC integrand is `R_kk/8πG`; (d) existence of any solution with Ω non-constant on a complete null geodesic (frw.md, verify-exact.md, caseB.md). No physics enters as an axiom; the only hypothesis is `ContDiff ℝ 2 w`.
- Why completeness is needed (§5, `deSitter_flat_chart`): on the de Sitter flat chart the affine parameter ranges over (0, ∞) and `w = log`; then `Rkk = 0` at every point although `w′ = 1/x ≠ 0`. The theorem does not apply because the domain is not all of ℝ (the geodesic is past-incomplete).
- Satisfiability (§5 examples): `w = id` is C², has `∫_{−T}^{T} Rkk = −4T` (second alternative attained); `w = 0` gives the first alternative.
- Proof idea: with `u = w′` and `F(L) = ∫_{−L}^{L} u²`, the hypothesis gives `u(T) − u(−T) ≤ ε − F(T)` for large T. If `u ≢ 0` then `F ≥ c > 0` eventually (F is monotone, odd, and `F′(L) = u(L)² + u(−L)²`), so with ε = c/2: `F′ ≥ ½(u(T) − u(−T))² ≥ F²/8`. Then `1/F + T/8` is antitone on a half-line, which forces `1/F < 0` at `T = T₁ + 8/c + 8`: contradiction.
## 4. Final source (`src/Main.lean`; sha256 025bb846cfe6f6c127111d8974527bb2d946c754d95beb9277d3cc6ffb45f6a4)
```lean
import Mathlib

open MeasureTheory intervalIntegral

namespace ConformalRigidity

/-- Null-null Ricci component along a null geodesic of `Ω² η`, with `w = log Ω` as a function of the
affine parameter: `R_kk = -2 (w'' + w'^2)`. -/
noncomputable def Rkk (w : ℝ → ℝ) (x : ℝ) : ℝ := -2 * (deriv (deriv w) x + (deriv w x) ^ 2)

/-- Integration by parts, for `u = w'`. -/
theorem core_identity (u : ℝ → ℝ) (hu : ContDiff ℝ 1 u) (a b : ℝ) :
    ∫ x in a..b, (-2 * (deriv u x + (u x) ^ 2)) = -2 * (u b - u a) - 2 * ∫ x in a..b, (u x) ^ 2 := by
  have hint1 : IntervalIntegrable (deriv u) volume a b := (hu.continuous_deriv le_rfl).intervalIntegrable a b
  have hint2 : IntervalIntegrable (fun x => (u x) ^ 2) volume a b := (hu.continuous.pow 2).intervalIntegrable a b
  have h1 : ∫ x in a..b, deriv u x = u b - u a :=
    integral_deriv_eq_sub (fun x _ => hu.differentiable one_ne_zero x) hint1
  have h2 : (fun x => -2 * (deriv u x + (u x) ^ 2)) = fun x => (-2) * deriv u x + (-2) * (u x) ^ 2 := by
    funext x; ring
  rw [h2, intervalIntegral.integral_add (hint1.const_mul _) (hint2.const_mul _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, h1]
  ring

/-- Symmetric cut-offs: if `liminf_T ∫_{-T}^{T} R_kk ≥ 0` then `u ≡ 0`. With `F L = ∫_{-L}^{L} u²` the
hypothesis gives `u T - u (-T) ≤ ε - F T`, hence `F' = u(T)² + u(-T)² ≥ F²/8` once `F ≥ c > 0`,
and `1/F + T/8` is antitone, which is impossible for large `T`. -/
theorem core_rigidity (u : ℝ → ℝ) (hu : ContDiff ℝ 1 u)
    (H : ∀ ε : ℝ, 0 < ε → ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T →
      -ε ≤ ∫ x in (-T)..T, (-2 * (deriv u x + (u x) ^ 2))) :
    ∀ x, u x = 0 := by
  have hsq : Continuous (fun x => (u x) ^ 2) := hu.continuous.pow 2
  set Φ : ℝ → ℝ := fun y => ∫ x in (0:ℝ)..y, (u x) ^ 2 with hΦ
  set F : ℝ → ℝ := fun L => ∫ x in (-L)..L, (u x) ^ 2 with hF
  have hFΦ : ∀ L, F L = Φ L - Φ (-L) := by
    intro L; simp only [hF, hΦ]
    rw [integral_interval_sub_left (hsq.intervalIntegrable _ _) (hsq.intervalIntegrable _ _)]
  have hΦd : ∀ y, HasDerivAt Φ ((u y) ^ 2) y := fun y => (hsq.integral_hasStrictDerivAt 0 y).hasDerivAt
  have hFd : ∀ L, HasDerivAt F ((u L) ^ 2 + (u (-L)) ^ 2) L := by
    intro L
    have h2 : HasDerivAt (fun L => Φ (-L)) (-(u (-L)) ^ 2) L :=
      ((hΦd (-L)).comp L (hasDerivAt_neg L)).congr_deriv (by ring)
    rw [show F = fun L => Φ L - Φ (-L) from funext hFΦ]
    convert (hΦd L).sub h2 using 1; ring
  have hmono : Monotone F := by
    apply monotone_of_deriv_nonneg (fun L => (hFd L).differentiableAt)
    intro L; rw [(hFd L).deriv]; positivity
  have hodd : ∀ L, F (-L) = -F L := by
    intro L; simp only [hF, neg_neg]; exact integral_symm _ _
  have hkey : ∀ ε : ℝ, 0 < ε → ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → u T - u (-T) + F T ≤ ε := by
    intro ε hε
    obtain ⟨T₀, hT₀⟩ := H (2 * ε) (by linarith)
    refine ⟨T₀, fun T hT => ?_⟩
    have := hT₀ T hT
    rw [core_identity u hu] at this
    simp only [hF]; linarith
  by_contra hne
  obtain ⟨x₀, hx₀⟩ := not_forall.mp hne
  have hpos : ∃ L₁, 0 < F L₁ := by
    by_contra hall
    have hzero : ∀ L, F L = 0 := by
      intro L
      have h1 := not_lt.mp (not_exists.mp hall L)
      have h2 := not_lt.mp (not_exists.mp hall (-L))
      rw [hodd] at h2; linarith
    have hd := hFd x₀
    rw [show F = fun _ => (0:ℝ) from funext hzero] at hd
    have h0 := hd.unique (hasDerivAt_const x₀ (0:ℝ))
    have h3 : (u x₀) ^ 2 = 0 := by nlinarith [sq_nonneg (u x₀), sq_nonneg (u (-x₀))]
    exact hx₀ (by simpa using h3)
  obtain ⟨L₁, hL₁⟩ := hpos
  obtain ⟨T₀, hT₀⟩ := hkey (F L₁ / 2) (by positivity)
  have hFge : ∀ T, max T₀ L₁ ≤ T → F L₁ ≤ F T := fun T hT => hmono ((le_max_right _ _).trans hT)
  have hderiv_ge : ∀ T, max T₀ L₁ ≤ T → (F T) ^ 2 / 8 ≤ (u T) ^ 2 + (u (-T)) ^ 2 := by
    intro T hT
    have h1 := hT₀ T ((le_max_left _ _).trans hT)
    have h2 := hFge T hT
    have h4 : (F T / 2) ^ 2 ≤ (u T - u (-T)) ^ 2 := by
      have : 0 ≤ F T / 2 := by linarith
      nlinarith
    nlinarith [sq_nonneg (u T + u (-T))]
  have hd : ∀ T, max T₀ L₁ ≤ T →
      HasDerivAt (fun T => (F T)⁻¹ + T / 8) (-((u T) ^ 2 + (u (-T)) ^ 2) / (F T) ^ 2 + 1 / 8) T := by
    intro T hT
    have hne' : F T ≠ 0 := by have := hFge T hT; linarith
    exact ((hFd T).inv hne').add ((hasDerivAt_id T).div_const 8)
  have hanti : AntitoneOn (fun T => (F T)⁻¹ + T / 8) (Set.Ici (max T₀ L₁)) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici _)
    · exact fun T hT => (hd T hT).continuousAt.continuousWithinAt
    · intro T hT; rw [interior_Ici] at hT
      exact (hd T hT.le).differentiableAt.differentiableWithinAt
    · intro T hT; rw [interior_Ici] at hT
      rw [(hd T hT.le).deriv]
      have hpos2 : 0 < (F T) ^ 2 := pow_pos (lt_of_lt_of_le hL₁ (hFge T hT.le)) 2
      have h8 : 1 / 8 ≤ ((u T) ^ 2 + (u (-T)) ^ 2) / (F T) ^ 2 := by
        rw [le_div_iff₀ hpos2]; have := hderiv_ge T hT.le; linarith
      rw [neg_div]; linarith
  have hT₂ : max T₀ L₁ ≤ max T₀ L₁ + 8 / F L₁ + 8 := by
    have : 0 < 8 / F L₁ := by positivity
    linarith
  have h7 := hanti (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hT₂) hT₂
  simp only at h7
  have h5 : (F (max T₀ L₁))⁻¹ ≤ (F L₁)⁻¹ := inv_anti₀ hL₁ (hFge _ le_rfl)
  have h6 : 0 < (F (max T₀ L₁ + 8 / F L₁ + 8))⁻¹ := inv_pos.mpr (lt_of_lt_of_le hL₁ (hFge _ hT₂))
  have h9 : (max T₀ L₁ + 8 / F L₁ + 8) / 8 = max T₀ L₁ / 8 + (F L₁)⁻¹ + 1 := by field_simp
  linarith

/-- **Conformally flat rigidity (strict form).** `w = log Ω` along a complete null geodesic of a
spacetime conformal to Minkowski, as a function of the affine parameter on all of `ℝ`. -/
theorem conformal_rigidity (w : ℝ → ℝ) (hw : ContDiff ℝ 2 w) :
    (∀ a b : ℝ, ∫ x in a..b, Rkk w x =
        -2 * (deriv w b - deriv w a) - 2 * ∫ x in a..b, (deriv w x) ^ 2) ∧
    ((∀ x, deriv w x = 0) ∨
        ∃ ε : ℝ, 0 < ε ∧ ∀ T₀ : ℝ, ∃ T : ℝ, T₀ ≤ T ∧ ∫ x in (-T)..T, Rkk w x < -ε) ∧
    ((∀ ε : ℝ, 0 < ε → ∃ T₀ : ℝ, ∀ a b : ℝ, a ≤ -T₀ → T₀ ≤ b → -ε ≤ ∫ x in a..b, Rkk w x) →
        ∀ x, deriv w x = 0) ∧
    ((∀ x, deriv w x = 0) → ∀ a b : ℝ, ∫ x in a..b, Rkk w x = 0) := by
  have hu : ContDiff ℝ 1 (deriv w) := by
    have h2 : ContDiff ℝ ((1 : ℕ) + (1 : ℕ) : ℕ) w := by exact_mod_cast hw
    simpa using ContDiff.iterate_deriv' 1 1 h2
  have hsym : (∀ ε : ℝ, 0 < ε → ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → -ε ≤ ∫ x in (-T)..T, Rkk w x) →
      ∀ x, deriv w x = 0 := fun H => core_rigidity (deriv w) hu H
  refine ⟨fun a b => core_identity (deriv w) hu a b, ?_, ?_, ?_⟩
  · by_cases h0 : ∀ x, deriv w x = 0
    · exact Or.inl h0
    · refine Or.inr (by_contra fun hcon => h0 (hsym fun ε hε => ?_))
      by_contra hT
      refine hcon ⟨ε, hε, fun T₀ => ?_⟩
      by_contra hT₀
      exact hT ⟨T₀, fun T hTT => not_lt.mp fun hlt => hT₀ ⟨T, hTT, hlt⟩⟩
  · intro H
    apply hsym; intro ε hε
    obtain ⟨T₀, hT₀⟩ := H ε hε
    exact ⟨T₀, fun T hT => hT₀ (-T) T (neg_le_neg hT) hT⟩
  · intro h0 a b
    simp [Rkk, show deriv w = fun _ => 0 from funext h0]

end ConformalRigidity
```
## 5. Auxiliary block (appended after §4 for the scratch check; not part of the challenge)
```lean
namespace ConformalRigidity

/-- Completeness (domain all of `ℝ`) is needed: on the de Sitter flat chart `Ω = a = H λ`,
`w = log` on `(0, ∞)`, `R_kk = 0` although `w' ≠ 0`; that geodesic is past-incomplete. -/
theorem deSitter_flat_chart (x : ℝ) (hx : 0 < x) :
    Rkk Real.log x = 0 ∧ deriv Real.log x ≠ 0 := by
  have hd : deriv Real.log = fun y => y⁻¹ := Real.deriv_log'
  constructor
  · unfold Rkk
    rw [hd]
    simp only [deriv_inv]
    field_simp
    ring
  · rw [hd]
    exact inv_ne_zero hx.ne'

/-- Hypothesis satisfiable; second alternative attained: `Ω = e^λ`, `w = id`, `R_kk = -2`. -/
example : ContDiff ℝ 2 (fun x : ℝ => x) ∧ (∀ T : ℝ, ∫ x in (-T)..T, Rkk (fun x : ℝ => x) x = -4 * T) := by
  refine ⟨contDiff_id, fun T => ?_⟩
  have h1 : deriv (fun x : ℝ => x) = fun _ => 1 := by funext x; simp
  simp [Rkk, h1]
  ring

/-- First alternative attained: constant `Ω`. -/
example : ContDiff ℝ 2 (fun _ : ℝ => (0 : ℝ)) ∧ ∀ x, deriv (fun _ : ℝ => (0 : ℝ)) x = 0 :=
  ⟨contDiff_const, fun x => by simp⟩

#print axioms conformal_rigidity
#print axioms deSitter_flat_chart

end ConformalRigidity
```
## 6. Dead ends
None. First complete attempt compiled after three API fixes (`ContDiff.differentiable` takes `n ≠ 0`; `integral_const_mul` is ambiguous between `MeasureTheory` and `intervalIntegral`; `positivity` cannot see `0 < F T`, replaced by `pow_pos`).
