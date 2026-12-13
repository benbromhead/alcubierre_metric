import Mathlib

open MeasureTheory Set Filter

/-- Line rigidity in the scalaron-dressed variable u (growth.md sec. 6, Theorem U-LINE).
Along a null line t ↦ x0 + t k of g = psi^-2 eta: u = psi (1+e)^(-1/2) with u1 = u', u2 = u'';
by Theorem U, NEC and a non-positive b-pump give u'' ≥ beta * w^2 with w = sqrt(psi) e';
1 + e ≥ kappa^2 gives psi ≥ kappa * u; affine completeness of the line in both directions is
non-integrability of psi^-2 on each half-line. Conclusion: u' ≡ 0 and w ≡ 0. -/
theorem u_line_rigid (u u1 u2 psi w : ℝ → ℝ) (kappa beta : ℝ) (hkappa : 0 < kappa)
    (hbeta : 0 < beta)
    (hu : ∀ t, HasDerivAt u (u1 t) t) (hu1 : ∀ t, HasDerivAt u1 (u2 t) t)
    (hpos : ∀ t, 0 < u t) (hpsi_cont : Continuous psi) (hpsi : ∀ t, kappa * u t ≤ psi t)
    (hconv : ∀ t, beta * w t ^ 2 ≤ u2 t)
    (hcomp_fut : ¬ IntegrableOn (fun t => (psi t ^ 2)⁻¹) (Ici 0))
    (hcomp_past : ¬ IntegrableOn (fun t => (psi t ^ 2)⁻¹) (Iic 0)) :
    (∀ t, u1 t = 0) ∧ (∀ t, w t = 0) := by
  have hpsipos : ∀ t, 0 < psi t := fun t => lt_of_lt_of_le (mul_pos hkappa (hpos t)) (hpsi t)
  have hu2nn : ∀ t, 0 ≤ u2 t := fun t => le_trans (mul_nonneg hbeta.le (sq_nonneg _)) (hconv t)
  have hmono : Monotone u1 := by
    apply monotone_of_deriv_nonneg (fun t => (hu1 t).differentiableAt)
    intro t; rw [(hu1 t).deriv]; exact hu2nn t
  have hcontf : Continuous (fun t => (psi t ^ 2)⁻¹) :=
    (hpsi_cont.pow 2).inv₀ (fun t => pow_ne_zero 2 (hpsipos t).ne')
  have hmaj : Integrable (fun t : ℝ => (1 + ‖t‖) ^ (-(2:ℝ))) := by
    apply integrable_one_add_norm; norm_num
  -- a linear lower bound psi ≥ c (1 + |t|) on a closed half-line gives integrability there
  have hbound : ∀ (c : ℝ) (S : Set ℝ), MeasurableSet S → 0 < c →
      (∀ t ∈ S, c * (1 + |t|) ≤ psi t) → IntegrableOn (fun t => (psi t ^ 2)⁻¹) S := by
    intro c S hS hc hlow
    refine Integrable.mono' ((hmaj.const_mul (c ^ 2)⁻¹).integrableOn)
      hcontf.aestronglyMeasurable ?_
    refine ae_restrict_of_forall_mem hS (fun t ht => ?_)
    have h1 : 0 < 1 + |t| := by positivity
    have h2 : 0 < c * (1 + |t|) := mul_pos hc h1
    have h3 : (c * (1 + |t|)) ^ 2 ≤ psi t ^ 2 := by
      have := hlow t ht
      exact pow_le_pow_left₀ h2.le this 2
    rw [Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (pow_pos (hpsipos t) 2)), Real.norm_eq_abs,
      Real.rpow_neg h1.le, Real.rpow_two]
    calc (psi t ^ 2)⁻¹ ≤ ((c * (1 + |t|)) ^ 2)⁻¹ := inv_anti₀ (pow_pos h2 2) h3
      _ = (c ^ 2)⁻¹ * ((1 + |t|) ^ 2)⁻¹ := by rw [mul_pow, mul_inv]
  have hu1_zero : ∀ t, u1 t = 0 := by
    intro t0
    by_contra hne
    rcases lt_or_gt_of_ne hne with hneg | hposd
    · -- past end: u grows linearly as t → -∞
      set d := -u1 t0 with hd
      have hdpos : 0 < d := by linarith
      have hanti : AntitoneOn (fun t => u t + d * t) (Iic t0) := by
        apply antitoneOn_of_deriv_nonpos (convex_Iic t0)
        · exact (continuous_iff_continuousAt.mpr
            (fun t => ((hu t).add ((hasDerivAt_id' t).const_mul d)).continuousAt)).continuousOn
        · intro t _; exact ((hu t).add ((hasDerivAt_id' t).const_mul d)).differentiableAt.differentiableWithinAt
        · intro t ht
          rw [interior_Iic] at ht
          have hD : HasDerivAt (fun s => u s + d * s) (u1 t + d * 1) t :=
            (hu t).add ((hasDerivAt_id' t).const_mul d)
          rw [hD.deriv]
          have := hmono (le_of_lt ht)
          simp only [mul_one]
          linarith
      have hlin : ∀ t ≤ t0, u t0 + d * (t0 - t) ≤ u t := by
        intro t ht
        have := hanti (mem_Iic.mpr ht) (mem_Iic.mpr le_rfl) ht
        simp only at this
        nlinarith
      set m0 := min (u t0) d with hm0
      have hm0pos : 0 < m0 := lt_min (hpos t0) hdpos
      set c := kappa * m0 / (1 + |t0|) with hc
      have hcpos : 0 < c := by positivity
      apply hcomp_past
      have hI1 : IntegrableOn (fun t => (psi t ^ 2)⁻¹) (Iic (min t0 0)) := by
        apply hbound c _ measurableSet_Iic hcpos
        intro t ht
        rw [mem_Iic] at ht
        have ht0 : t ≤ t0 := le_trans ht (min_le_left _ _)
        have ht00 : t ≤ 0 := le_trans ht (min_le_right _ _)
        have hA : m0 * (1 + (t0 - t)) ≤ u t0 + d * (t0 - t) := by
          have := min_le_left (u t0) d
          have := min_le_right (u t0) d
          nlinarith
        have hB : 1 + |t| ≤ (1 + (t0 - t)) * (1 + |t0|) := by
          rw [abs_of_nonpos ht00]
          have := le_abs_self t0
          have := neg_abs_le t0
          have := abs_nonneg t0
          nlinarith
        have h1 : 0 < 1 + |t0| := by positivity
        have key : c * (1 + |t|) ≤ kappa * (u t0 + d * (t0 - t)) := by
          rw [hc, div_mul_eq_mul_div, div_le_iff₀ h1]
          have := mul_le_mul_of_nonneg_left hB (mul_nonneg hkappa.le hm0pos.le)
          nlinarith [mul_le_mul_of_nonneg_left hA hkappa.le]
        exact le_trans key (le_trans (mul_le_mul_of_nonneg_left (hlin t ht0) hkappa.le) (hpsi t))
      have hI2 : IntegrableOn (fun t => (psi t ^ 2)⁻¹) (Icc (min t0 0) 0) := hcontf.integrableOn_Icc
      refine (hI1.union hI2).mono_set ?_
      intro t ht
      rw [mem_Iic] at ht
      by_cases h : t ≤ min t0 0
      · exact Or.inl h
      · exact Or.inr ⟨le_of_lt (not_le.mp h), ht⟩
    · -- future end: u grows linearly as t → +∞
      set d := u1 t0 with hd
      have hmon : MonotoneOn (fun t => u t - d * t) (Ici t0) := by
        apply monotoneOn_of_deriv_nonneg (convex_Ici t0)
        · exact (continuous_iff_continuousAt.mpr
            (fun t => ((hu t).sub ((hasDerivAt_id' t).const_mul d)).continuousAt)).continuousOn
        · intro t _; exact ((hu t).sub ((hasDerivAt_id' t).const_mul d)).differentiableAt.differentiableWithinAt
        · intro t ht
          rw [interior_Ici] at ht
          have hD : HasDerivAt (fun s => u s - d * s) (u1 t - d * 1) t :=
            (hu t).sub ((hasDerivAt_id' t).const_mul d)
          rw [hD.deriv]
          have := hmono (le_of_lt ht)
          simp only [mul_one]
          linarith
      have hlin : ∀ t ≥ t0, u t0 + d * (t - t0) ≤ u t := by
        intro t ht
        have := hmon (mem_Ici.mpr le_rfl) (mem_Ici.mpr ht) ht
        simp only at this
        nlinarith
      set m0 := min (u t0) d with hm0
      have hm0pos : 0 < m0 := lt_min (hpos t0) hposd
      set c := kappa * m0 / (1 + |t0|) with hc
      have hcpos : 0 < c := by positivity
      apply hcomp_fut
      have hI1 : IntegrableOn (fun t => (psi t ^ 2)⁻¹) (Ici (max t0 0)) := by
        apply hbound c _ measurableSet_Ici hcpos
        intro t ht
        rw [mem_Ici] at ht
        have ht0 : t0 ≤ t := le_trans (le_max_left _ _) ht
        have ht00 : 0 ≤ t := le_trans (le_max_right _ _) ht
        have hA : m0 * (1 + (t - t0)) ≤ u t0 + d * (t - t0) := by
          have := min_le_left (u t0) d
          have := min_le_right (u t0) d
          nlinarith
        have hB : 1 + |t| ≤ (1 + (t - t0)) * (1 + |t0|) := by
          rw [abs_of_nonneg ht00]
          have := le_abs_self t0
          have := neg_abs_le t0
          have := abs_nonneg t0
          nlinarith
        have h1 : 0 < 1 + |t0| := by positivity
        have key : c * (1 + |t|) ≤ kappa * (u t0 + d * (t - t0)) := by
          rw [hc, div_mul_eq_mul_div, div_le_iff₀ h1]
          have := mul_le_mul_of_nonneg_left hB (mul_nonneg hkappa.le hm0pos.le)
          nlinarith [mul_le_mul_of_nonneg_left hA hkappa.le]
        exact le_trans key (le_trans (mul_le_mul_of_nonneg_left (hlin t ht0) hkappa.le) (hpsi t))
      have hI2 : IntegrableOn (fun t => (psi t ^ 2)⁻¹) (Icc 0 (max t0 0)) := hcontf.integrableOn_Icc
      refine (hI2.union hI1).mono_set ?_
      intro t ht
      rw [mem_Ici] at ht
      by_cases h : t ≤ max t0 0
      · exact Or.inl ⟨ht, h⟩
      · exact Or.inr (le_of_lt (not_le.mp h))
  refine ⟨hu1_zero, fun t => ?_⟩
  have hz : u1 = fun _ => 0 := funext hu1_zero
  have hd2 : u2 t = 0 := by
    have h := (hu1 t).deriv
    rw [hz, deriv_const] at h
    exact h.symm
  have : beta * w t ^ 2 ≤ 0 := hd2 ▸ hconv t
  have hw2 : w t ^ 2 ≤ 0 := by nlinarith [sq_nonneg (w t)]
  exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp (le_antisymm hw2 (sq_nonneg _))
