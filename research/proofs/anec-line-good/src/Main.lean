import Mathlib

open MeasureTheory Set Filter

/-- Key tail bound: if |f f1| ≥ δ > 0 on [X0, ∞) then f⁻² is integrable on (X0, ∞). -/
theorem key_tail (f f1 f2 : ℝ → ℝ)
    (hf : ∀ t, HasDerivAt f (f1 t) t) (hf1 : ∀ t, HasDerivAt f1 (f2 t) t) (hf2 : Continuous f2)
    (hpos : ∀ t, 0 < f t) (hint : IntegrableOn (fun t => f t * f2 t) (Ioi 0))
    (X0 δ : ℝ) (hX0 : 0 ≤ X0) (hδ : 0 < δ) (hF : ∀ t, X0 ≤ t → δ ≤ |f t * f1 t|) :
    IntegrableOn (fun t => (f t ^ 2)⁻¹) (Ioi X0) := by
  have fc : Continuous f := continuous_iff_continuousAt.mpr fun t => (hf t).continuousAt
  have f1c : Continuous f1 := continuous_iff_continuousAt.mpr fun t => (hf1 t).continuousAt
  set F : ℝ → ℝ := fun t => f t * f1 t with hFdef
  set F' : ℝ → ℝ := fun t => f1 t * f1 t + f t * f2 t with hF'def
  have hFd : ∀ t, HasDerivAt F (F' t) t := fun t => (hf t).mul (hf1 t)
  have Fc : Continuous F := fc.mul f1c
  have F'c : Continuous F' := (f1c.mul f1c).add (fc.mul hf2)
  have hFne : ∀ t, X0 ≤ t → F t ≠ 0 := fun t ht h => by
    have := hF t ht; rw [show f t * f1 t = F t from rfl, h, abs_zero] at this; linarith
  set B : ℝ := ∫ t in Ioi 0, |f t * f2 t| with hB
  have hBabs : IntegrableOn (fun t => |f t * f2 t|) (Ioi 0) := hint.abs
  have hcont : Continuous (fun t => (f t ^ 2)⁻¹) :=
    (fc.pow 2).inv₀ (fun t => pow_ne_zero 2 (hpos t).ne')
  refine integrableOn_Ioi_of_intervalIntegral_norm_bounded (2 / δ + B / δ ^ 2) X0
    (fun i => (hcont.integrableOn_Icc).mono_set Ioc_subset_Icc_self) tendsto_id ?_
  filter_upwards [eventually_ge_atTop X0] with X hX
  simp only [id]
  have hnorm : ∀ t, ‖(f t ^ 2)⁻¹‖ = (f t ^ 2)⁻¹ := fun t =>
    Real.norm_of_nonneg (inv_nonneg.mpr (sq_nonneg _))
  simp_rw [hnorm]
  -- pointwise bound on [X0, X]
  have hpt : ∀ t ∈ Icc X0 X, (f t ^ 2)⁻¹ ≤ F' t / F t ^ 2 + |f t * f2 t| / δ ^ 2 := by
    intro t ht
    have hFt := hFne t ht.1
    have hδt := hF t ht.1
    have hft := hpos t
    have hF2 : 0 < F t ^ 2 := by positivity
    have e1 : (f t ^ 2)⁻¹ = f1 t * f1 t / F t ^ 2 := by
      rw [show F t = f t * f1 t from rfl]
      have : f1 t ≠ 0 := by
        intro h; apply hFt; rw [show F t = f t * f1 t from rfl, h, mul_zero]
      field_simp
    rw [e1]
    have h2 : -(f t * f2 t) / F t ^ 2 ≤ |f t * f2 t| / δ ^ 2 := by
      have hδ2 : δ ^ 2 ≤ F t ^ 2 := by
        have : δ ≤ |F t| := hδt
        nlinarith [abs_nonneg (F t), sq_abs (F t)]
      calc -(f t * f2 t) / F t ^ 2 ≤ |f t * f2 t| / F t ^ 2 :=
            div_le_div_of_nonneg_right (neg_le_abs _) hF2.le
        _ ≤ |f t * f2 t| / δ ^ 2 := div_le_div_of_nonneg_left (abs_nonneg _) (by positivity) hδ2
    have : f1 t * f1 t / F t ^ 2 = F' t / F t ^ 2 + (-(f t * f2 t)) / F t ^ 2 := by
      rw [show F' t = f1 t * f1 t + f t * f2 t from rfl]; ring
    rw [this]; linarith
  have hderiv : ∀ t ∈ uIcc X0 X, HasDerivAt (fun s => -(F s)⁻¹) (F' t / F t ^ 2) t := by
    intro t ht
    rw [uIcc_of_le hX] at ht
    have := ((hFd t).inv (hFne t ht.1)).neg
    convert this using 1
    ring
  have hI1 : ∫ t in X0..X, F' t / F t ^ 2 = -(F X)⁻¹ + (F X0)⁻¹ := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv]
    · ring
    · apply ContinuousOn.intervalIntegrable
      apply ContinuousOn.div F'c.continuousOn (Fc.pow 2).continuousOn
      intro t ht; rw [uIcc_of_le hX] at ht; exact pow_ne_zero 2 (hFne t ht.1)
  have hI2 : ∫ t in X0..X, |f t * f2 t| ≤ B := by
    rw [intervalIntegral.integral_of_le hX]
    apply setIntegral_mono_set hBabs
    · exact Eventually.of_forall (fun t => abs_nonneg _)
    · exact Eventually.of_forall (fun t ht => lt_of_le_of_lt hX0 ht.1)
  have hinvb : ∀ t, X0 ≤ t → |(F t)⁻¹| ≤ 1 / δ := by
    intro t ht
    rw [abs_inv, one_div]
    exact inv_anti₀ hδ (hF t ht)
  calc ∫ t in X0..X, (f t ^ 2)⁻¹
      ≤ ∫ t in X0..X, (F' t / F t ^ 2 + |f t * f2 t| / δ ^ 2) := by
        apply intervalIntegral.integral_mono_on hX (hcont.intervalIntegrable _ _)
        · apply IntervalIntegrable.add
          · apply ContinuousOn.intervalIntegrable
            apply ContinuousOn.div F'c.continuousOn (Fc.pow 2).continuousOn
            intro t ht; rw [uIcc_of_le hX] at ht; exact pow_ne_zero 2 (hFne t ht.1)
          · exact ((continuous_abs.comp (fc.mul hf2)).div_const _).intervalIntegrable _ _
        · exact hpt
    _ = (-(F X)⁻¹ + (F X0)⁻¹) + (∫ t in X0..X, |f t * f2 t|) / δ ^ 2 := by
        rw [intervalIntegral.integral_add, hI1, intervalIntegral.integral_div]
        · apply ContinuousOn.intervalIntegrable
          apply ContinuousOn.div F'c.continuousOn (Fc.pow 2).continuousOn
          intro t ht; rw [uIcc_of_le hX] at ht; exact pow_ne_zero 2 (hFne t ht.1)
        · exact ((continuous_abs.comp (fc.mul hf2)).div_const _).intervalIntegrable _ _
    _ ≤ 2 / δ + B / δ ^ 2 := by
        have a1 := hinvb X hX
        have a2 := hinvb X0 le_rfl
        have a3 : (∫ t in X0..X, |f t * f2 t|) / δ ^ 2 ≤ B / δ ^ 2 :=
          div_le_div_of_nonneg_right hI2 (by positivity)
        have b1 := neg_abs_le (F X)⁻¹
        have b2 := le_abs_self (F X0)⁻¹
        have b3 := neg_le_abs (F X)⁻¹
        have b4 : 2 / δ = 1 / δ + 1 / δ := by ring
        linarith

/-- One half-line: f1² is integrable on (0, ∞) and f f1 → 0. -/
theorem half_line (f f1 f2 : ℝ → ℝ)
    (hf : ∀ t, HasDerivAt f (f1 t) t) (hf1 : ∀ t, HasDerivAt f1 (f2 t) t) (hf2 : Continuous f2)
    (hpos : ∀ t, 0 < f t) (hint : IntegrableOn (fun t => f t * f2 t) (Ioi 0))
    (hc : ¬ IntegrableOn (fun t => (f t ^ 2)⁻¹) (Ioi 0)) :
    IntegrableOn (fun t => f1 t ^ 2) (Ioi 0) ∧ Tendsto (fun t => f t * f1 t) atTop (nhds 0) := by
  have fc : Continuous f := continuous_iff_continuousAt.mpr fun t => (hf t).continuousAt
  have f1c : Continuous f1 := continuous_iff_continuousAt.mpr fun t => (hf1 t).continuousAt
  have hcont : Continuous (fun t => (f t ^ 2)⁻¹) :=
    (fc.pow 2).inv₀ (fun t => pow_ne_zero 2 (hpos t).ne')
  -- integrability on (X1, ∞) upgrades to (0, ∞)
  have upgrade : ∀ X1, 0 ≤ X1 → IntegrableOn (fun t => (f t ^ 2)⁻¹) (Ioi X1) →
      IntegrableOn (fun t => (f t ^ 2)⁻¹) (Ioi 0) := by
    intro X1 hX1 h
    refine ((hcont.integrableOn_Icc (a := 0) (b := X1)).union h).mono_set ?_
    intro t ht
    by_cases h' : t ≤ X1
    · exact Or.inl ⟨le_of_lt ht, h'⟩
    · exact Or.inr (lt_of_not_ge h')
  set F : ℝ → ℝ := fun t => f t * f1 t with hFdef
  have hFd : ∀ t, HasDerivAt F (f1 t * f1 t + f t * f2 t) t := fun t => (hf t).mul (hf1 t)
  have hJ := intervalIntegral_tendsto_integral_Ioi (μ := volume) 0 hint tendsto_id
  set IJ := ∫ t in Ioi 0, f t * f2 t
  have hsplit : ∀ X, F X = F 0 + (∫ t in (0:ℝ)..X, f1 t ^ 2) + ∫ t in (0:ℝ)..X, f t * f2 t := by
    intro X
    have iA : IntervalIntegrable (fun t => f1 t * f1 t) volume 0 X :=
      (f1c.mul f1c).intervalIntegrable _ _
    have iB : IntervalIntegrable (fun t => f t * f2 t) volume 0 X :=
      (fc.mul hf2).intervalIntegrable _ _
    have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := X)
      (fun t _ => hFd t) (iA.add iB)
    rw [intervalIntegral.integral_add iA iB] at h
    simp only [← sq] at h
    linarith
  by_cases hQ : IntegrableOn (fun t => f1 t ^ 2) (Ioi 0)
  · refine ⟨hQ, ?_⟩
    have hQt := intervalIntegral_tendsto_integral_Ioi (μ := volume) 0 hQ tendsto_id
    set L := F 0 + ((∫ t in Ioi 0, f1 t ^ 2) + IJ) with hL
    have hFt : Tendsto F atTop (nhds L) := by
      have := (tendsto_const_nhds (x := F 0)).add (hQt.add hJ)
      refine this.congr' (Eventually.of_forall fun X => ?_)
      simp only [id]; rw [hsplit X]; ring
    by_contra hne
    have hL0 : L ≠ 0 := fun h => hne (h ▸ hFt)
    have hev : ∀ᶠ X in atTop, |F X - L| < |L| / 2 := by
      have := (Metric.tendsto_nhds.mp hFt) (|L| / 2) (by positivity)
      filter_upwards [this] with X hX; rwa [Real.dist_eq] at hX
    obtain ⟨X1, hX1⟩ := eventually_atTop.mp hev
    apply hc
    apply upgrade (max X1 0) (le_max_right _ _)
    apply key_tail f f1 f2 hf hf1 hf2 hpos hint (max X1 0) (|L| / 2) (le_max_right _ _)
      (by positivity)
    intro t ht
    have h1 := hX1 t (le_trans (le_max_left _ _) ht)
    have h2 := abs_sub_abs_le_abs_sub L (F t)
    rw [abs_sub_comm] at h2
    show |L| / 2 ≤ |F t|
    linarith
  · exfalso
    -- the partial integrals of f1² are unbounded
    have hunb : ∀ M : ℝ, ∃ X, 0 ≤ X ∧ M < ∫ t in (0:ℝ)..X, f1 t ^ 2 := by
      intro M
      by_contra hcon
      push Not at hcon
      apply hQ
      refine integrableOn_Ioi_of_intervalIntegral_norm_bounded M 0
        (fun i => ((f1c.pow 2).integrableOn_Icc).mono_set Ioc_subset_Icc_self) tendsto_id ?_
      filter_upwards [eventually_ge_atTop 0] with X hX
      simp only [id, Real.norm_eq_abs, abs_pow, sq_abs]
      exact hcon X hX
    have hmono : ∀ X Y, X ≤ Y → (∫ t in (0:ℝ)..X, f1 t ^ 2) ≤ ∫ t in (0:ℝ)..Y, f1 t ^ 2 := by
      intro X Y hXY
      have i1 : IntervalIntegrable (fun t => f1 t ^ 2) volume 0 X := (f1c.pow 2).intervalIntegrable _ _
      have i2 : IntervalIntegrable (fun t => f1 t ^ 2) volume X Y := (f1c.pow 2).intervalIntegrable _ _
      rw [← intervalIntegral.integral_add_adjacent_intervals i1 i2]
      have : 0 ≤ ∫ t in X..Y, f1 t ^ 2 :=
        intervalIntegral.integral_nonneg hXY (fun t _ => sq_nonneg _)
      linarith
    have hev : ∀ᶠ X in atTop, IJ - 1 < ∫ t in (0:ℝ)..X, f t * f2 t := by
      have := (Metric.tendsto_nhds.mp hJ) 1 one_pos
      filter_upwards [this] with X hX
      rw [Real.dist_eq] at hX
      simp only [id] at hX
      linarith [neg_abs_le ((∫ t in (0:ℝ)..X, f t * f2 t) - IJ)]
    obtain ⟨X2, hX2⟩ := eventually_atTop.mp hev
    obtain ⟨X0, hX0, hQX0⟩ := hunb (1 - F 0 - (IJ - 1))
    apply hc
    apply upgrade (max (max X0 X2) 0) (le_max_right _ _)
    apply key_tail f f1 f2 hf hf1 hf2 hpos hint (max (max X0 X2) 0) 1 (le_max_right _ _) one_pos
    intro t ht
    have ht0 : X0 ≤ t := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) ht
    have ht2 : X2 ≤ t := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) ht
    have := hsplit t
    have hq := hmono X0 t ht0
    have hj := hX2 t ht2
    show 1 ≤ |F t|
    have : 1 ≤ F t := by linarith
    exact le_trans this (le_abs_self _)

/-- ANEC on one complete null line of g = psi^-2 eta (growth.md sec. 7, good-line criterion).
f = psi along the line in the flat chart parameter, f1 = psi', f2 = psi''; the ANEC integral of the line is
2 * (integral of psi psi'') and affine completeness in both directions is non-integrability of psi^-2 on each
half-line. Conclusion: psi'^2 is integrable, the integral of psi psi'' equals minus the integral of psi'^2
(so ANEC <= 0), and it vanishes only if psi is constant on the line. -/
theorem line_anec (f f1 f2 : ℝ → ℝ)
    (hf : ∀ t, HasDerivAt f (f1 t) t) (hf1 : ∀ t, HasDerivAt f1 (f2 t) t) (hf2 : Continuous f2)
    (hpos : ∀ t, 0 < f t)
    (hint : Integrable (fun t => f t * f2 t))
    (hcf : ¬ IntegrableOn (fun t => (f t ^ 2)⁻¹) (Ici 0))
    (hcp : ¬ IntegrableOn (fun t => (f t ^ 2)⁻¹) (Iic 0)) :
    Integrable (fun t => f1 t ^ 2) ∧ (∫ t, f t * f2 t) = -∫ t, f1 t ^ 2 ∧
      ((∫ t, f t * f2 t) = 0 → ∀ t, f1 t = 0) := by
  have fc : Continuous f := continuous_iff_continuousAt.mpr fun t => (hf t).continuousAt
  have f1c : Continuous f1 := continuous_iff_continuousAt.mpr fun t => (hf1 t).continuousAt
  -- future half
  have hcf' : ¬ IntegrableOn (fun t => (f t ^ 2)⁻¹) (Ioi 0) := by
    rwa [← integrableOn_Ici_iff_integrableOn_Ioi]
  obtain ⟨hQf, hFf⟩ := half_line f f1 f2 hf hf1 hf2 hpos hint.integrableOn hcf'
  -- past half, by reflection
  have hg : ∀ t, HasDerivAt (fun s => f (-s)) (-f1 (-t)) t := by
    intro t
    have := (hf (-t)).comp t (hasDerivAt_neg t)
    rw [mul_neg, mul_one] at this
    exact this
  have hg1 : ∀ t, HasDerivAt (fun s => -f1 (-s)) (f2 (-t)) t := by
    intro t
    have := ((hf1 (-t)).comp t (hasDerivAt_neg t)).neg
    rw [mul_neg, mul_one, neg_neg] at this
    exact this
  have hg2 : Continuous (fun t => f2 (-t)) := hf2.comp continuous_neg
  have hgpos : ∀ t, 0 < f (-t) := fun t => hpos (-t)
  have hgint : IntegrableOn (fun t => f (-t) * f2 (-t)) (Ioi 0) :=
    (hint.comp_neg (f := fun t => f t * f2 t)).integrableOn
  have hgc : ¬ IntegrableOn (fun t => (f (-t) ^ 2)⁻¹) (Ioi 0) := by
    intro h
    apply hcp
    rw [integrableOn_Iic_iff_integrableOn_Iio]
    have := h.comp_neg
    simp only [neg_neg, Set.neg_Ioi, neg_zero] at this
    exact this
  obtain ⟨hQg, hFg⟩ := half_line (fun s => f (-s)) (fun s => -f1 (-s)) (fun s => f2 (-s))
    hg hg1 hg2 hgpos hgint hgc
  -- assemble integrability on ℝ
  have hQpast : IntegrableOn (fun t => f1 t ^ 2) (Iio 0) := by
    have := hQg.comp_neg
    simp only [neg_neg, neg_sq, Set.neg_Ioi, neg_zero] at this
    exact this
  have hQ : Integrable (fun t => f1 t ^ 2) := by
    rw [← integrableOn_univ]
    have hQf' : IntegrableOn (fun t => f1 t ^ 2) (Ici 0) := by
      rwa [integrableOn_Ici_iff_integrableOn_Ioi]
    refine (hQpast.union hQf').mono_set ?_
    intro t _
    by_cases h : t < 0
    · exact Or.inl h
    · exact Or.inr (not_lt.mp h)
  -- F(-X) → 0
  have hFpast : Tendsto (fun X => f (-X) * f1 (-X)) atTop (nhds 0) := by
    have := hFg.neg
    simp only [neg_zero] at this
    refine this.congr' (Eventually.of_forall fun X => ?_)
    simp only [mul_neg, neg_neg]
  -- the identity on [-X, X]
  have hid : ∀ X, (∫ t in (-X)..X, f t * f2 t) =
      (f X * f1 X - f (-X) * f1 (-X)) - ∫ t in (-X)..X, f1 t ^ 2 := by
    intro X
    have iA : IntervalIntegrable (fun t => f1 t * f1 t) volume (-X) X :=
      (f1c.mul f1c).intervalIntegrable _ _
    have iB : IntervalIntegrable (fun t => f t * f2 t) volume (-X) X :=
      (fc.mul hf2).intervalIntegrable _ _
    have h : (∫ y in (-X)..X, (f1 y * f1 y + f y * f2 y)) = f X * f1 X - f (-X) * f1 (-X) :=
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => (hf t).mul (hf1 t)) (iA.add iB)
    rw [intervalIntegral.integral_add iA iB] at h
    simp only [← sq] at h
    linarith
  have hlim1 : Tendsto (fun X => ∫ t in (-X)..X, f t * f2 t) atTop (nhds (∫ t, f t * f2 t)) :=
    intervalIntegral_tendsto_integral hint tendsto_neg_atTop_atBot tendsto_id
  have hlim2 : Tendsto (fun X => (f X * f1 X - f (-X) * f1 (-X)) - ∫ t in (-X)..X, f1 t ^ 2)
      atTop (nhds ((0 - 0) - ∫ t, f1 t ^ 2)) :=
    (hFf.sub hFpast).sub (intervalIntegral_tendsto_integral hQ tendsto_neg_atTop_atBot tendsto_id)
  have heq : (∫ t, f t * f2 t) = -∫ t, f1 t ^ 2 := by
    have := tendsto_nhds_unique hlim1 (hlim2.congr' (Eventually.of_forall fun X => (hid X).symm))
    rw [this]; ring
  refine ⟨hQ, heq, fun h0 => ?_⟩
  have hz : (∫ t, f1 t ^ 2) = 0 := by linarith
  have hae := (integral_eq_zero_iff_of_nonneg (fun t => sq_nonneg (f1 t)) hQ).mp hz
  have hcont0 : (fun t => f1 t ^ 2) = fun _ => (0:ℝ) :=
    (f1c.pow 2).ae_eq_iff_eq volume continuous_const |>.mp hae
  intro t
  have := congrFun hcont0 t
  simpa using this
