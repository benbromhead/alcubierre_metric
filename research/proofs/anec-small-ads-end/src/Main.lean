import Mathlib

open Set

namespace AdsEndDistance

/-- Finite AdS-type slice ends are at infinite proper distance (small12 sec. 11). If `0 < psi x <= L (b - x)` on `[a, b)`
(the literal A_small slope bound `|psi_x| <= L` with `psi -> 0` at the end `b`) and `psi` is continuous there, then the proper
distance `int_a^t dx / psi` exceeds every bound before `b`. -/
theorem ads_end_infinite :
    ∀ (L a b : ℝ) (ψ : ℝ → ℝ), 0 < L → a < b → ContinuousOn ψ (Ico a b) →
      (∀ x ∈ Ico a b, 0 < ψ x ∧ ψ x ≤ L * (b - x)) →
      ∀ M : ℝ, ∃ t ∈ Ioo a b, M ≤ ∫ x in a..t, 1 / ψ x := by
  intro L a b ψ hL hab hcont hψ M
  set M' : ℝ := max M 0 with hM'
  set t : ℝ := b - (b - a) * Real.exp (-(L * M')) with ht
  have hexp_pos : 0 < Real.exp (-(L * M')) := Real.exp_pos _
  have hexp_le : Real.exp (-(L * M')) ≤ 1 := by
    rw [Real.exp_le_one_iff]; have : 0 ≤ M' := le_max_right _ _; nlinarith
  have hta : a ≤ t := by rw [ht]; nlinarith
  have htb : t < b := by rw [ht]; nlinarith
  rcases eq_or_lt_of_le hta with hta' | hta'
  · -- t = a only if M' = 0; use a point closer to b
    refine ⟨(a + b) / 2, ⟨by linarith, by linarith⟩, ?_⟩
    have hM0 : M' = 0 := by
      have h1 : (b - a) * Real.exp (-(L * M')) = b - a := by linarith
      have h2 : Real.exp (-(L * M')) = 1 := by
        have hba : b - a ≠ 0 := by linarith
        field_simp at h1 ⊢; nlinarith
      have := Real.exp_eq_one_iff _ |>.mp h2
      have hLM : L * M' = 0 := by linarith
      rcases mul_eq_zero.mp hLM with h | h
      · linarith
      · exact h
    have hMle : M ≤ 0 := by have := le_max_left M 0; rw [← hM'] at this; linarith
    have hsub : Icc a ((a + b) / 2) ⊆ Ico a b := fun x hx => ⟨hx.1, by linarith [hx.2]⟩
    have hint : 0 ≤ ∫ x in a..(a + b) / 2, 1 / ψ x := by
      apply intervalIntegral.integral_nonneg (by linarith)
      intro x hx; exact le_of_lt (one_div_pos.mpr (hψ x (hsub hx)).1)
    linarith
  · refine ⟨t, ⟨hta', htb⟩, ?_⟩
    have hsub : Icc a t ⊆ Ico a b := fun x hx => ⟨hx.1, by linarith [hx.2]⟩
    have hint1 : IntervalIntegrable (fun x => 1 / ψ x) MeasureTheory.volume a t := by
      apply ContinuousOn.intervalIntegrable
      rw [uIcc_of_le hta]
      exact (continuousOn_const.div (hcont.mono hsub) (fun x hx => ((hψ x (hsub hx)).1).ne'))
    have hcont2 : ContinuousOn (fun x => 1 / (L * (b - x))) (uIcc a t) := by
      rw [uIcc_of_le hta]
      apply continuousOn_const.div (by fun_prop)
      intro x hx
      have : 0 < b - x := by linarith [hx.2]
      exact (mul_pos hL this).ne'
    have hint2 : IntervalIntegrable (fun x => 1 / (L * (b - x))) MeasureTheory.volume a t :=
      hcont2.intervalIntegrable
    have hmono : ∫ x in a..t, 1 / (L * (b - x)) ≤ ∫ x in a..t, 1 / ψ x := by
      apply intervalIntegral.integral_mono_on hta hint2 hint1
      intro x hx
      have h := hψ x (hsub hx)
      exact one_div_le_one_div_of_le h.1 h.2
    have hFTC : ∫ x in a..t, 1 / (L * (b - x)) = (fun y => -(Real.log (b - y)) / L) t - (fun y => -(Real.log (b - y)) / L) a := by
      refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun y => -(Real.log (b - y)) / L)
        (f' := fun x => 1 / (L * (b - x))) ?_ hint2
      · intro x hx
        rw [uIcc_of_le hta] at hx
        have hpos : 0 < b - x := by linarith [hx.2]
        have h1 : HasDerivAt (fun y => b - y) (-1) x := by
          simpa using (hasDerivAt_id x).const_sub b
        have h2 := (h1.log hpos.ne').neg.div_const L
        convert h2 using 1
        field_simp
    have hlog : Real.log (b - t) = Real.log (b - a) - L * M' := by
      have : b - t = (b - a) * Real.exp (-(L * M')) := by rw [ht]; ring
      rw [this, Real.log_mul (by linarith) hexp_pos.ne', Real.log_exp]; ring
    have hval : (-(Real.log (b - t)) / L) - (-(Real.log (b - a)) / L) = M' := by
      rw [hlog]; field_simp; ring
    have hMM : M ≤ M' := le_max_left _ _
    simp only at hFTC
    linarith [hmono, hFTC, hval]

end AdsEndDistance
