import Mathlib

open Real Filter Topology Set

noncomputable section
namespace GeneratorSharp

theorem generator_rigid_sharp :
    ∀ (α β c : ℝ), 0 < α → 3 + 2 * β / α < 0 → 0 < c →
      ∃ (ψ ψ1 ψ2 e e1 e2 q r m : ℝ → ℝ),
      (∀ u, HasDerivAt ψ (ψ1 u) u) ∧ (∀ u, HasDerivAt ψ1 (ψ2 u) u) ∧
      (∀ u, HasDerivAt e (e1 u) u) ∧ (∀ u, HasDerivAt e1 (e2 u) u) ∧
      (∀ u, HasDerivAt q (r u) u) ∧ (∀ u, 0 < ψ u) ∧
      (∀ u, e u = -2 * α * (m u - 2 * q u ^ 2)) ∧
      (∀ u, |α| * |6 * m u - 12 * q u ^ 2| ≤ c) ∧
      (∀ u, |β| * |m u - 3 * q u ^ 2| ≤ c) ∧
      (∀ u, |β| * |3 * m u - 3 * q u ^ 2| ≤ c) ∧
      (∀ u, 0 ≤ (2 + (2 + 2 * β / α) * e u - 4 * β * q u ^ 2) * ψ2 u
          - 2 * ψ1 u * e1 u - ψ u * e2 u + 4 * β * ψ u * r u ^ 2) ∧
      Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / ψ u ^ 2) atTop atTop ∧
      Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / ψ u ^ 2) atBot atTop ∧
      (∀ u, ψ u ≤ 2) ∧ ψ1 0 ≠ 0 := by
  intro α β c hα hL hc
  set μ : ℝ := 2 + 2 * β / α with hμdef
  have hμ1 : μ + 1 < 0 := by rw [hμdef]; linarith
  have hμ0 : μ ≠ 0 := by intro h; rw [h] at hμ1; norm_num at hμ1
  have hμabs : 0 < |μ| := abs_pos.mpr hμ0
  have hβ : β < 0 := by
    by_contra h
    rw [not_lt] at h
    have : 0 ≤ 2 * β / α := by positivity
    linarith
  set δ : ℝ := min (min (1/2) (1/|μ|)) (c * α / (12 * (α + |β|))) with hδdef
  have hab : 0 < α + |β| := by positivity
  have hδpos : 0 < δ := by
    rw [hδdef]
    apply lt_min (lt_min (by norm_num) (by positivity)) (by positivity)
  have hδhalf : δ ≤ 1/2 := le_trans (min_le_left _ _) (min_le_left _ _)
  have hδmu : δ ≤ 1/|μ| := le_trans (min_le_left _ _) (min_le_right _ _)
  have hδc : δ ≤ c * α / (12 * (α + |β|)) := min_le_right _ _
  have hδc' : 12 * δ * (α + |β|) ≤ c * α := by
    have := (le_div_iff₀ (by positivity : (0:ℝ) < 12 * (α + |β|))).mp hδc
    linarith
  -- common bound |e u| ≤ 4 δ
  have hE : ∀ u, |2 * (exp (μ * (δ * sin u)) - 1) / μ| ≤ 4 * δ := by
    intro u
    have hs : |sin u| ≤ 1 := abs_sin_le_one u
    have hmd : |μ| * δ ≤ 1 := by
      have := mul_le_mul_of_nonneg_left hδmu hμabs.le
      rwa [mul_one_div_cancel hμabs.ne'] at this
    have hx : |μ * (δ * sin u)| ≤ 1 := by
      rw [abs_mul, abs_mul, abs_of_pos hδpos]
      have := mul_le_mul_of_nonneg_left hs (by positivity : (0:ℝ) ≤ |μ| * δ)
      nlinarith
    have hb := Real.abs_exp_sub_one_le hx
    rw [abs_div, abs_mul, abs_two, div_le_iff₀ hμabs]
    rw [abs_mul, abs_mul, abs_of_pos hδpos] at hb
    have := mul_le_mul_of_nonneg_left hs (by positivity : (0:ℝ) ≤ |μ| * δ)
    nlinarith
  have hψ2 : ∀ u, exp (δ * sin u) ≤ 2 := by
    intro u
    have h1 : δ * sin u ≤ 1/2 := by
      have := mul_le_mul_of_nonneg_left (sin_le_one u) hδpos.le
      linarith
    have h2 : exp (δ * sin u) ≤ exp (1/2) := exp_le_exp.mpr h1
    have h3 : exp (1/2) * exp (1/2) = exp 1 := by rw [← exp_add]; norm_num
    have h4 := Real.exp_one_lt_d9
    nlinarith [exp_pos (1/2 : ℝ)]
  have hint : ∀ a b : ℝ, IntervalIntegrable (fun u => 1 / exp (δ * sin u) ^ 2) MeasureTheory.volume a b := by
    intro a b
    apply Continuous.intervalIntegrable
    exact Continuous.div continuous_const (by fun_prop) (fun u => by positivity)
  have hlow : ∀ u, (1:ℝ)/4 ≤ 1 / exp (δ * sin u) ^ 2 := by
    intro u
    have h := hψ2 u
    have hp := exp_pos (δ * sin u)
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]
    nlinarith
  -- the witness
  refine ⟨fun u => exp (δ * sin u),
    fun u => δ * cos u * exp (δ * sin u),
    fun u => (-δ * sin u + δ ^ 2 * cos u ^ 2) * exp (δ * sin u),
    fun u => 2 * (exp (μ * (δ * sin u)) - 1) / μ,
    fun u => 2 * δ * cos u * exp (μ * (δ * sin u)),
    fun u => 2 * (-δ * sin u + μ * δ ^ 2 * cos u ^ 2) * exp (μ * (δ * sin u)),
    fun _ => 0, fun _ => 0,
    fun u => -(2 * (exp (μ * (δ * sin u)) - 1) / μ) / (2 * α), ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_⟩
  · intro u
    have h := ((hasDerivAt_sin u).const_mul δ).exp
    convert h using 1; ring
  · intro u
    have h1 := (hasDerivAt_cos u).const_mul δ
    have h2 := ((hasDerivAt_sin u).const_mul δ).exp
    have h := h1.mul h2
    convert h using 1; ring
  · intro u
    have h := ((((hasDerivAt_sin u).const_mul δ).const_mul μ).exp.sub_const 1).const_mul 2
    have h' := h.div_const μ
    convert h' using 1
    field_simp
  · intro u
    have h1 := (hasDerivAt_cos u).const_mul (2 * δ)
    have h2 := (((hasDerivAt_sin u).const_mul δ).const_mul μ).exp
    have h := h1.mul h2
    convert h using 1
    beta_reduce
    ring
  · intro u; exact hasDerivAt_const u 0
  · intro u; exact exp_pos _
  · intro u
    field_simp
    ring
  · intro u
    have h := hE u
    set E := 2 * (exp (μ * (δ * sin u)) - 1) / μ
    have : 6 * (-E / (2 * α)) - 12 * (0:ℝ) ^ 2 = -(3 * E / α) := by field_simp; ring
    rw [this, abs_neg, abs_div, abs_mul, abs_of_pos hα, abs_of_pos (by norm_num : (0:ℝ) < 3)]
    rw [mul_div_assoc', mul_comm α, mul_div_assoc, div_self hα.ne', mul_one]
    have : 12 * δ ≤ c := by
      have : 12 * δ * α ≤ c * α := by nlinarith [abs_nonneg β]
      exact le_of_mul_le_mul_right this hα
    linarith
  · intro u
    have h := hE u
    set E := 2 * (exp (μ * (δ * sin u)) - 1) / μ
    have : (-E / (2 * α)) - 3 * (0:ℝ) ^ 2 = -(E / (2 * α)) := by ring
    rw [this, abs_neg, abs_div, abs_of_pos (by positivity : (0:ℝ) < 2 * α)]
    rw [mul_div_assoc', div_le_iff₀ (by positivity)]
    have h1 : |β| * |E| ≤ |β| * (4 * δ) := mul_le_mul_of_nonneg_left h (abs_nonneg β)
    nlinarith [abs_nonneg β]
  · intro u
    have h := hE u
    set E := 2 * (exp (μ * (δ * sin u)) - 1) / μ
    have : 3 * (-E / (2 * α)) - 3 * (0:ℝ) ^ 2 = -(3 * E / (2 * α)) := by ring
    rw [this, abs_neg, abs_div, abs_mul, abs_of_pos (by positivity : (0:ℝ) < 2 * α),
      abs_of_pos (by norm_num : (0:ℝ) < 3)]
    rw [mul_div_assoc', div_le_iff₀ (by positivity)]
    have h1 : |β| * |E| ≤ |β| * (4 * δ) := mul_le_mul_of_nonneg_left h (abs_nonneg β)
    nlinarith [abs_nonneg β]
  · intro u
    have hexp : exp (μ * (δ * sin u)) * exp (δ * sin u) > 0 := by positivity
    have key : (2 + (2 + 2 * β / α) * (2 * (exp (μ * (δ * sin u)) - 1) / μ) - 4 * β * (0:ℝ) ^ 2) *
        ((-δ * sin u + δ ^ 2 * cos u ^ 2) * exp (δ * sin u))
        - 2 * (δ * cos u * exp (δ * sin u)) * (2 * δ * cos u * exp (μ * (δ * sin u)))
        - exp (δ * sin u) * (2 * (-δ * sin u + μ * δ ^ 2 * cos u ^ 2) * exp (μ * (δ * sin u)))
        + 4 * β * exp (δ * sin u) * (0:ℝ) ^ 2
        = -2 * (μ + 1) * (exp (μ * (δ * sin u)) * exp (δ * sin u)) * (δ * cos u) ^ 2 := by
      rw [← hμdef]
      field_simp
      ring
    rw [key]
    have : 0 ≤ -2 * (μ + 1) := by linarith
    positivity
  · have hge : ∀ t, 0 ≤ t → t / 4 ≤ ∫ u in (0:ℝ)..t, 1 / exp (δ * sin u) ^ 2 := by
      intro t ht
      have h := intervalIntegral.integral_mono_on ht (intervalIntegrable_const) (hint 0 t)
        (fun u _ => hlow u)
      rw [intervalIntegral.integral_const, smul_eq_mul] at h
      linarith
    apply tendsto_atTop_mono' atTop _ (tendsto_id.atTop_div_const (by norm_num : (0:ℝ) < 4))
    filter_upwards [eventually_ge_atTop 0] with t ht
    exact hge t ht
  · have hge : ∀ t, t ≤ 0 → -t / 4 ≤ ∫ u in t..(0:ℝ), 1 / exp (δ * sin u) ^ 2 := by
      intro t ht
      have h := intervalIntegral.integral_mono_on ht (intervalIntegrable_const) (hint t 0)
        (fun u _ => hlow u)
      rw [intervalIntegral.integral_const, smul_eq_mul] at h
      linarith
    apply tendsto_atTop_mono' atBot _ (tendsto_neg_atBot_atTop.atTop_div_const (by norm_num : (0:ℝ) < 4))
    filter_upwards [eventually_le_atBot 0] with t ht
    exact hge t ht
  · exact hψ2
  · simp
    exact hδpos.ne'

end GeneratorSharp
