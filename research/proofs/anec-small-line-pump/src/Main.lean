import Mathlib

open Real Filter Topology Set

noncomputable section
namespace LinePump

/-- The beta > 0 analogue of `GeneratorRigid.generator_rigid` (project `anec-small-generator-rigid`) is false:
for every alpha != 0, beta > 0 and every c > 0 there is generator data (psi, e, q = psi_x, r = psi_ux, m = psi psi_xx)
satisfying every hypothesis of that theorem with beta > 0 (scalaron relation, the three literal A_small bounds, the
generator form M_uu >= 0, affine completeness at both ends) with psi_u not identically zero. -/
theorem line_pump_exists :
    ∀ (α β c : ℝ), α ≠ 0 → 0 < β → 0 < c →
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
        ∃ u, ψ1 u ≠ 0 := by
  intro α β c hα hβ hc
  set k : ℝ := min c 1 / 3 with hk
  have hmin : 0 < min c 1 := lt_min hc one_pos
  have hk0 : 0 < k := by rw [hk]; positivity
  have hk1 : k ≤ 1 / 3 := by rw [hk]; have := min_le_right c 1; linarith
  have hkc : 3 * k ≤ c := by rw [hk]; have := min_le_left c 1; linarith
  set q0 : ℝ := Real.sqrt (k / β) with hq0
  have hq0sq : β * q0 ^ 2 = k := by
    rw [hq0, Real.sq_sqrt (by positivity)]; field_simp
  have hpos : ∀ u : ℝ, 0 < 1 + k / 16 * Real.cos (2 * u) := by
    intro u; nlinarith [Real.neg_one_le_cos (2 * u), Real.cos_le_one (2 * u)]
  have hle2 : ∀ u : ℝ, 1 + k / 16 * Real.cos (2 * u) ≤ 2 := by
    intro u; nlinarith [Real.neg_one_le_cos (2 * u), Real.cos_le_one (2 * u)]
  have hcont : Continuous (fun u : ℝ => 1 / (1 + k / 16 * Real.cos (2 * u)) ^ 2) :=
    continuous_const.div (by fun_prop) (fun u => ne_of_gt (pow_pos (hpos u) 2))
  have hpt : ∀ u : ℝ, (1:ℝ) / 4 ≤ 1 / (1 + k / 16 * Real.cos (2 * u)) ^ 2 := by
    intro u
    have h1 := hpos u
    have h2 := hle2 u
    have hsq : (1 + k / 16 * Real.cos (2 * u)) ^ 2 ≤ 4 := by nlinarith
    exact one_div_le_one_div_of_le (pow_pos h1 2) hsq
  refine ⟨fun u => 1 + k / 16 * Real.cos (2 * u), fun u => -(k / 8) * Real.sin (2 * u),
    fun u => -(k / 4) * Real.cos (2 * u), fun _ => 0, fun _ => 0, fun _ => 0,
    fun u => q0 * Real.sin u, fun u => q0 * Real.cos u, fun u => 2 * (q0 * Real.sin u) ^ 2,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro u
    have h := (((hasDerivAt_id' u).const_mul 2).cos.const_mul (k / 16)).const_add 1
    convert h using 1
    ring
  · intro u
    have h := (((hasDerivAt_id' u).const_mul 2).sin.const_mul (-(k / 8)))
    convert h using 1
    ring
  · intro u; exact hasDerivAt_const u 0
  · intro u; exact hasDerivAt_const u 0
  · intro u
    have h := (Real.hasDerivAt_sin u).const_mul q0
    exact h
  · intro u; exact hpos u
  · intro u; ring
  · intro u
    have : 6 * (2 * (q0 * Real.sin u) ^ 2) - 12 * (q0 * Real.sin u) ^ 2 = 0 := by ring
    simp only [this, abs_zero, mul_zero]; exact hc.le
  · intro u
    have hx : |2 * (q0 * Real.sin u) ^ 2 - 3 * (q0 * Real.sin u) ^ 2| = q0 ^ 2 * Real.sin u ^ 2 := by
      rw [show 2 * (q0 * Real.sin u) ^ 2 - 3 * (q0 * Real.sin u) ^ 2 = -(q0 ^ 2 * Real.sin u ^ 2) by ring,
        abs_neg, abs_of_nonneg (by positivity)]
    rw [hx, abs_of_pos hβ]
    have hs := Real.sin_sq_le_one u
    have : β * (q0 ^ 2 * Real.sin u ^ 2) = k * Real.sin u ^ 2 := by rw [← hq0sq]; ring
    rw [this]; nlinarith
  · intro u
    have hx : |3 * (2 * (q0 * Real.sin u) ^ 2) - 3 * (q0 * Real.sin u) ^ 2| =
        3 * (q0 ^ 2 * Real.sin u ^ 2) := by
      rw [show 3 * (2 * (q0 * Real.sin u) ^ 2) - 3 * (q0 * Real.sin u) ^ 2 =
        3 * (q0 ^ 2 * Real.sin u ^ 2) by ring, abs_of_nonneg (by positivity)]
    rw [hx, abs_of_pos hβ]
    have hs := Real.sin_sq_le_one u
    have : β * (3 * (q0 ^ 2 * Real.sin u ^ 2)) = 3 * k * Real.sin u ^ 2 := by rw [← hq0sq]; ring
    rw [this]; nlinarith
  · intro u
    have hc2 : Real.cos (2 * u) = 2 * Real.cos u ^ 2 - 1 := Real.cos_two_mul u
    have hs : Real.sin u ^ 2 = 1 - Real.cos u ^ 2 := Real.sin_sq u
    have e1 : 4 * β * (q0 * Real.sin u) ^ 2 = 4 * k * (1 - Real.cos u ^ 2) := by
      rw [← hs, ← hq0sq]; ring
    have e2 : 4 * β * (1 + k / 16 * Real.cos (2 * u)) * (q0 * Real.cos u) ^ 2 =
        4 * k * (1 + k / 16 * Real.cos (2 * u)) * Real.cos u ^ 2 := by rw [← hq0sq]; ring
    have hC0 : 0 ≤ Real.cos u ^ 2 := sq_nonneg _
    have hC1 : Real.cos u ^ 2 ≤ 1 := Real.cos_sq_le_one u
    set C := Real.cos u ^ 2 with hC
    have key : (2 + (2 + 2 * β / α) * 0 - 4 * β * (q0 * Real.sin u) ^ 2) * (-(k / 4) * Real.cos (2 * u))
        - 2 * (-(k / 8) * Real.sin (2 * u)) * 0 - (1 + k / 16 * Real.cos (2 * u)) * 0
        + 4 * β * (1 + k / 16 * Real.cos (2 * u)) * (q0 * Real.cos u) ^ 2 =
        k * (-(1 / 4) * (2 - 4 * k + 4 * k * C) * (2 * C - 1) + 4 * C + k / 4 * C * (2 * C - 1)) := by
      rw [e2]
      have e1' : 4 * β * (q0 * Real.sin u) ^ 2 = 4 * k * (1 - C) := e1
      rw [show (2 + (2 + 2 * β / α) * 0 - 4 * β * (q0 * Real.sin u) ^ 2) =
        2 - 4 * β * (q0 * Real.sin u) ^ 2 by ring, e1', hc2]
      ring
    show 0 ≤ (2 + (2 + 2 * β / α) * 0 - 4 * β * (q0 * Real.sin u) ^ 2) * (-(k / 4) * Real.cos (2 * u))
        - 2 * (-(k / 8) * Real.sin (2 * u)) * 0 - (1 + k / 16 * Real.cos (2 * u)) * 0
        + 4 * β * (1 + k / 16 * Real.cos (2 * u)) * (q0 * Real.cos u) ^ 2
    rw [key]
    apply mul_nonneg hk0.le
    rcases le_or_gt (2 * C - 1) 0 with h | h
    · have hA : 0 ≤ 2 - 4 * k + 4 * k * C := by nlinarith
      nlinarith [mul_nonneg hA (by linarith : (0:ℝ) ≤ -(2 * C - 1)), mul_nonneg hk0.le hC0]
    · have hA : 2 - 4 * k + 4 * k * C ≤ 2 := by nlinarith
      nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ 2 - (2 - 4 * k + 4 * k * C)) h.le,
        mul_nonneg hk0.le hC0, mul_nonneg (mul_nonneg hk0.le hC0) h.le]
  · have hmono : ∀ᶠ t in atTop, t / 4 ≤ ∫ u in (0:ℝ)..t, 1 / (1 + k / 16 * Real.cos (2 * u)) ^ 2 := by
      filter_upwards [eventually_ge_atTop 0] with t ht
      have h := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume) (f := fun _ => (1:ℝ) / 4) ht (continuous_const.intervalIntegrable 0 t)
        (hcont.intervalIntegrable 0 t) (fun u _ => hpt u)
      simp only [intervalIntegral.integral_const, smul_eq_mul, sub_zero] at h
      linarith
    exact tendsto_atTop_mono' atTop hmono (tendsto_id.atTop_div_const (by norm_num))
  · have hmono : ∀ᶠ t in atBot, -t / 4 ≤ ∫ u in t..(0:ℝ), 1 / (1 + k / 16 * Real.cos (2 * u)) ^ 2 := by
      filter_upwards [eventually_le_atBot 0] with t ht
      have h := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume) (f := fun _ => (1:ℝ) / 4) ht (continuous_const.intervalIntegrable t 0)
        (hcont.intervalIntegrable t 0) (fun u _ => hpt u)
      simp only [intervalIntegral.integral_const, smul_eq_mul, zero_sub] at h
      linarith
    exact tendsto_atTop_mono' atBot hmono (tendsto_neg_atBot_atTop.atTop_div_const (by norm_num))
  · refine ⟨π / 4, ?_⟩
    show -(k / 8) * Real.sin (2 * (π / 4)) ≠ 0
    rw [show 2 * (π / 4) = π / 2 by ring, Real.sin_pi_div_two]
    intro h; linarith

end LinePump
