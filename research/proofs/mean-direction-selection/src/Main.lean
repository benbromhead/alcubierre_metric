import Mathlib

open MeasureTheory Filter Topology Real Set

/-- Direction selection used in Theorem 3 (tail-robust rival criterion). `G n θ` is the truncated
second-order gain of the rival at the `n`-th baseline in the direction `θ`. Nothing is assumed
about any fixed direction (the gains may diverge as `n → ∞`). If the circle means converge to
`A > 0`, then for all large `n` some direction has gain exactly equal to the mean, and that gain
exceeds `A / 2`. -/
theorem mean_direction_selection (G : ℕ → ℝ → ℝ) (A : ℝ) (hA : 0 < A)
    (hG : ∀ n, Continuous (G n))
    (hmean : Tendsto (fun n => (2 * π)⁻¹ * ∫ θ in (0:ℝ)..2 * π, G n θ) atTop (𝓝 A)) :
    ∀ᶠ n in atTop, ∃ θ ∈ Icc (0:ℝ) (2 * π),
      G n θ = (2 * π)⁻¹ * ∫ θ in (0:ℝ)..2 * π, G n θ ∧ A / 2 < G n θ := by
  have h1 : ∀ᶠ n in atTop, A / 2 < (2 * π)⁻¹ * ∫ θ in (0:ℝ)..2 * π, G n θ :=
    hmean.eventually (lt_mem_nhds (by linarith))
  filter_upwards [h1] with n hn
  have h2π : (0:ℝ) < 2 * π := by positivity
  set F : ℝ → ℝ := fun x => ∫ θ in (0:ℝ)..x, G n θ with hF
  have hder : ∀ x : ℝ, HasDerivAt F (G n x) x := fun x =>
    intervalIntegral.integral_hasDerivAt_right ((hG n).intervalIntegrable _ _)
      ((hG n).stronglyMeasurableAtFilter _ _) (hG n).continuousAt
  have hFc : ContinuousOn F (Icc 0 (2 * π)) := fun x _ =>
    (hder x).continuousAt.continuousWithinAt
  obtain ⟨c, hc, hceq⟩ := exists_hasDerivAt_eq_slope F (G n) h2π hFc (fun x _ => hder x)
  have hval : G n c = (2 * π)⁻¹ * ∫ θ in (0:ℝ)..2 * π, G n θ := by
    rw [hceq]; simp only [hF, intervalIntegral.integral_same, sub_zero]
    field_simp
  exact ⟨c, Ioo_subset_Icc_self hc, hval, by rw [hval]; exact hn⟩

/-- Non-vacuity: constant gains with a divergent harmonic-type part `n * cos θ`. -/
example : ∀ᶠ n : ℕ in atTop, ∃ θ ∈ Icc (0:ℝ) (2 * π),
    (1 + (n:ℝ) * Real.cos θ) = (2 * π)⁻¹ * ∫ θ in (0:ℝ)..2 * π, (1 + (n:ℝ) * Real.cos θ)
      ∧ (1:ℝ) / 2 < 1 + (n:ℝ) * Real.cos θ := by
  refine mean_direction_selection (fun n θ => 1 + (n:ℝ) * Real.cos θ) 1 one_pos
    (fun n => by fun_prop) ?_
  have : ∀ n : ℕ, (2 * π)⁻¹ * ∫ θ in (0:ℝ)..2 * π, (1 + (n:ℝ) * Real.cos θ) = 1 := by
    intro n
    rw [intervalIntegral.integral_add (by simp) (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul]
    simp
    field_simp
  simp only [this]
  exact tendsto_const_nhds
