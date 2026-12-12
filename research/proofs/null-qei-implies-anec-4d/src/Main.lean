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
