import Mathlib

open MeasureTheory Filter Topology

/-- Log-weighted disc integral of a transverse profile `E` (as in `total-charge-log-growth`). -/
noncomputable def discLogMean (E : EuclideanSpace ℝ (Fin 2) → ℝ) (r : ℝ) : ℝ :=
  ∫ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r, E x * (Real.log r - Real.log ‖x‖)

/-- Charge of `E` inside the disc of radius `σ`. -/
noncomputable def discCharge (E : EuclideanSpace ℝ (Fin 2) → ℝ) (σ : ℝ) : ℝ :=
  ∫ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) σ, E x

namespace CondCharge

abbrev P := EuclideanSpace ℝ (Fin 2)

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
  exact (integrable_fun_norm_addHaar (volume : Measure P) (f := g)).mpr h4

/-- The radial integral `∫_{‖x‖}^{r} c/σ dσ`. -/
theorem inner_radial (x : P) (r c : ℝ) (hx0 : 0 < ‖x‖) (hxr : ‖x‖ < r) :
    ∫ σ in Set.Ioc (0:ℝ) r, (Set.Ioi ‖x‖).indicator (fun σ => c * σ⁻¹) σ
      = c * (Real.log r - Real.log ‖x‖) := by
  rw [setIntegral_indicator measurableSet_Ioi]
  have hset : Set.Ioc (0:ℝ) r ∩ Set.Ioi ‖x‖ = Set.Ioc ‖x‖ r := by
    ext σ; simp only [Set.mem_inter_iff, Set.mem_Ioc, Set.mem_Ioi]
    constructor
    · rintro ⟨⟨_, h2⟩, h3⟩; exact ⟨h3, h2⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨lt_trans hx0 h1, h2⟩, h1⟩
  rw [hset, ← intervalIntegral.integral_of_le hxr.le, intervalIntegral.integral_const_mul,
    integral_inv_of_pos hx0 (lt_trans hx0 hxr), Real.log_div (by linarith) hx0.ne']

theorem inner_integrable (x : P) (r c : ℝ) (hx0 : 0 < ‖x‖) :
    Integrable (fun σ => (Set.Ioi ‖x‖).indicator (fun σ => c * σ⁻¹) σ)
      (volume.restrict (Set.Ioc (0:ℝ) r)) := by
  rw [integrable_indicator_iff measurableSet_Ioi, IntegrableOn,
    Measure.restrict_restrict measurableSet_Ioi]
  have hsub : Set.Ioi ‖x‖ ∩ Set.Ioc (0:ℝ) r ⊆ Set.Icc ‖x‖ r := by
    rintro σ ⟨h1, h2⟩; exact ⟨le_of_lt h1, h2.2⟩
  have hc : ContinuousOn (fun σ : ℝ => c * σ⁻¹) (Set.Icc ‖x‖ r) :=
    continuousOn_const.mul (continuousOn_inv₀.mono fun σ hσ =>
      ne_of_gt (lt_of_lt_of_le hx0 hσ.1))
  exact (hc.integrableOn_Icc).mono_set hsub

end CondCharge

open CondCharge

theorem conditional_charge_log_growth :
    ∀ (E : EuclideanSpace ℝ (Fin 2) → ℝ) (Q : ℝ),
      Measurable E → (∃ M, ∀ x, |E x| ≤ M) → 0 < Q →
      Tendsto (discCharge E) atTop (𝓝 Q) →
      (∀ r : ℝ, 0 < r → discLogMean E r = ∫ σ in (0:ℝ)..r, discCharge E σ / σ) ∧
      (∃ C r₀ : ℝ, ∀ r : ℝ, r₀ ≤ r → Q / 2 * Real.log r - C ≤ discLogMean E r) ∧
      (∀ B : ℝ → ℝ, (∃ D, ∀ r, |B r| ≤ D) →
        ∃ r₁ : ℝ, ∀ r : ℝ, r₁ ≤ r → 0 < discLogMean E r + B r) := by
  intro E Q hE ⟨M, hM⟩ hQ hT
  have hM0 : 0 ≤ M := le_trans (abs_nonneg _) (hM 0)
  -- the layer-cake identity and integrability of the radial charge density
  have hlayer : ∀ r : ℝ, 0 < r →
      discLogMean E r = (∫ σ in (0:ℝ)..r, discCharge E σ / σ) ∧
      IntegrableOn (fun σ => discCharge E σ / σ) (Set.Ioc 0 r) := by
    intro r hr
    set μ : Measure P := volume.restrict (Metric.ball (0:P) r) with hμ
    set ν : Measure ℝ := volume.restrict (Set.Ioc (0:ℝ) r) with hν
    let f : P × ℝ → ℝ := fun p => if ‖p.1‖ < p.2 then E p.1 * p.2⁻¹ else 0
    have hfm : Measurable f :=
      Measurable.ite (measurableSet_lt (measurable_norm.comp measurable_fst) measurable_snd)
        ((hE.comp measurable_fst).mul measurable_snd.inv) measurable_const
    have hfx : ∀ x : P, (fun σ => f (x, σ)) =
        fun σ => (Set.Ioi ‖x‖).indicator (fun σ => E x * σ⁻¹) σ := by
      intro x; funext σ; simp [f, Set.indicator, Set.mem_Ioi]
    have hfnx : ∀ x : P, (fun σ => ‖f (x, σ)‖) =
        fun σ => (Set.Ioi ‖x‖).indicator (fun σ => |E x| * σ⁻¹) σ := by
      intro x; funext σ
      by_cases h : ‖x‖ < σ
      · have hσ : 0 ≤ σ := le_trans (norm_nonneg _) h.le
        simp only [f, Set.indicator, Set.mem_Ioi, h, if_true, Real.norm_eq_abs]
        rw [abs_mul, abs_of_nonneg (inv_nonneg.mpr hσ)]
      · simp [f, Set.indicator, Set.mem_Ioi, h]
    have hne : ∀ᵐ x ∂μ, x ≠ 0 ∧ ‖x‖ < r := by
      have h00 : ∀ᵐ x ∂(volume : Measure P), x ≠ (0:P) := ae_iff.mpr (by simp)
      have h0 : ∀ᵐ x ∂μ, x ≠ (0:P) := ae_restrict_of_ae h00
      have h1 : ∀ᵐ x ∂μ, x ∈ Metric.ball (0:P) r := ae_restrict_mem measurableSet_ball
      filter_upwards [h0, h1] with x hx0 hx1
      exact ⟨hx0, by simpa using hx1⟩
    have hint : Integrable f (μ.prod ν) := by
      rw [integrable_prod_iff hfm.aestronglyMeasurable]
      constructor
      · filter_upwards [hne] with x hx
        rw [hfx x]; exact inner_integrable x r (E x) (norm_pos_iff.mpr hx.1)
      · have hg : Integrable (fun x : P => |E x| * (Real.log r - Real.log ‖x‖)) μ := by
          have hdom : Integrable (fun x : P => M * (2 * |Real.log r| + negLog x)) μ := by
            haveI : IsFiniteMeasure μ := by
              rw [hμ]; exact isFiniteMeasure_restrict.mpr measure_ball_lt_top.ne
            have h1 : Integrable (fun _ : P => 2 * |Real.log r|) μ := integrable_const _
            exact (h1.add integrable_negLog.restrict).const_mul M
          refine Integrable.mono' hdom ?_ ?_
          · exact (hE.abs.mul (measurable_const.sub
              (Real.measurable_log.comp measurable_norm))).aestronglyMeasurable
          · filter_upwards [hne] with x hx
            have hxr := hx.2
            have h1 : -negLog x ≤ Real.log ‖x‖ := log_ge_neg_negLog x
            have h2 : Real.log ‖x‖ ≤ |Real.log r| :=
              le_trans (Real.log_le_log (norm_pos_iff.mpr hx.1) hxr.le) (le_abs_self _)
            have h3 : |Real.log r - Real.log ‖x‖| ≤ 2 * |Real.log r| + negLog x := by
              rw [abs_le]; constructor
              · linarith [neg_abs_le (Real.log r), negLog_nonneg x]
              · linarith [le_abs_self (Real.log r), negLog_nonneg x, abs_nonneg (Real.log r)]
            rw [Real.norm_eq_abs, abs_mul, abs_abs]
            exact mul_le_mul (hM x) h3 (abs_nonneg _) hM0
        refine hg.congr ?_
        filter_upwards [hne] with x hx
        rw [hfnx x, inner_radial x r _ (norm_pos_iff.mpr hx.1) hx.2]
    have hswap := integral_integral_swap (μ := μ) (ν := ν) (f := fun x σ => f (x, σ)) hint
    have hL : ∫ x, ∫ σ, f (x, σ) ∂ν ∂μ = discLogMean E r := by
      unfold discLogMean
      refine integral_congr_ae ?_
      filter_upwards [hne] with x hx
      show ∫ σ, f (x, σ) ∂ν = E x * (Real.log r - Real.log ‖x‖)
      rw [hfx x]; exact inner_radial x r _ (norm_pos_iff.mpr hx.1) hx.2
    have hR : ∀ σ ∈ Set.Ioc (0:ℝ) r, ∫ x, f (x, σ) ∂μ = discCharge E σ / σ := by
      intro σ hσ
      have heq : (fun x => f (x, σ)) =
          fun x => (Metric.ball (0:P) σ).indicator (fun x => E x * σ⁻¹) x := by
        funext x; simp [f, Set.indicator, mem_ball_zero_iff]
      rw [heq, hμ, setIntegral_indicator measurableSet_ball,
        Set.inter_eq_right.mpr (Metric.ball_subset_ball hσ.2), integral_mul_const]
      rfl
    have hRae : (fun σ => ∫ x, f (x, σ) ∂μ) =ᵐ[ν] fun σ => discCharge E σ / σ := by
      rw [hν]; exact (ae_restrict_iff' measurableSet_Ioc).mpr (Filter.Eventually.of_forall hR)
    refine ⟨?_, ?_⟩
    · rw [← hL, hswap, intervalIntegral.integral_of_le hr.le]
      exact integral_congr_ae hRae
    · exact (hint.integral_prod_right.congr hRae)
  -- bound near the origin
  set V1 : ℝ := (volume : Measure P).real (Metric.ball 0 1) with hV1
  have hV1nn : 0 ≤ V1 := measureReal_nonneg
  have hsmall : ∀ σ : ℝ, 0 < σ → |discCharge E σ / σ| ≤ M * V1 * σ := by
    intro σ hσ
    have h1 : ‖discCharge E σ‖ ≤ M * (volume : Measure P).real (Metric.ball 0 σ) :=
      norm_setIntegral_le_of_norm_le_const measure_ball_lt_top
        (fun x _ => by rw [Real.norm_eq_abs]; exact hM x)
    have h2 : (volume : Measure P).real (Metric.ball 0 σ) = σ ^ 2 * V1 := by
      rw [hV1, measureReal_def, measureReal_def,
        Measure.addHaar_ball_of_pos _ _ hσ, ENNReal.toReal_mul,
        ENNReal.toReal_ofReal (by positivity)]
      simp
    rw [Real.norm_eq_abs, h2] at h1
    rw [abs_div, abs_of_pos hσ, div_le_iff₀ hσ]
    nlinarith
  -- the charge eventually exceeds 3Q/4
  obtain ⟨R0, hR0⟩ := (eventually_atTop.mp
    (hT.eventually (lt_mem_nhds (show 3 * Q / 4 < Q by linarith))))
  set R : ℝ := max R0 1 with hRdef
  have hR1 : 1 ≤ R := le_max_right _ _
  have hRpos : 0 < R := by linarith
  set C : ℝ := M * V1 * R * R + 3 * Q / 4 * Real.log R with hC
  have hmain : ∀ r : ℝ, R ≤ r → Q / 2 * Real.log r - C ≤ discLogMean E r := by
    intro r hr
    have hr0 : 0 < r := by linarith
    obtain ⟨hid, hIr⟩ := hlayer r hr0
    have hIR : IntervalIntegrable (fun σ => discCharge E σ / σ) volume 0 R :=
      (intervalIntegrable_iff_integrableOn_Ioc_of_le hRpos.le).mpr
        (hIr.mono_set (Set.Ioc_subset_Ioc_right hr))
    have hIRr : IntervalIntegrable (fun σ => discCharge E σ / σ) volume R r :=
      (intervalIntegrable_iff_integrableOn_Ioc_of_le hr).mpr
        (hIr.mono_set (Set.Ioc_subset_Ioc_left hRpos.le))
    rw [hid, ← intervalIntegral.integral_add_adjacent_intervals hIR hIRr]
    have hA : -(M * V1 * R * R) ≤ ∫ σ in (0:ℝ)..R, discCharge E σ / σ := by
      have := intervalIntegral.norm_integral_le_of_norm_le_const
        (a := 0) (b := R) (C := M * V1 * R) (f := fun σ => discCharge E σ / σ)
        (fun σ hσ => by
          rw [Set.uIoc_of_le hRpos.le] at hσ
          rw [Real.norm_eq_abs]
          exact le_trans (hsmall σ hσ.1)
            (mul_le_mul_of_nonneg_left hσ.2 (mul_nonneg hM0 hV1nn)))
      rw [Real.norm_eq_abs, sub_zero, abs_of_pos hRpos] at this
      linarith [neg_abs_le (∫ σ in (0:ℝ)..R, discCharge E σ / σ)]
    have hB : 3 * Q / 4 * (Real.log r - Real.log R)
        ≤ ∫ σ in R..r, discCharge E σ / σ := by
      have hc : ContinuousOn (fun σ : ℝ => 3 * Q / 4 * σ⁻¹) (Set.uIcc R r) :=
        continuousOn_const.mul (continuousOn_inv₀.mono fun σ hσ => by
          rw [Set.uIcc_of_le hr] at hσ; exact ne_of_gt (lt_of_lt_of_le hRpos hσ.1))
      have hmono := intervalIntegral.integral_mono_on hr hc.intervalIntegrable hIRr
        (fun σ hσ => by
          have hσp : 0 < σ := lt_of_lt_of_le hRpos hσ.1
          have hq := (hR0 σ (le_trans (le_max_left _ _) hσ.1)).le
          rw [div_eq_mul_inv]
          exact mul_le_mul_of_nonneg_right hq (inv_nonneg.mpr hσp.le))
      rw [intervalIntegral.integral_const_mul, integral_inv_of_pos hRpos (by linarith),
        Real.log_div (by linarith) hRpos.ne'] at hmono
      exact hmono
    have hlog : 0 ≤ Real.log r := Real.log_nonneg (le_trans hR1 hr)
    nlinarith
  refine ⟨fun r hr => (hlayer r hr).1, ⟨C, R, hmain⟩, ?_⟩
  rintro B ⟨D, hD⟩
  refine ⟨max R (Real.exp ((C + D + 1) / (Q / 2))), fun r hr => ?_⟩
  have h1 := hmain r (le_trans (le_max_left _ _) hr)
  have hlog : (C + D + 1) / (Q / 2) ≤ Real.log r := by
    rw [← Real.log_exp ((C + D + 1) / (Q / 2))]
    exact Real.log_le_log (Real.exp_pos _) (le_trans (le_max_right _ _) hr)
  have hlog' : C + D + 1 ≤ Real.log r * (Q / 2) := (div_le_iff₀ (by positivity)).mp hlog
  have hB := (abs_le.mp (hD r)).1
  linarith
