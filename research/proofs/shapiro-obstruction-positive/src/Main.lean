import Mathlib

open MeasureTheory

/-- Relative logarithmic potential of a profile `I` on the plane, normalised at the base point `x0`:
`relPot I x0 y = ∫ I(x) (log|y - x| - log|x0 - x|) dx`. For a transverse column density `I` the
first-order Shapiro delay difference between the lines through `y` and `x0` is `-8G * relPot I x0 y`. -/
noncomputable def Shapiro.relPot (I : EuclideanSpace ℝ (Fin 2) → ℝ)
    (x0 y : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  ∫ x, I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖)

namespace ShapiroPos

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

theorem log_norm_le_of_le {a : P} {c : ℝ} (hc : 1 ≤ c) (h : ‖a‖ ≤ c) : Real.log ‖a‖ ≤ Real.log c := by
  by_cases h0 : ‖a‖ = 0
  · rw [h0, Real.log_zero]; exact Real.log_nonneg hc
  · exact Real.log_le_log (lt_of_le_of_ne (norm_nonneg _) (Ne.symm h0)) h

/-- Lower bound for the kernel, valid everywhere. -/
theorem kernel_lower (x0 y x : P) :
    -Real.log (1 + ‖y - x0‖) - negLog (y - x) ≤ Real.log ‖y - x‖ - Real.log ‖x0 - x‖ := by
  have hr : 0 ≤ ‖y - x0‖ := norm_nonneg _
  have hL : 0 ≤ Real.log (1 + ‖y - x0‖) := Real.log_nonneg (by linarith)
  have hN := negLog_nonneg (y - x)
  have htri : ‖x0 - x‖ ≤ ‖y - x‖ + ‖y - x0‖ := by
    have h := norm_sub_le (y - x) (y - x0)
    have e : y - x - (y - x0) = x0 - x := by abel
    rwa [e] at h
  by_cases h : 1 ≤ ‖y - x‖
  · have hpos : 0 < ‖y - x‖ := by linarith
    have h1 : Real.log ‖x0 - x‖ ≤ Real.log (‖y - x‖ * (1 + ‖y - x0‖)) :=
      log_norm_le_of_le (by nlinarith) (by nlinarith)
    rw [Real.log_mul hpos.ne' (by positivity)] at h1
    linarith
  · have h' := not_le.mp h
    have h1 : Real.log ‖x0 - x‖ ≤ Real.log (1 + ‖y - x0‖) :=
      log_norm_le_of_le (by linarith) (by linarith)
    have h2 := log_ge_neg_negLog (y - x)
    linarith

/-- Upper bound for the kernel, valid everywhere. -/
theorem kernel_upper (x0 y x : P) :
    Real.log ‖y - x‖ - Real.log ‖x0 - x‖ ≤ Real.log (1 + ‖y - x0‖) + negLog (x0 - x) := by
  have h := kernel_lower y x0 x
  rw [norm_sub_rev x0 y] at h
  linarith

/-- Lower bound on a ball around the base point, far away. -/
theorem kernel_ball (x0 y x : P) {R : ℝ} (hR : 1 ≤ R) (hx : ‖x0 - x‖ ≤ R) (hy : 2 * R ≤ ‖y - x0‖) :
    Real.log ‖y - x0‖ - Real.log (2 * R) ≤ Real.log ‖y - x‖ - Real.log ‖x0 - x‖ := by
  have htri : ‖y - x0‖ ≤ ‖y - x‖ + ‖x0 - x‖ := by
    have h := norm_sub_le (y - x) (x0 - x)
    have e : y - x - (x0 - x) = y - x0 := by abel
    rwa [e] at h
  have hr : 0 < ‖y - x0‖ := by linarith
  have hlow : ‖y - x0‖ / 2 ≤ ‖y - x‖ := by linarith
  have h1 : Real.log (‖y - x0‖ / 2) ≤ Real.log ‖y - x‖ := Real.log_le_log (by positivity) hlow
  rw [Real.log_div hr.ne' two_ne_zero] at h1
  have h2 : Real.log ‖x0 - x‖ ≤ Real.log R := log_norm_le_of_le hR hx
  rw [Real.log_mul two_ne_zero (by linarith)]
  linarith

end ShapiroPos

open ShapiroPos in
theorem shapiro_obstruction_positive :
    ∀ (I : EuclideanSpace ℝ (Fin 2) → ℝ),
      Integrable I → (∃ M, ∀ x, I x ≤ M) → (∀ x, 0 ≤ I x) → 0 < ∫ x, I x →
      ∀ x0 : EuclideanSpace ℝ (Fin 2),
        (∀ y, Integrable (fun x => I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖))) ∧
        (∃ c C : ℝ, 0 < c ∧ ∀ y, 1 ≤ ‖y - x0‖ →
          c * Real.log ‖y - x0‖ - C ≤ Shapiro.relPot I x0 y) ∧
        (∀ (Bd : EuclideanSpace ℝ (Fin 2) → ℝ) (Mb : ℝ), (∀ x, |Bd x| ≤ Mb) →
          ∀ ℓ : EuclideanSpace ℝ (Fin 2) →L[ℝ] ℝ,
            ∃ b, -Shapiro.relPot I x0 (x0 + b) + Bd (x0 + b) < Bd x0 + ℓ b) := by
  intro I hI ⟨M, hM⟩ hI0 hQ x0
  have hM0 : 0 ≤ M := le_trans (hI0 x0) (hM x0)
  have hIabs : ∀ x, |I x| ≤ M := fun x => by rw [abs_of_nonneg (hI0 x)]; exact hM x
  have hNy : ∀ y : P, Integrable (fun x => negLog (y - x)) :=
    fun y => integrable_negLog.comp_sub_left y
  set N1 := ∫ z, negLog z with hN1
  have hN1nn : 0 ≤ N1 := integral_nonneg negLog_nonneg
  have hNyint : ∀ y : P, ∫ x, negLog (y - x) = N1 := fun y => integral_sub_left_eq_self negLog volume y
  have hmeas : ∀ y : P, AEStronglyMeasurable
      (fun x => I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖)) volume := fun y =>
    hI.aestronglyMeasurable.mul
      (((Real.measurable_log.comp (measurable_norm.comp (measurable_const.sub measurable_id))).sub
        (Real.measurable_log.comp (measurable_norm.comp (measurable_const.sub measurable_id)))).aestronglyMeasurable)
  have hint : ∀ y, Integrable (fun x => I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖)) := by
    intro y
    refine Integrable.mono'
      (g := fun x => |I x| * Real.log (1 + ‖y - x0‖) + M * negLog (y - x) + M * negLog (x0 - x))
      (((hI.abs.mul_const _).add ((hNy y).const_mul M)).add ((hNy x0).const_mul M)) (hmeas y) ?_
    refine Filter.Eventually.of_forall fun x => ?_
    rw [Real.norm_eq_abs, abs_mul]
    have h1 := kernel_lower x0 y x
    have h2 := kernel_upper x0 y x
    have hL : 0 ≤ Real.log (1 + ‖y - x0‖) := Real.log_nonneg (by linarith [norm_nonneg (y - x0)])
    have hN1' := negLog_nonneg (y - x)
    have hN2' := negLog_nonneg (x0 - x)
    have h3 : |Real.log ‖y - x‖ - Real.log ‖x0 - x‖|
        ≤ Real.log (1 + ‖y - x0‖) + negLog (y - x) + negLog (x0 - x) :=
      abs_le.mpr ⟨by linarith, by linarith⟩
    have h4 := mul_le_mul_of_nonneg_left h3 (abs_nonneg (I x))
    nlinarith [hIabs x, abs_nonneg (I x)]
  set Q := ∫ x, I x with hQdef
  -- a ball carrying more than three quarters of the mass
  have htend := tendsto_setIntegral_of_monotone
    (μ := (volume : Measure P)) (f := I) (s := fun n : ℕ => Metric.closedBall x0 (n : ℝ))
    (fun n => Metric.isClosed_closedBall.measurableSet)
    (fun m n hmn => Metric.closedBall_subset_closedBall (by exact_mod_cast hmn))
    hI.integrableOn
  have hUnion : (⋃ n : ℕ, Metric.closedBall x0 (n : ℝ)) = Set.univ := by
    ext z
    simp only [Set.mem_iUnion, Metric.mem_closedBall, Set.mem_univ, iff_true]
    exact exists_nat_ge (dist z x0)
  rw [hUnion, setIntegral_univ] at htend
  obtain ⟨n0, hn0⟩ := (htend.eventually (lt_mem_nhds (show 3 * Q / 4 < Q by linarith))).exists
  set R : ℝ := max (n0 : ℝ) 1 with hRdef
  have hR1 : 1 ≤ R := le_max_right _ _
  set Bs : Set P := Metric.closedBall x0 R with hBs
  have hBsm : MeasurableSet Bs := Metric.isClosed_closedBall.measurableSet
  set m1 := ∫ x in Bs, I x with hm1
  set m2 := ∫ x in Bsᶜ, I x with hm2
  have hm12 : m1 + m2 = Q := integral_add_compl hBsm hI
  have hm1big : 3 * Q / 4 < m1 := by
    refine lt_of_lt_of_le hn0 ?_
    exact setIntegral_mono_set hI.integrableOn (Filter.Eventually.of_forall hI0)
      (Filter.Eventually.of_forall
        (Metric.closedBall_subset_closedBall (le_max_left _ _) : Metric.closedBall x0 (n0:ℝ) ≤ Bs))
  have hm2nn : 0 ≤ m2 := setIntegral_nonneg hBsm.compl (fun x _ => hI0 x)
  have hm1nn : 0 ≤ m1 := by linarith
  -- lower bound of the potential with constants `c1` on the ball and `c2` off it
  have hlow : ∀ (y : P) (c1 c2 : ℝ),
      (∀ x ∈ Bs, c1 - negLog (y - x) ≤ Real.log ‖y - x‖ - Real.log ‖x0 - x‖) →
      (∀ x, -c2 - negLog (y - x) ≤ Real.log ‖y - x‖ - Real.log ‖x0 - x‖) →
      m1 * c1 - m2 * c2 - M * N1 ≤ Shapiro.relPot I x0 y := by
    intro y c1 c2 h1 h2
    have hsplit := integral_add_compl hBsm (hint y)
    have hA : ∫ x in Bs, (I x * c1 - M * negLog (y - x))
        ≤ ∫ x in Bs, I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖) := by
      refine setIntegral_mono_on ((hI.mul_const _).sub ((hNy y).const_mul M)).integrableOn
        (hint y).integrableOn hBsm (fun x hx => ?_)
      have := h1 x hx
      nlinarith [hI0 x, hM x, negLog_nonneg (y - x)]
    have hB : ∫ x in Bsᶜ, (I x * (-c2) - M * negLog (y - x))
        ≤ ∫ x in Bsᶜ, I x * (Real.log ‖y - x‖ - Real.log ‖x0 - x‖) := by
      refine setIntegral_mono_on ((hI.mul_const _).sub ((hNy y).const_mul M)).integrableOn
        (hint y).integrableOn hBsm.compl (fun x _ => ?_)
      have := h2 x
      nlinarith [hI0 x, hM x, negLog_nonneg (y - x)]
    have eA : ∫ x in Bs, (I x * c1 - M * negLog (y - x))
        = m1 * c1 - M * ∫ x in Bs, negLog (y - x) := by
      rw [integral_sub (hI.mul_const _).integrableOn ((hNy y).const_mul M).integrableOn,
        integral_mul_const, integral_const_mul]
    have eB : ∫ x in Bsᶜ, (I x * (-c2) - M * negLog (y - x))
        = m2 * (-c2) - M * ∫ x in Bsᶜ, negLog (y - x) := by
      rw [integral_sub (hI.mul_const _).integrableOn ((hNy y).const_mul M).integrableOn,
        integral_mul_const, integral_const_mul]
    have eN : (∫ x in Bs, negLog (y - x)) + ∫ x in Bsᶜ, negLog (y - x) = N1 := by
      rw [integral_add_compl hBsm (hNy y), hNyint y]
    unfold Shapiro.relPot
    rw [eA] at hA
    rw [eB] at hB
    nlinarith
  set C := Q * Real.log (2 * R) + Q * Real.log 2 + M * N1 + Q * Real.log (1 + 2 * R)
      + Q / 2 * Real.log (2 * R) with hC
  have hlog2R : 0 ≤ Real.log (2 * R) := Real.log_nonneg (by linarith)
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hlog12R : 0 ≤ Real.log (1 + 2 * R) := Real.log_nonneg (by linarith)
  have hMN : 0 ≤ M * N1 := mul_nonneg hM0 hN1nn
  have hii : ∀ y : P, 1 ≤ ‖y - x0‖ → Q / 2 * Real.log ‖y - x0‖ - C ≤ Shapiro.relPot I x0 y := by
    intro y hy
    have hr0 : 0 < ‖y - x0‖ := by linarith
    have hlr : 0 ≤ Real.log ‖y - x0‖ := Real.log_nonneg hy
    have h1r : Real.log (1 + ‖y - x0‖) ≤ Real.log ‖y - x0‖ + Real.log 2 := by
      rw [← Real.log_mul hr0.ne' two_ne_zero]
      exact Real.log_le_log (by linarith) (by linarith)
    by_cases hfar : 2 * R ≤ ‖y - x0‖
    · have h := hlow y (Real.log ‖y - x0‖ - Real.log (2 * R)) (Real.log (1 + ‖y - x0‖))
        (fun x hx => by
          have hx' : ‖x0 - x‖ ≤ R := by
            have : dist x x0 ≤ R := Metric.mem_closedBall.mp hx
            rwa [dist_comm, dist_eq_norm] at this
          have := kernel_ball x0 y x hR1 hx' hfar
          linarith [negLog_nonneg (y - x)])
        (fun x => kernel_lower x0 y x)
      nlinarith
    · have hnear := not_le.mp hfar
      have h := hlow y (-Real.log (1 + ‖y - x0‖)) (Real.log (1 + ‖y - x0‖))
        (fun x _ => kernel_lower x0 y x) (fun x => kernel_lower x0 y x)
      have h3 : Real.log (1 + ‖y - x0‖) ≤ Real.log (1 + 2 * R) :=
        Real.log_le_log (by linarith) (by linarith)
      have h4 : Real.log ‖y - x0‖ ≤ Real.log (2 * R) := Real.log_le_log hr0 hnear.le
      have h5 : m1 * -Real.log (1 + ‖y - x0‖) - m2 * Real.log (1 + ‖y - x0‖)
          = -(Q * Real.log (1 + ‖y - x0‖)) := by rw [← hm12]; ring
      rw [h5] at h
      nlinarith
  refine ⟨hint, ⟨Q / 2, C, by positivity, hii⟩, ?_⟩
  intro Bd Mb hBd ℓ
  have hMb : 0 ≤ Mb := le_trans (abs_nonneg _) (hBd x0)
  let e0 : P := EuclideanSpace.single 0 1
  have he0 : ‖e0‖ = 1 := by simp [e0]
  obtain ⟨e, he, hℓe⟩ : ∃ e : P, ‖e‖ = 1 ∧ 0 ≤ ℓ e := by
    by_cases h : 0 ≤ ℓ e0
    · exact ⟨e0, he0, h⟩
    · refine ⟨-e0, by simpa using he0, ?_⟩
      rw [map_neg]
      linarith [not_le.mp h]
  set t := max 1 (Real.exp ((C + 2 * Mb + 1) / (Q / 2))) with ht
  have ht1 : 1 ≤ t := le_max_left _ _
  have htpos : 0 < t := lt_of_lt_of_le one_pos ht1
  refine ⟨t • e, ?_⟩
  have hnorm : ‖x0 + t • e - x0‖ = t := by
    rw [add_sub_cancel_left, norm_smul, he, mul_one, Real.norm_of_nonneg htpos.le]
  have hpot := hii (x0 + t • e) (by rw [hnorm]; exact ht1)
  rw [hnorm] at hpot
  have hlogt : (C + 2 * Mb + 1) / (Q / 2) ≤ Real.log t := by
    rw [← Real.log_exp ((C + 2 * Mb + 1) / (Q / 2))]
    exact Real.log_le_log (Real.exp_pos _) (le_max_right _ _)
  have hlogt' : C + 2 * Mb + 1 ≤ Real.log t * (Q / 2) := (div_le_iff₀ (by positivity)).mp hlogt
  have hb1 := (abs_le.mp (hBd (x0 + t • e))).2
  have hb2 := (abs_le.mp (hBd x0)).1
  have hℓ : ℓ (t • e) = t * ℓ e := by simp
  rw [hℓ]
  nlinarith [mul_nonneg htpos.le hℓe]
