import Mathlib

open MeasureTheory

/-- Logarithmic (two-dimensional Newtonian) potential of a profile `E`, with the sign of the
first-order Shapiro delay: `D = -(E ∗ log|·|)`. -/
noncomputable def Shapiro.delay (E : EuclideanSpace ℝ (Fin 2) → ℝ)
    (y : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  -∫ x, E x * Real.log ‖y - x‖

namespace ShapiroLM

abbrev P := EuclideanSpace ℝ (Fin 2)

/-- Negative part of `log ‖z‖`. -/
noncomputable def negLog (z : P) : ℝ := max 0 (-Real.log ‖z‖)

theorem negLog_nonneg (z : P) : 0 ≤ negLog z := le_max_left _ _

theorem log_ge_neg_negLog (z : P) : -negLog z ≤ Real.log ‖z‖ := by
  have := le_max_right 0 (-Real.log ‖z‖); unfold negLog; linarith

theorem integrable_negLog : Integrable negLog := by
  set g : ℝ → ℝ := fun r => max 0 (-Real.log r) with hg
  have hcont : Continuous (fun r : ℝ => max 0 (-(r * Real.log r))) :=
    continuous_const.max Real.continuous_mul_log.neg
  have h1 : IntegrableOn (fun r : ℝ => max 0 (-(r * Real.log r))) (Set.Ioc 0 1) :=
    (hcont.integrableOn_Icc).mono_set Set.Ioc_subset_Icc_self
  have h2 : IntegrableOn (fun r : ℝ => max 0 (-(r * Real.log r))) (Set.Ioi 1) := by
    refine (integrableOn_zero).congr_fun (fun r hr => ?_) measurableSet_Ioi
    have hr1 : (1:ℝ) < r := hr
    have : 0 < r * Real.log r := mul_pos (by linarith) (Real.log_pos hr1)
    rw [max_eq_left (by linarith)]
  have h3 : IntegrableOn (fun r : ℝ => max 0 (-(r * Real.log r))) (Set.Ioi 0) := by
    have := h1.union h2
    rwa [Set.Ioc_union_Ioi_eq_Ioi zero_le_one] at this
  have h4 : IntegrableOn (fun r : ℝ => r ^ (Module.finrank ℝ P - 1) • g r) (Set.Ioi 0) := by
    refine h3.congr_fun (fun r hr => ?_) measurableSet_Ioi
    have hr0 : (0:ℝ) < r := hr
    simp only [finrank_euclideanSpace, Fintype.card_fin, smul_eq_mul, hg]
    norm_num
    rw [mul_max_of_nonneg _ _ hr0.le]
    simp
  have := (integrable_fun_norm_addHaar (volume : Measure P) (f := g)).mpr h4
  exact this

theorem log_sub_bound (x y : P) (hy : 1 ≤ ‖y‖) :
    |Real.log ‖y - x‖ - Real.log ‖y‖| ≤ Real.log (1 + ‖x‖) + negLog (y - x) := by
  have hy0 : 0 < ‖y‖ := by linarith
  have hA : 0 ≤ Real.log (1 + ‖x‖) := Real.log_nonneg (by linarith [norm_nonneg x])
  have hN := negLog_nonneg (y - x)
  have htri : ‖y‖ ≤ ‖y - x‖ + ‖x‖ := by
    have := norm_add_le (y - x) x; simpa using this
  have htri2 : ‖y - x‖ ≤ ‖y‖ + ‖x‖ := norm_sub_le y x
  by_cases h : 1 ≤ ‖y - x‖
  · have hyx0 : 0 < ‖y - x‖ := by linarith
    have hup : Real.log ‖y - x‖ ≤ Real.log ‖y‖ + Real.log (1 + ‖x‖) := by
      rw [← Real.log_mul hy0.ne' (by positivity)]
      exact Real.log_le_log hyx0 (by nlinarith [norm_nonneg x])
    have hlo : Real.log ‖y‖ ≤ Real.log ‖y - x‖ + Real.log (1 + ‖x‖) := by
      rw [← Real.log_mul hyx0.ne' (by positivity)]
      exact Real.log_le_log hy0 (by nlinarith [norm_nonneg x])
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  · push Not at h
    have h1 : Real.log ‖y - x‖ ≤ 0 := Real.log_nonpos (norm_nonneg _) h.le
    have h2 := log_ge_neg_negLog (y - x)
    have h3 : 0 ≤ Real.log ‖y‖ := Real.log_nonneg hy
    have h4 : Real.log ‖y‖ ≤ Real.log (1 + ‖x‖) := Real.log_le_log hy0 (by linarith)
    exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem log_abs_bound (x y : P) :
    |Real.log ‖y - x‖| ≤ Real.log (1 + ‖x‖) + Real.log (1 + ‖y‖) + negLog (y - x) := by
  have hA : 0 ≤ Real.log (1 + ‖x‖) := Real.log_nonneg (by linarith [norm_nonneg x])
  have hB : 0 ≤ Real.log (1 + ‖y‖) := Real.log_nonneg (by linarith [norm_nonneg y])
  have hN := negLog_nonneg (y - x)
  have htri2 : ‖y - x‖ ≤ ‖y‖ + ‖x‖ := norm_sub_le y x
  by_cases h : 1 ≤ ‖y - x‖
  · have hyx0 : 0 < ‖y - x‖ := by linarith
    have h0 : 0 ≤ Real.log ‖y - x‖ := Real.log_nonneg h
    have hup : Real.log ‖y - x‖ ≤ Real.log (1 + ‖x‖) + Real.log (1 + ‖y‖) := by
      rw [← Real.log_mul (by positivity) (by positivity)]
      exact Real.log_le_log hyx0 (by nlinarith [norm_nonneg x, norm_nonneg y])
    rw [abs_of_nonneg h0]; linarith
  · push Not at h
    have h1 : Real.log ‖y - x‖ ≤ 0 := Real.log_nonpos (norm_nonneg _) h.le
    have h2 := log_ge_neg_negLog (y - x)
    rw [abs_of_nonpos h1]; linarith

end ShapiroLM

open ShapiroLM in
theorem shapiro_obstruction_logmoment :
    ∀ (E : EuclideanSpace ℝ (Fin 2) → ℝ),
      Integrable E → (∃ M, ∀ x, |E x| ≤ M) →
      Integrable (fun x => E x * Real.log (1 + ‖x‖)) → 0 < ∫ x, E x →
      (∀ y, Integrable (fun x => E x * Real.log ‖y - x‖)) ∧
      (∃ C, ∀ y, 1 ≤ ‖y‖ → Shapiro.delay E y ≤ -(∫ x, E x) * Real.log ‖y‖ + C) ∧
      (∀ (x0 : EuclideanSpace ℝ (Fin 2)) (ℓ : EuclideanSpace ℝ (Fin 2) →L[ℝ] ℝ),
        ∃ b, Shapiro.delay E (x0 + b) < Shapiro.delay E x0 + ℓ b) := by
  intro E hE ⟨M, hM⟩ hlog hQ
  have hNy : ∀ y : P, Integrable (fun x => negLog (y - x)) :=
    fun y => integrable_negLog.comp_sub_left y
  have hmeas : ∀ y : P, AEStronglyMeasurable (fun x => E x * Real.log ‖y - x‖) volume := fun y =>
    hE.aestronglyMeasurable.mul
      ((Real.measurable_log.comp (measurable_norm.comp (measurable_const.sub measurable_id))).aestronglyMeasurable)
  have hA : Integrable (fun x => |E x| * Real.log (1 + ‖x‖)) := by
    refine hlog.abs.congr (Filter.Eventually.of_forall fun x => ?_)
    simp only
    rw [abs_mul, abs_of_nonneg (Real.log_nonneg (by linarith [norm_nonneg x]))]
  have hint : ∀ y, Integrable (fun x => E x * Real.log ‖y - x‖) := by
    intro y
    refine Integrable.mono'
      (g := fun x => |E x| * Real.log (1 + ‖x‖) + |E x| * Real.log (1 + ‖y‖) + M * negLog (y - x))
      ((hA.add (hE.abs.mul_const _)).add ((hNy y).const_mul M)) (hmeas y) ?_
    refine Filter.Eventually.of_forall fun x => ?_
    rw [Real.norm_eq_abs, abs_mul]
    have hb := mul_le_mul_of_nonneg_left (log_abs_bound x y) (abs_nonneg (E x))
    have hN := negLog_nonneg (y - x)
    nlinarith [hM x, abs_nonneg (E x)]
  set Q := ∫ x, E x with hQdef
  set C := (∫ x, |E x| * Real.log (1 + ‖x‖)) + M * ∫ z, negLog z with hC
  have hii : ∀ y : P, 1 ≤ ‖y‖ → Shapiro.delay E y ≤ -Q * Real.log ‖y‖ + C := by
    intro y hy
    have key : ∀ x, E x * Real.log ‖y‖ - |E x| * Real.log (1 + ‖x‖) - M * negLog (y - x)
        ≤ E x * Real.log ‖y - x‖ := by
      intro x
      have h2 : |E x * (Real.log ‖y - x‖ - Real.log ‖y‖)|
          ≤ |E x| * (Real.log (1 + ‖x‖) + negLog (y - x)) := by
        rw [abs_mul]; exact mul_le_mul_of_nonneg_left (log_sub_bound x y hy) (abs_nonneg _)
      have h3 := (abs_le.mp h2).1
      have hN := negLog_nonneg (y - x)
      nlinarith [hM x, abs_nonneg (E x)]
    have hlowI : Integrable (fun x => E x * Real.log ‖y‖ - |E x| * Real.log (1 + ‖x‖)
        - M * negLog (y - x)) := ((hE.mul_const _).sub hA).sub ((hNy y).const_mul M)
    have hmono := integral_mono hlowI (hint y) key
    have e1 : ∫ x, (E x * Real.log ‖y‖ - |E x| * Real.log (1 + ‖x‖) - M * negLog (y - x))
        = Q * Real.log ‖y‖ - (∫ x, |E x| * Real.log (1 + ‖x‖)) - M * ∫ z, negLog z := by
      have h1 := integral_sub ((hE.mul_const (Real.log ‖y‖)).sub hA) ((hNy y).const_mul M)
      have h2 := integral_sub (hE.mul_const (Real.log ‖y‖)) hA
      have h3 : ∫ x, M * negLog (y - x) = M * ∫ z, negLog z := by
        rw [integral_const_mul, integral_sub_left_eq_self]
      simp only [Pi.sub_apply] at h1 h2
      rw [h1, h2, h3, integral_mul_const]
    rw [e1] at hmono
    unfold Shapiro.delay
    linarith
  refine ⟨hint, ⟨C, hii⟩, ?_⟩
  intro x0 ℓ
  set c := Shapiro.delay E x0 - ℓ x0 with hc
  let e0 : P := EuclideanSpace.single 0 1
  have he0 : ‖e0‖ = 1 := by simp [e0]
  obtain ⟨e, he, hℓe⟩ : ∃ e : P, ‖e‖ = 1 ∧ 0 ≤ ℓ e := by
    by_cases h : 0 ≤ ℓ e0
    · exact ⟨e0, he0, h⟩
    · refine ⟨-e0, by simpa using he0, ?_⟩
      rw [map_neg]
      linarith [not_le.mp h]
  set t := max 1 (Real.exp ((C - c) / Q) + 1) with ht
  have ht1 : 1 ≤ t := le_max_left _ _
  have ht2 : Real.exp ((C - c) / Q) < t := lt_of_lt_of_le (lt_add_one _) (le_max_right _ _)
  have htpos : 0 < t := lt_of_lt_of_le one_pos ht1
  refine ⟨t • e - x0, ?_⟩
  have hnorm : ‖t • e‖ = t := by
    rw [norm_smul, he, mul_one, Real.norm_of_nonneg htpos.le]
  have hle := hii (t • e) (by rw [hnorm]; exact ht1)
  rw [hnorm] at hle
  have hlog' : (C - c) / Q < Real.log t := by
    rw [← Real.log_exp ((C - c) / Q)]
    exact Real.log_lt_log (Real.exp_pos _) ht2
  have hlog'' : C - c < Real.log t * Q := (div_lt_iff₀ hQ).mp hlog'
  have hℓ : ℓ (t • e - x0) = t * ℓ e - ℓ x0 := by simp
  rw [add_sub_cancel, hℓ]
  nlinarith [mul_nonneg htpos.le hℓe]

/-- Non-vacuity: a profile with a power-law tail (no compact support) satisfies the hypotheses. -/
example : ∃ E : EuclideanSpace ℝ (Fin 2) → ℝ,
    Integrable E ∧ (∃ M, ∀ x, |E x| ≤ M) ∧
      Integrable (fun x => E x * Real.log (1 + ‖x‖)) ∧ 0 < ∫ x, E x ∧ ∀ x, 0 < E x := by
  have hpos : ∀ x : EuclideanSpace ℝ (Fin 2), 0 < (1 + ‖x‖) ^ (-(4:ℝ)) := fun x =>
    Real.rpow_pos_of_pos (by positivity) _
  have hI4 : Integrable (fun x : EuclideanSpace ℝ (Fin 2) => (1 + ‖x‖) ^ (-(4:ℝ))) :=
    integrable_one_add_norm (by simp; norm_num)
  have hI3 : Integrable (fun x : EuclideanSpace ℝ (Fin 2) => (1 + ‖x‖) ^ (-(3:ℝ))) :=
    integrable_one_add_norm (by simp; norm_num)
  refine ⟨fun x => (1 + ‖x‖) ^ (-(4:ℝ)), hI4, ⟨1, fun x => ?_⟩, ?_, ?_, hpos⟩
  · rw [abs_of_pos (hpos x)]
    exact Real.rpow_le_one_of_one_le_of_nonpos (by linarith [norm_nonneg x]) (by norm_num)
  · refine hI3.mono' (hI4.aestronglyMeasurable.mul
      ((Real.measurable_log.comp (measurable_const.add measurable_norm)).aestronglyMeasurable))
      (Filter.Eventually.of_forall fun x => ?_)
    have h1 : (0:ℝ) < 1 + ‖x‖ := by positivity
    have hl0 : 0 ≤ Real.log (1 + ‖x‖) := Real.log_nonneg (by linarith [norm_nonneg x])
    have hl : Real.log (1 + ‖x‖) ≤ 1 + ‖x‖ := (Real.log_le_sub_one_of_pos h1).trans (by linarith)
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hpos x).le hl0)]
    calc (1 + ‖x‖) ^ (-(4:ℝ)) * Real.log (1 + ‖x‖) ≤ (1 + ‖x‖) ^ (-(4:ℝ)) * (1 + ‖x‖) :=
          mul_le_mul_of_nonneg_left hl (hpos x).le
      _ = (1 + ‖x‖) ^ (-(3:ℝ)) := by
          rw [← Real.rpow_add_one h1.ne']; norm_num
  · refine (integral_pos_iff_support_of_nonneg (fun x => (hpos x).le) hI4).mpr ?_
    have : Function.support (fun x : EuclideanSpace ℝ (Fin 2) => (1 + ‖x‖) ^ (-(4:ℝ))) = Set.univ :=
      Set.eq_univ_of_forall fun x => (hpos x).ne'
    rw [this]; simp
