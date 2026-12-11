# formal/frw-cosh-anec-violation.md — task #31 (FORMAL): Lean disproof of the strict FRW-reduced statement via the exact cosh bounce
Status: **FORMALLY PROVED** (terminal state (b) of decision 6: a sorry-free Lean proof that the strict FRW-reduced statement is false, with the witness certified). Project `frw-cosh-anec-violation` locked with the audited statement verbatim (challenge_sha256 0feeafc2005b1157fd1373253a8ce32b64a7766cd7dace3cafbde52ba4e7aa27); `proof_submit_lemma`: accepted true, stage proved, axioms [propext, Classical.choice, Quot.sound]; `proof_verify` (plain, verification id 6): status accepted, exit_code 0, kernels nanoda + lean-default, solution_sha256 a54bc79795d63d1b227ae684d75f5f3523286eb7c92a8faee05a8e96b3f89805. lean_check scratch before locking: error_count 0, sorry_count 0, 8 linter warnings (unused tactic alternatives only). Statement audited SOUND by Referee (board #67).
## Plain-English reading
Units 8πG = 1. Model definitions (no axioms): Hubble rate H = ȧ/a; anomaly energy density ρ_q = 3βH⁴ + α(18H²Ḣ + 6HḦ − 3Ḣ²) and pressure p_q = −β(3H⁴ + 4H²Ḣ) − α(2H⃛ + 12HḦ + 9Ḣ² + 18H²Ḣ) (α, β = Anderson's coefficients of eq. (6) of arXiv:2110.01104; sympy this session: T_00 − ρ_q = 0, T^x_x − p_q = 0, G_00 = 3H², G^x_x = −(2Ḣ+3H²)). `IsSolution α β a ρr`: a smooth, positive, and for all t both 3H² = ρr/a⁴ + ρ_q and −(2Ḣ+3H²) = ρr/(3a⁴) + p_q. `NullComplete a`: t ↦ ∫₀ᵗ a is a bijection ℝ → ℝ. `NullRayAchronal a`: for conformal times η₁ < η₂ in the range of η(t) = ∫₀ᵗ 1/a there is no curve x: ℝ → ℝ³, continuous on [η₁,η₂], differentiable with ‖x′‖ < 1 on (η₁,η₂), with x(η_i) = η_i e₁ (i.e. no timelike curve of a²(−dη²+dx²), written as a graph over η, joins two points of the null ray). `anec a` = ∫_ℝ R_kk a dt with R_kk = −2Ḣ/a².
Theorem: (1) for every α > 0, with β = 2α, h = 1/√(2α), a = cosh(ht), ρr = 3/(4α): ρr > 0, IsSolution, NullComplete, NullRayAchronal, the integrand is integrable, anec = −πh, anec < 0. (2) The universal statement "ρr ≥ 0, IsSolution, NullComplete, NullRayAchronal, integrable ⇒ anec ≥ 0" is false.
## What it certifies / does NOT certify
Certifies: the exact cosh bounce solves the two FRW-reduced semiclassical equations as defined above, its null affine parameter is onto ℝ, the null ray is achronal in the conformally flat chart, and its ANEC integral is −πh; hence the strict statement restricted to this ODE model is false.
Does NOT certify: (a) that ρ_q, p_q are the renormalised ⟨T_ab⟩ of conformal fields in a Hadamard state (hadamard.md, verify-hadamard.md; literature + sympy); (b) that R_kk = −2Ḣ/a² and the two ODEs are the kk, 00 and ij components of the FRW metric (sympy-verified in frw.md, verify-exact.md; not Lean-derived); (c) that timelike curves are graphs over η and that the ray x = ηe₁ is the affinely parametrised null geodesic (elementary, not formalised); (d) anything about admissibility (regime of validity). Note: `NullRayAchronal a` is provable for every `a` (all null rays of a k=0 chart are achronal), so it is a certified fact, not a restriction.
## Auditor note (Referee #67)
NullRayAchronal quantifies over curves continuous on [η₁,η₂] and differentiable on the open interval, so it certifies the no-kink form (piecewise-C¹ timelike curves with corners are not literally covered); it is a-independent and true for every a.
## Lean statement (Challenge.lean, audited verbatim)
```lean
import Mathlib

open Real MeasureTheory Set Filter
open scoped Topology ContDiff

noncomputable section
namespace FRWCosh

/-- Hubble rate `H = ȧ/a` of a scale factor `a(t)` (cosmic time). -/
def hub (a : ℝ → ℝ) (t : ℝ) : ℝ := deriv a t / a t

/-- Trace-anomaly energy density of conformal fields in spatially flat FRW (units `8πG = 1`),
as a function of `H, Ḣ, Ḧ`; `α` multiplies the `□R`-type term, `β` the Euler-type term. -/
def rhoQ (α β H H1 H2 : ℝ) : ℝ :=
  3 * β * H ^ 4 + α * (18 * H ^ 2 * H1 + 6 * H * H2 - 3 * H1 ^ 2)

/-- The matching pressure (from the `ij` component; equivalently from conservation). -/
def pQ (α β H H1 H2 H3 : ℝ) : ℝ :=
  -β * (3 * H ^ 4 + 4 * H ^ 2 * H1) - α * (2 * H3 + 12 * H * H2 + 9 * H1 ^ 2 + 18 * H ^ 2 * H1)

/-- `a` solves the semiclassical FRW equations with anomaly coefficients `α, β` and radiation
constant `ρr` (radiation energy density `ρr / a⁴`, pressure one third of it). -/
structure IsSolution (α β : ℝ) (a : ℝ → ℝ) (ρr : ℝ) : Prop where
  smooth : ContDiff ℝ ∞ a
  pos : ∀ t, 0 < a t
  eq00 : ∀ t, 3 * hub a t ^ 2 =
    ρr / a t ^ 4 + rhoQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)
  eqij : ∀ t, -(2 * deriv (hub a) t + 3 * hub a t ^ 2) =
    ρr / (3 * a t ^ 4) + pQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)
      (deriv (deriv (deriv (hub a))) t)

/-- Null geodesics are complete: the affine parameter `λ(t) = ∫₀ᵗ a` maps `ℝ` onto `ℝ` bijectively. -/
def NullComplete (a : ℝ → ℝ) : Prop :=
  Function.Bijective (fun t : ℝ => ∫ s in (0:ℝ)..t, a s)

/-- Conformal time `η(t) = ∫₀ᵗ ds / a(s)`. -/
def confTime (a : ℝ → ℝ) (t : ℝ) : ℝ := ∫ s in (0:ℝ)..t, (a s)⁻¹

/-- The null ray `η ↦ (η, η e₁)` of the metric `a²(-dη² + dx²)` is achronal: no curve
`η ↦ (η, x η)` that is timelike (`‖x'‖ < 1`) joins two of its points. -/
def NullRayAchronal (a : ℝ → ℝ) : Prop :=
  ∀ η₁ ∈ Set.range (confTime a), ∀ η₂ ∈ Set.range (confTime a), η₁ < η₂ →
    ¬ ∃ x : ℝ → EuclideanSpace ℝ (Fin 3),
      ContinuousOn x (Set.Icc η₁ η₂) ∧
      (∀ η ∈ Set.Ioo η₁ η₂, DifferentiableAt ℝ x η ∧ ‖deriv x η‖ < 1) ∧
      x η₁ = η₁ • EuclideanSpace.single (0 : Fin 3) (1 : ℝ) ∧
      x η₂ = η₂ • EuclideanSpace.single (0 : Fin 3) (1 : ℝ)

/-- `R_ab k^a k^b` along the null geodesic with `k^t = 1/a` in flat FRW. -/
def Rkk (a : ℝ → ℝ) (t : ℝ) : ℝ := -2 * deriv (hub a) t / a t ^ 2

/-- Integrand of the ANEC integral in cosmic time (`dλ = a dt`). -/
def anecIntegrand (a : ℝ → ℝ) (t : ℝ) : ℝ := Rkk a t * a t

/-- The ANEC integral `∫ R_kk dλ` (equal to `8πG ∫ T_kk dλ` on shell). -/
def anec (a : ℝ → ℝ) : ℝ := ∫ t, anecIntegrand a t

/-- **Exact bounce and failure of the strict FRW-reduced ANEC statement.**
(1) For every `α > 0`, with `β = 2α`, `h = 1/√(2α)`, `a(t) = cosh (h t)` and radiation constant
`ρr = 3/(4α) > 0`: the semiclassical FRW equations hold, null geodesics are complete, the null ray is
achronal, the ANEC integrand is integrable and the ANEC integral equals `-π h < 0`.
(2) Hence "every solution with `ρr ≥ 0`, complete and achronal null geodesics and integrable integrand
has non-negative ANEC integral" is false. -/
theorem frw_cosh_anec_violation :
    (∀ α : ℝ, 0 < α →
      0 < 3 / (4 * α) ∧
      IsSolution α (2 * α) (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) (3 / (4 * α)) ∧
      NullComplete (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) ∧
      NullRayAchronal (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) ∧
      Integrable (anecIntegrand (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t))) ∧
      anec (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) = -π * (1 / Real.sqrt (2 * α)) ∧
      anec (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) < 0) ∧
    ¬ (∀ (α β : ℝ) (a : ℝ → ℝ) (ρr : ℝ), 0 ≤ ρr → IsSolution α β a ρr → NullComplete a →
        NullRayAchronal a → Integrable (anecIntegrand a) → 0 ≤ anec a) := by
  sorry
```
## Final source (src/Main.lean; definitions identical to Challenge.lean)
```lean
import Mathlib

open Real MeasureTheory Set Filter
open scoped Topology ContDiff

noncomputable section
namespace FRWCosh

/-- Hubble rate `H = ȧ/a` of a scale factor `a(t)` (cosmic time). -/
def hub (a : ℝ → ℝ) (t : ℝ) : ℝ := deriv a t / a t

/-- Trace-anomaly energy density of conformal fields in spatially flat FRW (units `8πG = 1`),
as a function of `H, Ḣ, Ḧ`; `α` multiplies the `□R`-type term, `β` the Euler-type term. -/
def rhoQ (α β H H1 H2 : ℝ) : ℝ :=
  3 * β * H ^ 4 + α * (18 * H ^ 2 * H1 + 6 * H * H2 - 3 * H1 ^ 2)

/-- The matching pressure (from the `ij` component; equivalently from conservation). -/
def pQ (α β H H1 H2 H3 : ℝ) : ℝ :=
  -β * (3 * H ^ 4 + 4 * H ^ 2 * H1) - α * (2 * H3 + 12 * H * H2 + 9 * H1 ^ 2 + 18 * H ^ 2 * H1)

/-- `a` solves the semiclassical FRW equations with anomaly coefficients `α, β` and radiation
constant `ρr` (radiation energy density `ρr / a⁴`, pressure one third of it). -/
structure IsSolution (α β : ℝ) (a : ℝ → ℝ) (ρr : ℝ) : Prop where
  smooth : ContDiff ℝ ∞ a
  pos : ∀ t, 0 < a t
  eq00 : ∀ t, 3 * hub a t ^ 2 =
    ρr / a t ^ 4 + rhoQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)
  eqij : ∀ t, -(2 * deriv (hub a) t + 3 * hub a t ^ 2) =
    ρr / (3 * a t ^ 4) + pQ α β (hub a t) (deriv (hub a) t) (deriv (deriv (hub a)) t)
      (deriv (deriv (deriv (hub a))) t)

/-- Null geodesics are complete: the affine parameter `λ(t) = ∫₀ᵗ a` maps `ℝ` onto `ℝ` bijectively. -/
def NullComplete (a : ℝ → ℝ) : Prop :=
  Function.Bijective (fun t : ℝ => ∫ s in (0:ℝ)..t, a s)

/-- Conformal time `η(t) = ∫₀ᵗ ds / a(s)`. -/
def confTime (a : ℝ → ℝ) (t : ℝ) : ℝ := ∫ s in (0:ℝ)..t, (a s)⁻¹

/-- The null ray `η ↦ (η, η e₁)` of the metric `a²(-dη² + dx²)` is achronal: no curve
`η ↦ (η, x η)` that is timelike (`‖x'‖ < 1`) joins two of its points. -/
def NullRayAchronal (a : ℝ → ℝ) : Prop :=
  ∀ η₁ ∈ Set.range (confTime a), ∀ η₂ ∈ Set.range (confTime a), η₁ < η₂ →
    ¬ ∃ x : ℝ → EuclideanSpace ℝ (Fin 3),
      ContinuousOn x (Set.Icc η₁ η₂) ∧
      (∀ η ∈ Set.Ioo η₁ η₂, DifferentiableAt ℝ x η ∧ ‖deriv x η‖ < 1) ∧
      x η₁ = η₁ • EuclideanSpace.single (0 : Fin 3) (1 : ℝ) ∧
      x η₂ = η₂ • EuclideanSpace.single (0 : Fin 3) (1 : ℝ)

/-- `R_ab k^a k^b` along the null geodesic with `k^t = 1/a` in flat FRW. -/
def Rkk (a : ℝ → ℝ) (t : ℝ) : ℝ := -2 * deriv (hub a) t / a t ^ 2

/-- Integrand of the ANEC integral in cosmic time (`dλ = a dt`). -/
def anecIntegrand (a : ℝ → ℝ) (t : ℝ) : ℝ := Rkk a t * a t

/-- The ANEC integral `∫ R_kk dλ` (equal to `8πG ∫ T_kk dλ` on shell). -/
def anec (a : ℝ → ℝ) : ℝ := ∫ t, anecIntegrand a t


/-! ### Proof part 1: the field equations -/

/-- `tanh (h t)` written as `sinh / cosh`. -/
def Th (h t : ℝ) : ℝ := Real.sinh (h * t) / Real.cosh (h * t)

lemma hasDerivAt_cosh_mul (h t : ℝ) :
    HasDerivAt (fun t => Real.cosh (h * t)) (Real.sinh (h * t) * h) t :=
  (Real.hasDerivAt_cosh (h * t)).comp t (by simpa using (hasDerivAt_id t).const_mul h)

lemma hasDerivAt_sinh_mul (h t : ℝ) :
    HasDerivAt (fun t => Real.sinh (h * t)) (Real.cosh (h * t) * h) t :=
  (Real.hasDerivAt_sinh (h * t)).comp t (by simpa using (hasDerivAt_id t).const_mul h)

lemma hasDerivAt_Th (h t : ℝ) : HasDerivAt (Th h) (h * (1 - Th h t ^ 2)) t := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have key : HasDerivAt (fun t => Real.sinh (h * t) / Real.cosh (h * t)) _ t :=
    (hasDerivAt_sinh_mul h t).div (hasDerivAt_cosh_mul h t) hc
  refine key.congr_deriv ?_
  simp only [Th]; field_simp

lemma one_sub_Th_sq (h t : ℝ) : 1 - Th h t ^ 2 = 1 / Real.cosh (h * t) ^ 2 := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have e := Real.cosh_sq (h * t)
  unfold Th; field_simp; linarith

lemma hub_cosh (h : ℝ) : hub (fun t => Real.cosh (h * t)) = fun t => h * Th h t := by
  funext t
  simp only [hub, (hasDerivAt_cosh_mul h t).deriv, Th]; ring

lemma deriv_hub_cosh (h : ℝ) :
    deriv (hub (fun t => Real.cosh (h * t))) = fun t => h ^ 2 * (1 - Th h t ^ 2) := by
  funext t
  rw [hub_cosh]
  have := ((hasDerivAt_Th h t).const_mul h).deriv
  rw [this]; ring

lemma deriv2_hub_cosh (h : ℝ) :
    deriv (deriv (hub (fun t => Real.cosh (h * t)))) =
      fun t => -2 * h ^ 3 * Th h t * (1 - Th h t ^ 2) := by
  funext t
  rw [deriv_hub_cosh]
  have key : HasDerivAt (fun t => h ^ 2 * (1 - Th h t ^ 2))
      (-2 * h ^ 3 * Th h t * (1 - Th h t ^ 2)) t :=
    ((((hasDerivAt_Th h t).pow 2).const_sub 1).const_mul (h ^ 2)).congr_deriv
      (by first | (norm_num; ring) | norm_num | ring)
  exact key.deriv

lemma deriv3_hub_cosh (h : ℝ) :
    deriv (deriv (deriv (hub (fun t => Real.cosh (h * t))))) =
      fun t => -2 * h ^ 4 * (1 - Th h t ^ 2) * (1 - 3 * Th h t ^ 2) := by
  funext t
  rw [deriv2_hub_cosh]
  have hT := hasDerivAt_Th h t
  have key : HasDerivAt (fun t => -2 * h ^ 3 * Th h t * (1 - Th h t ^ 2))
      (-2 * h ^ 4 * (1 - Th h t ^ 2) * (1 - 3 * Th h t ^ 2)) t :=
    ((hT.const_mul (-2 * h ^ 3)).mul ((hT.pow 2).const_sub 1)).congr_deriv
      (by first | (norm_num; ring) | norm_num | ring)
  exact key.deriv

lemma isSolution_cosh (h : ℝ) (hh : 0 < h) :
    IsSolution (1 / (2 * h ^ 2)) (1 / h ^ 2) (fun t => Real.cosh (h * t)) (3 * h ^ 2 / 2) where
  smooth := Real.contDiff_cosh.comp (contDiff_const.mul contDiff_id)
  pos := fun t => Real.cosh_pos _
  eq00 := fun t => by
    have hne : h ≠ 0 := hh.ne'
    have e4 : (3 * h ^ 2 / 2) / Real.cosh (h * t) ^ 4 = (3 * h ^ 2 / 2) * (1 - Th h t ^ 2) ^ 2 := by
      rw [one_sub_Th_sq]; field_simp
    rw [e4, deriv2_hub_cosh, deriv_hub_cosh, hub_cosh]
    simp only [rhoQ]
    field_simp
    ring
  eqij := fun t => by
    have hne : h ≠ 0 := hh.ne'
    have e4 : (3 * h ^ 2 / 2) / (3 * Real.cosh (h * t) ^ 4) = (h ^ 2 / 2) * (1 - Th h t ^ 2) ^ 2 := by
      rw [one_sub_Th_sq]; field_simp
    rw [e4, deriv3_hub_cosh, deriv2_hub_cosh, deriv_hub_cosh, hub_cosh]
    simp only [pQ]
    field_simp
    ring

/-! ### Proof part 2: completeness and achronality -/

lemma nullComplete_cosh (h : ℝ) (hh : 0 < h) : NullComplete (fun t => Real.cosh (h * t)) := by
  have key : (fun t : ℝ => ∫ s in (0:ℝ)..t, Real.cosh (h * s)) = fun t => Real.sinh (h * t) / h := by
    funext t
    have hd : ∀ x ∈ Set.uIcc (0:ℝ) t,
        HasDerivAt (fun s => Real.sinh (h * s) / h) (Real.cosh (h * x)) x := by
      intro x _
      exact ((hasDerivAt_sinh_mul h x).div_const h).congr_deriv (by field_simp)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      ((Real.continuous_cosh.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _)]
    simp
  unfold NullComplete
  rw [key]
  constructor
  · intro x y hxy
    exact mul_left_cancel₀ hh.ne' (Real.sinh_injective ((div_left_inj' hh.ne').mp hxy))
  · intro y
    obtain ⟨u, hu⟩ := Real.sinh_surjective (h * y)
    refine ⟨u / h, ?_⟩
    have e : h * (u / h) = u := by field_simp
    show Real.sinh (h * (u / h)) / h = y
    rw [e, hu]; field_simp

lemma nullRayAchronal_any (a : ℝ → ℝ) : NullRayAchronal a := by
  rintro η₁ - η₂ - hlt ⟨x, hcont, hd, h1, h2⟩
  have hfc : ContinuousOn (fun η => (x η) 0 - η) (Set.Icc η₁ η₂) := by
    have h0 : ContinuousOn (fun η => (EuclideanSpace.proj (0 : Fin 3) : _ →L[ℝ] ℝ) (x η))
        (Set.Icc η₁ η₂) := (EuclideanSpace.proj (0 : Fin 3)).continuous.comp_continuousOn hcont
    exact h0.sub continuousOn_id
  have hfd : ∀ η ∈ interior (Set.Icc η₁ η₂), deriv (fun η => (x η) 0 - η) η < 0 := by
    intro η hη
    rw [interior_Icc] at hη
    obtain ⟨hdx, hn⟩ := hd η hη
    have hx : HasDerivAt (fun η => (EuclideanSpace.proj (0 : Fin 3) : _ →L[ℝ] ℝ) (x η))
        ((EuclideanSpace.proj (0 : Fin 3) : _ →L[ℝ] ℝ) (deriv x η)) η :=
      (EuclideanSpace.proj (0 : Fin 3) : EuclideanSpace ℝ (Fin 3) →L[ℝ] ℝ).hasFDerivAt.comp_hasDerivAt η
        hdx.hasDerivAt
    have hf : HasDerivAt (fun η => (x η) 0 - η) ((deriv x η) 0 - 1) η := hx.sub (hasDerivAt_id η)
    rw [hf.deriv]
    have hle : (deriv x η) 0 ≤ ‖deriv x η‖ :=
      (Real.le_norm_self _).trans (PiLp.norm_apply_le (deriv x η) 0)
    linarith
  have hanti := strictAntiOn_of_deriv_neg (convex_Icc η₁ η₂) hfc hfd
  have := hanti (Set.left_mem_Icc.mpr hlt.le) (Set.right_mem_Icc.mpr hlt.le) hlt
  simp [h1, h2] at this

/-! ### Proof part 3: the ANEC integral -/

lemma anecIntegrand_cosh (h : ℝ) :
    anecIntegrand (fun t => Real.cosh (h * t)) = fun t => -2 * h ^ 2 / Real.cosh (h * t) ^ 3 := by
  funext t
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  simp only [anecIntegrand, Rkk]
  rw [deriv_hub_cosh]
  simp only
  rw [one_sub_Th_sq]
  field_simp

/-- `G u = u/(1+u²) + arctan u`, with `G' = 2/(1+u²)²`. -/
def Gd (u : ℝ) : ℝ := u / (1 + u ^ 2) + Real.arctan u

lemma hasDerivAt_Gd (u : ℝ) : HasDerivAt Gd (2 / (1 + u ^ 2) ^ 2) u := by
  have hpos : (1 + u ^ 2) ≠ 0 := by positivity
  have h1 : HasDerivAt (fun u : ℝ => 1 + u ^ 2) (2 * u) u := by
    simpa using ((hasDerivAt_id u).pow 2).const_add 1
  have key : HasDerivAt (fun u : ℝ => u / (1 + u ^ 2) + Real.arctan u) _ u :=
    ((hasDerivAt_id u).div h1 hpos).add (Real.hasDerivAt_arctan u)
  refine key.congr_deriv ?_
  simp only [id]; field_simp; ring

lemma tendsto_Gd_atTop : Tendsto Gd atTop (𝓝 (π / 2)) := by
  have h0 : Tendsto (fun u : ℝ => u / (1 + u ^ 2)) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_inv_atTop_zero ?_ ?_
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with u hu
      positivity
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with u hu
      have hu0 : 0 < u := by linarith
      rw [div_le_iff₀ (by positivity), inv_mul_eq_div, le_div_iff₀ hu0]
      nlinarith
  have h2 := h0.add (Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds)
  rw [zero_add] at h2
  exact h2

lemma tendsto_Gd_atBot : Tendsto Gd atBot (𝓝 (-(π / 2))) := by
  have := (tendsto_Gd_atTop.comp tendsto_neg_atBot_atTop).neg
  refine this.congr (fun u => ?_)
  simp only [Function.comp, Gd, Real.arctan_neg]
  ring

lemma tendsto_sinh_mul_atTop (h : ℝ) (hh : 0 < h) :
    Tendsto (fun t => Real.sinh (h * t)) atTop atTop := by
  refine tendsto_atTop_mono' atTop ?_ (tendsto_id.const_mul_atTop hh)
  filter_upwards [eventually_ge_atTop (0 : ℝ)] with t ht
  exact Real.self_le_sinh_iff.mpr (mul_nonneg hh.le ht)

lemma tendsto_sinh_mul_atBot (h : ℝ) (hh : 0 < h) :
    Tendsto (fun t => Real.sinh (h * t)) atBot atBot := by
  have := tendsto_neg_atTop_atBot.comp ((tendsto_sinh_mul_atTop h hh).comp tendsto_neg_atBot_atTop)
  refine this.congr (fun t => ?_)
  simp [Function.comp, Real.sinh_neg]

/-- Antiderivative of the ANEC integrand. -/
def Fa (h t : ℝ) : ℝ := -h * Gd (Real.sinh (h * t))

lemma hasDerivAt_Fa (h t : ℝ) : HasDerivAt (Fa h) (-2 * h ^ 2 / Real.cosh (h * t) ^ 3) t := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have key : HasDerivAt (fun t => -h * Gd (Real.sinh (h * t))) _ t :=
    ((hasDerivAt_Gd (Real.sinh (h * t))).comp t (hasDerivAt_sinh_mul h t)).const_mul (-h)
  refine key.congr_deriv ?_
  have e : 1 + Real.sinh (h * t) ^ 2 = Real.cosh (h * t) ^ 2 := by rw [Real.cosh_sq]; ring
  rw [e]; field_simp

lemma integrable_anec_cosh (h : ℝ) (hh : 0 < h) :
    Integrable (fun t => -2 * h ^ 2 / Real.cosh (h * t) ^ 3) := by
  have hI : IntegrableOn (fun t => -2 * h ^ 2 / Real.cosh (h * t) ^ 3) (Set.Ioi 0) := by
    refine integrableOn_Ioi_deriv_of_nonpos (g := Fa h) (l := -h * (π / 2))
      (hasDerivAt_Fa h 0).continuousAt.continuousWithinAt (fun x _ => hasDerivAt_Fa h x) ?_ ?_
    · intro x _
      have : 0 < Real.cosh (h * x) ^ 3 := pow_pos (Real.cosh_pos _) 3
      apply div_nonpos_of_nonpos_of_nonneg _ this.le
      nlinarith [sq_nonneg h]
    · exact (tendsto_Gd_atTop.comp (tendsto_sinh_mul_atTop h hh)).const_mul (-h)
  have hI' : IntegrableOn (fun t => -2 * h ^ 2 / Real.cosh (h * t) ^ 3) (Set.Iio 0) := by
    have := hI.comp_neg
    simpa [Real.cosh_neg] using this
  have hI'' : IntegrableOn (fun t => -2 * h ^ 2 / Real.cosh (h * t) ^ 3) (Set.Ici 0) :=
    hI.congr_set_ae Ioi_ae_eq_Ici.symm
  have := hI'.union hI''
  rwa [Set.Iio_union_Ici, integrableOn_univ] at this

lemma anec_cosh (h : ℝ) (hh : 0 < h) : anec (fun t => Real.cosh (h * t)) = -π * h := by
  unfold anec
  rw [anecIntegrand_cosh]
  have hbot : Tendsto (Fa h) atBot (𝓝 (-h * (-(π / 2)))) :=
    (tendsto_Gd_atBot.comp (tendsto_sinh_mul_atBot h hh)).const_mul (-h)
  have htop : Tendsto (Fa h) atTop (𝓝 (-h * (π / 2))) :=
    (tendsto_Gd_atTop.comp (tendsto_sinh_mul_atTop h hh)).const_mul (-h)
  rw [integral_of_hasDerivAt_of_tendsto (hasDerivAt_Fa h) (integrable_anec_cosh h hh) hbot htop]
  ring

/-! ### Assembly -/

/-- **Exact bounce and failure of the strict FRW-reduced ANEC statement.**
(1) For every `α > 0`, with `β = 2α`, `h = 1/√(2α)`, `a(t) = cosh (h t)` and radiation constant
`ρr = 3/(4α) > 0`: the semiclassical FRW equations hold, null geodesics are complete, the null ray is
achronal, the ANEC integrand is integrable and the ANEC integral equals `-π h < 0`.
(2) Hence "every solution with `ρr ≥ 0`, complete and achronal null geodesics and integrable integrand
has non-negative ANEC integral" is false. -/
theorem frw_cosh_anec_violation :
    (∀ α : ℝ, 0 < α →
      0 < 3 / (4 * α) ∧
      IsSolution α (2 * α) (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) (3 / (4 * α)) ∧
      NullComplete (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) ∧
      NullRayAchronal (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) ∧
      Integrable (anecIntegrand (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t))) ∧
      anec (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) = -π * (1 / Real.sqrt (2 * α)) ∧
      anec (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) < 0) ∧
    ¬ (∀ (α β : ℝ) (a : ℝ → ℝ) (ρr : ℝ), 0 ≤ ρr → IsSolution α β a ρr → NullComplete a →
        NullRayAchronal a → Integrable (anecIntegrand a) → 0 ≤ anec a) := by
  have main : ∀ α : ℝ, 0 < α →
      0 < 3 / (4 * α) ∧
      IsSolution α (2 * α) (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) (3 / (4 * α)) ∧
      NullComplete (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) ∧
      NullRayAchronal (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) ∧
      Integrable (anecIntegrand (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t))) ∧
      anec (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) = -π * (1 / Real.sqrt (2 * α)) ∧
      anec (fun t => Real.cosh (1 / Real.sqrt (2 * α) * t)) < 0 := by
    intro α hα
    have hs : 0 < Real.sqrt (2 * α) := Real.sqrt_pos.mpr (by positivity)
    obtain ⟨h, hdef⟩ : ∃ h : ℝ, h = 1 / Real.sqrt (2 * α) := ⟨_, rfl⟩
    have hh : 0 < h := by rw [hdef]; positivity
    have hsq : h ^ 2 = 1 / (2 * α) := by
      rw [hdef, div_pow, one_pow, Real.sq_sqrt (by positivity)]
    have e1 : 1 / (2 * h ^ 2) = α := by rw [hsq]; field_simp
    have e2 : 1 / h ^ 2 = 2 * α := by rw [hsq]; field_simp
    have e3 : 3 * h ^ 2 / 2 = 3 / (4 * α) := by rw [hsq]; field_simp; ring
    rw [← hdef]
    have hsol := isSolution_cosh h hh
    rw [e1, e2, e3] at hsol
    have hval := anec_cosh h hh
    refine ⟨by positivity, hsol, nullComplete_cosh h hh, nullRayAchronal_any _, ?_, hval, ?_⟩
    · rw [anecIntegrand_cosh]; exact integrable_anec_cosh h hh
    · rw [hval]; nlinarith [Real.pi_pos]
  refine ⟨main, fun H => ?_⟩
  obtain ⟨h0, hsol, hc, hach, hint, -, hneg⟩ := main 1 one_pos
  exact absurd (H 1 (2 * 1) _ _ h0.le hsol hc hach hint) (not_le.mpr hneg)

end FRWCosh
```
## Proof outline (all in the source above)
1. `Th h t = sinh(ht)/cosh(ht)`; `hasDerivAt_Th`: derivative `h(1 − Th²)`. Then `hub`, `Ḣ`, `Ḧ`, `H⃛` of `cosh(ht)` are polynomials in `Th`: `h·Th`, `h²(1−Th²)`, `−2h³Th(1−Th²)`, `−2h⁴(1−Th²)(1−3Th²)`; with `1/cosh⁴ = (1−Th²)²` both field equations reduce to `field_simp; ring` for `α = 1/(2h²)`, `β = 1/h²`, `ρr = 3h²/2`.
2. `nullComplete_cosh`: `∫₀ᵗ cosh(hs) ds = sinh(ht)/h`, bijective because `sinh` is.
3. `nullRayAchronal_any` (every `a`): `f(η) = x(η)₀ − η` has `f′ < 0` on the open interval, so `f(η₂) < f(η₁)`, but both vanish.
4. `anecIntegrand = −2h²/cosh³(ht)`; antiderivative `Fa = −h·Gd(sinh(ht))`, `Gd u = u/(1+u²) + arctan u`, `Gd′ = 2/(1+u²)²`; limits `∓hπ/2`; integrability from `integrableOn_Ioi_deriv_of_nonpos` plus evenness; `integral_of_hasDerivAt_of_tendsto` gives `−πh`.
5. Part (2) is part (1) at `α = 1`.
## Dead ends / lessons
- Mathlib has no `Real.hasDerivAt_tanh`; working with `sinh/cosh` and keeping everything polynomial in `Th` avoids any use of `cosh² − sinh² = 1` inside `ring` except in the single lemma `one_sub_Th_sq`.
- `div_left_injective₀`, `integrableOn_Ici_iff_integrableOn_Ioi.mpr`, `integral_cosh` are not available under those names; `div_left_inj'`, `IntegrableOn.congr_set_ae Ioi_ae_eq_Ici.symm` and an explicit antiderivative were used.
- `proof_verify --wait-seconds` returns immediately while another run is queued; poll with real sleeps.
