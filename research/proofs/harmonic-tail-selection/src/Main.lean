import Mathlib

open MeasureTheory Metric Real InnerProductSpace

/-- Tail-robust selection on a circle. `P` is the regular part of a gain potential, `ψ` a harmonic
part of arbitrary size (the trace-free "radiation tail"), `ℓ` a tangent-plane term. On every circle
about the centre some point `b` has total defect at least the circle average of the defect of `P`
alone: neither `ψ` nor `ℓ` can lower it in every direction. -/
theorem harmonic_tail_selection (P ψ : ℂ → ℝ) (ℓ : ℂ →L[ℝ] ℝ) (r : ℝ) (hr : 0 < r)
    (hψ : HarmonicOnNhd ψ (closedBall 0 r))
    (hP : ContinuousOn P (sphere 0 r)) :
    ∃ b ∈ sphere (0 : ℂ) r,
      circleAverage P 0 r - P 0 ≤ (P b + ψ b) - (P 0 + ψ 0) - ℓ b := by
  have hψavg : circleAverage ψ 0 r = ψ 0 := by
    have h' : HarmonicOnNhd ψ (closedBall 0 |r|) := by rwa [abs_of_pos hr]
    exact InnerProductSpace.HarmonicOnNhd.circleAverage_eq h'
  have hmem : ∀ θ : ℝ, circleMap 0 r θ ∈ sphere (0 : ℂ) r := fun θ => by
    simp [abs_of_pos hr]
  have hcm : Continuous (circleMap (0:ℂ) r) := continuous_circleMap 0 r
  have hPc : Continuous fun θ : ℝ => P (circleMap 0 r θ) :=
    hP.comp_continuous hcm hmem
  have hψc : Continuous fun θ : ℝ => ψ (circleMap 0 r θ) := by
    have h1 : ContinuousOn ψ (sphere 0 r) := fun x hx =>
      ((hψ x (sphere_subset_closedBall hx)).1.continuousAt).continuousWithinAt
    exact h1.comp_continuous hcm hmem
  have hℓc : Continuous fun θ : ℝ => ℓ (circleMap 0 r θ) := ℓ.continuous.comp hcm
  have hℓ0 : ∫ θ in (0:ℝ)..2*π, ℓ (circleMap 0 r θ) = 0 := by
    have h2 : ∀ θ : ℝ, ℓ (circleMap 0 r θ)
        = (r * ℓ 1) * Real.cos θ + (r * ℓ Complex.I) * Real.sin θ := by
      intro θ
      have h3 : circleMap (0:ℂ) r θ
          = (r * Real.cos θ) • (1:ℂ) + (r * Real.sin θ) • Complex.I := by
        apply Complex.ext <;> simp [circleMap, Complex.exp_mul_I]
      rw [h3, map_add, map_smul, map_smul]
      simp only [smul_eq_mul]; ring
    simp_rw [h2]
    rw [intervalIntegral.integral_add
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
    simp
  set f : ℝ → ℝ :=
    fun θ => P (circleMap 0 r θ) + ψ (circleMap 0 r θ) - ℓ (circleMap 0 r θ) with hf
  have hfc : Continuous f := (hPc.add hψc).sub hℓc
  have hPI : IntervalIntegrable (fun θ : ℝ => P (circleMap 0 r θ)) volume 0 (2*π) :=
    hPc.intervalIntegrable _ _
  have hψI : IntervalIntegrable (fun θ : ℝ => ψ (circleMap 0 r θ)) volume 0 (2*π) :=
    hψc.intervalIntegrable _ _
  have hℓI : IntervalIntegrable (fun θ : ℝ => ℓ (circleMap 0 r θ)) volume 0 (2*π) :=
    hℓc.intervalIntegrable _ _
  have h2π : (0:ℝ) < 2*π := by positivity
  have hint : ∫ θ in (0:ℝ)..2*π, f θ = (2*π) * (circleAverage P 0 r + ψ 0) := by
    have e1 : ∫ θ in (0:ℝ)..2*π, f θ
        = (∫ θ in (0:ℝ)..2*π, P (circleMap 0 r θ)) + (∫ θ in (0:ℝ)..2*π, ψ (circleMap 0 r θ))
          - ∫ θ in (0:ℝ)..2*π, ℓ (circleMap 0 r θ) := by
      simp only [hf]
      rw [intervalIntegral.integral_sub (hPI.add hψI) hℓI, intervalIntegral.integral_add hPI hψI]
    have e2 : (∫ θ in (0:ℝ)..2*π, P (circleMap 0 r θ)) = (2*π) * circleAverage P 0 r := by
      rw [circleAverage_def, smul_eq_mul]; field_simp
    have e3 : (∫ θ in (0:ℝ)..2*π, ψ (circleMap 0 r θ)) = (2*π) * ψ 0 := by
      rw [← hψavg, circleAverage_def, smul_eq_mul]; field_simp
    rw [e1, e2, e3, hℓ0]; ring
  set A : ℝ := circleAverage P 0 r + ψ 0 with hA
  by_contra hcon
  push_neg at hcon
  have hlt : ∀ θ : ℝ, f θ < A := by
    intro θ
    have h4 := hcon (circleMap 0 r θ) (hmem θ)
    simp only [hf, hA]; linarith
  have hstrict : ∫ θ in (0:ℝ)..2*π, f θ < ∫ θ in (0:ℝ)..2*π, (fun _ : ℝ => A) θ :=
    intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt h2π
      hfc.continuousOn continuousOn_const (fun x _ => (hlt x).le)
      ⟨0, ⟨le_refl _, h2π.le⟩, hlt 0⟩
  have hconst : ∫ θ in (0:ℝ)..2*π, (fun _ : ℝ => A) θ = (2*π) * A := by
    simp [intervalIntegral.integral_const]
  rw [hint, hconst] at hstrict
  exact lt_irrefl _ hstrict

/-- Non-vacuity: with `ψ = 0` (harmonic) and `P = ‖z‖²` the hypotheses hold. -/
example : ∃ b ∈ sphere (0 : ℂ) 1,
    circleAverage (fun z : ℂ => ‖z‖ ^ 2) 0 1 - ‖(0:ℂ)‖ ^ 2
      ≤ (‖b‖ ^ 2 + (0:ℝ)) - (‖(0:ℂ)‖ ^ 2 + 0) - (0 : ℂ →L[ℝ] ℝ) b :=
  harmonic_tail_selection (fun z : ℂ => ‖z‖ ^ 2) (fun _ => (0:ℝ)) 0 1 one_pos
    (fun x _ => by
      first
        | exact harmonicAt_const _ _
        | exact InnerProductSpace.harmonicAt_const _ _
        | exact ⟨contDiffAt_const, by simp⟩
        | exact ⟨contDiffAt_const, Filter.Eventually.of_forall (by simp)⟩)
    (by fun_prop)
