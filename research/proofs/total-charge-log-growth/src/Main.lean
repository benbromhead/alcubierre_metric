import Mathlib

open MeasureTheory

/-- Log-weighted disc integral of a transverse profile `E`:
`discLogMean E r = ∫_{|x| < r} E(x) (log r - log |x|) d²x`. For the profile
`E(x) = ∫ R_vv dv` of the second-order metric this is `π` times the averaged second-order gain
`Ā(r)` of a rival curve at transverse distance `r`. -/
noncomputable def discLogMean (E : EuclideanSpace ℝ (Fin 2) → ℝ) (r : ℝ) : ℝ :=
  ∫ x in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r, E x * (Real.log r - Real.log ‖x‖)

namespace DiscLog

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

theorem log_norm_le_of_le {a : P} {c : ℝ} (hc : 1 ≤ c) (h : ‖a‖ ≤ c) :
    Real.log ‖a‖ ≤ Real.log c := by
  by_cases h0 : ‖a‖ = 0
  · rw [h0, Real.log_zero]; exact Real.log_nonneg hc
  · exact Real.log_le_log (lt_of_le_of_ne (norm_nonneg _) (Ne.symm h0)) h

end DiscLog

open DiscLog

/-- Total-charge criterion. If the transverse profile `E` is integrable and bounded (any sign, no
decay rate, no log-moment) and its total `∫ E` is positive, then the log-weighted disc integral
grows at least like `(∫ E / 2) log r`, hence is positive for all large radii. -/
theorem total_charge_log_growth :
    ∀ (E : EuclideanSpace ℝ (Fin 2) → ℝ),
      Integrable E → (∃ M, ∀ x, |E x| ≤ M) → 0 < ∫ x, E x →
      (∀ r : ℝ, 0 < r → IntegrableOn (fun x => E x * (Real.log r - Real.log ‖x‖))
          (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r)) ∧
      (∃ C r₀ : ℝ, ∀ r : ℝ, r₀ ≤ r → (∫ x, E x) / 2 * Real.log r - C ≤ discLogMean E r) ∧
      (∃ r₁ : ℝ, ∀ r : ℝ, r₁ ≤ r → 0 < discLogMean E r) := by
  intro E hE ⟨M, hM⟩ hQ
  have hM0 : 0 ≤ M := le_trans (abs_nonneg _) (hM 0)
  set Q := ∫ x, E x with hQdef
  set N1 := ∫ z, negLog z with hN1
  have hN1nn : 0 ≤ N1 := integral_nonneg negLog_nonneg
  have hEabs : Integrable (fun x => |E x|) := hE.abs
  set A := ∫ x, |E x| with hA
  have hmeas : ∀ r : ℝ, AEStronglyMeasurable
      (fun x : P => E x * (Real.log r - Real.log ‖x‖)) volume := fun r =>
    hE.aestronglyMeasurable.mul
      ((measurable_const.sub (Real.measurable_log.comp measurable_norm)).aestronglyMeasurable)
  -- pointwise bound on the ball
  have hbound : ∀ (r : ℝ), 0 < r → ∀ x ∈ Metric.ball (0:P) r,
      |E x * (Real.log r - Real.log ‖x‖)| ≤ M * (2 * |Real.log r| + negLog x) := by
    intro r hr x hx
    have hxr : ‖x‖ < r := by simpa [Metric.mem_ball, dist_zero_right] using hx
    have h1 : -negLog x ≤ Real.log ‖x‖ := log_ge_neg_negLog x
    have h2 : Real.log ‖x‖ ≤ |Real.log r| := by
      by_cases h0 : ‖x‖ = 0
      · rw [h0, Real.log_zero]; exact abs_nonneg _
      · exact le_trans (Real.log_le_log (lt_of_le_of_ne (norm_nonneg _) (Ne.symm h0)) hxr.le)
          (le_abs_self _)
    have h3 : |Real.log r - Real.log ‖x‖| ≤ 2 * |Real.log r| + negLog x := by
      rw [abs_le]; constructor
      · linarith [neg_abs_le (Real.log r), negLog_nonneg x]
      · linarith [le_abs_self (Real.log r), negLog_nonneg x, abs_nonneg (Real.log r)]
    rw [abs_mul]
    exact mul_le_mul (hM x) h3 (abs_nonneg _) hM0
  have hintOn : ∀ r : ℝ, 0 < r → IntegrableOn (fun x => E x * (Real.log r - Real.log ‖x‖))
      (Metric.ball (0:P) r) := by
    intro r hr
    have h1 : IntegrableOn (fun _ : P => 2 * |Real.log r|) (Metric.ball (0:P) r) :=
      ((continuous_const (y := 2 * |Real.log r|)).locallyIntegrable.integrableOn_isCompact
        (isCompact_closedBall (0:P) r)).mono_set Metric.ball_subset_closedBall
    have hdom : IntegrableOn (fun x : P => M * (2 * |Real.log r| + negLog x))
        (Metric.ball (0:P) r) := (h1.add integrable_negLog.integrableOn).const_mul M
    refine Integrable.mono' hdom (hmeas r).restrict ?_
    rw [ae_restrict_iff' Metric.isOpen_ball.measurableSet]
    exact Filter.Eventually.of_forall fun x hx => by
      rw [Real.norm_eq_abs]; exact hbound r hr x hx
  -- a ball carrying all but a quarter of `Q` of the absolute mass
  have htend := tendsto_setIntegral_of_monotone
    (μ := (volume : Measure P)) (f := fun x => |E x|)
    (s := fun n : ℕ => Metric.closedBall (0:P) (n : ℝ))
    (fun n => Metric.isClosed_closedBall.measurableSet)
    (fun m n hmn => Metric.closedBall_subset_closedBall (by exact_mod_cast hmn))
    hEabs.integrableOn
  have hUnion : (⋃ n : ℕ, Metric.closedBall (0:P) (n : ℝ)) = Set.univ := by
    ext z
    simp only [Set.mem_iUnion, Metric.mem_closedBall, Set.mem_univ, iff_true]
    exact exists_nat_ge (dist z 0)
  rw [hUnion, setIntegral_univ] at htend
  obtain ⟨n0, hn0⟩ := (htend.eventually (lt_mem_nhds (show A - Q / 4 < A by linarith))).exists
  set R : ℝ := max (n0 : ℝ) 1 with hRdef
  have hR1 : 1 ≤ R := le_max_right _ _
  have hlogR : 0 ≤ Real.log R := Real.log_nonneg hR1
  set Bs : Set P := Metric.closedBall 0 R with hBs
  have hBsm : MeasurableSet Bs := Metric.isClosed_closedBall.measurableSet
  have hin : A - Q / 4 < ∫ x in Bs, |E x| :=
    lt_of_lt_of_le hn0
      (setIntegral_mono_set hEabs.integrableOn (Filter.Eventually.of_forall fun x => abs_nonneg _)
        (Filter.Eventually.of_forall
          (Metric.closedBall_subset_closedBall (le_max_left _ _) :
            Metric.closedBall (0:P) (n0:ℝ) ≤ Bs)))
  have htail : ∫ x in Bsᶜ, |E x| < Q / 4 := by
    have := integral_add_compl hBsm hEabs
    linarith
  have hm12 : (∫ x in Bs, E x) + ∫ x in Bsᶜ, E x = Q := integral_add_compl hBsm hE
  have hm2 : |∫ x in Bsᶜ, E x| ≤ ∫ x in Bsᶜ, |E x| := abs_integral_le_integral_abs
  have hm1 : 3 * Q / 4 < ∫ x in Bs, E x := by
    have := (abs_le.mp hm2).2
    linarith
  set C := Q / 2 * Real.log R + Real.log R * A + M * N1 with hC
  have hmain : ∀ r : ℝ, R + 1 ≤ r → Q / 2 * Real.log r - C ≤ discLogMean E r := by
    intro r hr
    have hr0 : 0 < r := by linarith
    have hRr : R < r := by linarith
    have hlr : Real.log R ≤ Real.log r := Real.log_le_log (by linarith) hRr.le
    set D := Real.log r - Real.log R with hD
    have hD0 : 0 ≤ D := by linarith
    have hsub : Bs ⊆ Metric.ball (0:P) r := Metric.closedBall_subset_ball hRr
    have hI := hintOn r hr0
    have hms : MeasurableSet (Metric.ball (0:P) r \ Bs) :=
      Metric.isOpen_ball.measurableSet.diff hBsm
    have hsplit : discLogMean E r = (∫ x in Bs, E x * (Real.log r - Real.log ‖x‖))
        + ∫ x in Metric.ball (0:P) r \ Bs, E x * (Real.log r - Real.log ‖x‖) := by
      unfold discLogMean
      have := setIntegral_union (μ := (volume : Measure P))
        (f := fun x => E x * (Real.log r - Real.log ‖x‖))
        (s := Bs) (t := Metric.ball (0:P) r \ Bs) Set.disjoint_sdiff_right
        hms (hI.mono_set hsub) (hI.mono_set Set.sdiff_subset)
      rw [Set.union_sdiff_cancel hsub] at this
      exact this
    -- inner part
    have hinner : D * (∫ x in Bs, E x) - (Real.log R * A + M * N1)
        ≤ ∫ x in Bs, E x * (Real.log r - Real.log ‖x‖) := by
      have hg : IntegrableOn (fun x => E x * D - (|E x| * Real.log R + M * negLog x)) Bs :=
        ((hE.mul_const D).sub
          ((hEabs.mul_const _).add (integrable_negLog.const_mul M))).integrableOn
      have hpt : ∀ x ∈ Bs, E x * D - (|E x| * Real.log R + M * negLog x)
          ≤ E x * (Real.log r - Real.log ‖x‖) := by
        intro x hx
        have hx' : ‖x‖ ≤ R := by simpa [hBs, Metric.mem_closedBall, dist_zero_right] using hx
        have h1 : Real.log ‖x‖ ≤ Real.log R := log_norm_le_of_le hR1 hx'
        have h2 := log_ge_neg_negLog x
        have h3 : |Real.log R - Real.log ‖x‖| ≤ Real.log R + negLog x := by
          rw [abs_le]; constructor <;> linarith [negLog_nonneg x]
        have h4 : E x * (Real.log r - Real.log ‖x‖)
            = E x * D + E x * (Real.log R - Real.log ‖x‖) := by rw [hD]; ring
        have h6 : |E x * (Real.log R - Real.log ‖x‖)| ≤ |E x| * (Real.log R + negLog x) := by
          rw [abs_mul]; exact mul_le_mul_of_nonneg_left h3 (abs_nonneg _)
        have h7 : |E x| * negLog x ≤ M * negLog x :=
          mul_le_mul_of_nonneg_right (hM x) (negLog_nonneg x)
        rw [mul_add] at h6
        rw [h4]
        linarith [neg_abs_le (E x * (Real.log R - Real.log ‖x‖))]
      have hmono := setIntegral_mono_on hg (hI.mono_set hsub) hBsm hpt
      have e1 : ∫ x in Bs, (E x * D - (|E x| * Real.log R + M * negLog x))
          = D * (∫ x in Bs, E x) - (Real.log R * ∫ x in Bs, |E x|)
            - M * ∫ x in Bs, negLog x := by
        have hf1 : IntegrableOn (fun x => E x * D) Bs := (hE.mul_const D).integrableOn
        have hf2 : IntegrableOn (fun x => |E x| * Real.log R) Bs :=
          (hEabs.mul_const (Real.log R)).integrableOn
        have hf3 : IntegrableOn (fun x => M * negLog x) Bs :=
          (integrable_negLog.const_mul M).integrableOn
        have hf4 : IntegrableOn (fun x => |E x| * Real.log R + M * negLog x) Bs := hf2.add hf3
        rw [integral_sub hf1 hf4, integral_add hf2 hf3,
          integral_mul_const, integral_mul_const, integral_const_mul]
        ring
      have e2 : ∫ x in Bs, |E x| ≤ A :=
        setIntegral_le_integral hEabs (Filter.Eventually.of_forall fun x => abs_nonneg _)
      have e3 : ∫ x in Bs, negLog x ≤ N1 :=
        setIntegral_le_integral integrable_negLog (Filter.Eventually.of_forall negLog_nonneg)
      rw [e1] at hmono
      nlinarith [mul_le_mul_of_nonneg_left e2 hlogR, mul_le_mul_of_nonneg_left e3 hM0]
    -- outer annulus
    have houter : -(D * (Q / 4))
        ≤ ∫ x in Metric.ball (0:P) r \ Bs, E x * (Real.log r - Real.log ‖x‖) := by
      have hsubc : Metric.ball (0:P) r \ Bs ⊆ Bsᶜ := fun x hx => hx.2
      have hg : IntegrableOn (fun x => -(|E x| * D)) (Metric.ball (0:P) r \ Bs) :=
        (hEabs.mul_const D).neg.integrableOn
      have hpt : ∀ x ∈ Metric.ball (0:P) r \ Bs,
          -(|E x| * D) ≤ E x * (Real.log r - Real.log ‖x‖) := by
        intro x hx
        have hxr : ‖x‖ < r := by simpa [Metric.mem_ball, dist_zero_right] using hx.1
        have hxR : R < ‖x‖ := by
          have := hx.2
          simpa [hBs, Metric.mem_closedBall, dist_zero_right, not_le] using this
        have hpos : 0 < ‖x‖ := by linarith
        have h1 : Real.log R ≤ Real.log ‖x‖ := Real.log_le_log (by linarith) hxR.le
        have h2 : Real.log ‖x‖ ≤ Real.log r := Real.log_le_log hpos hxr.le
        have h3 : |Real.log r - Real.log ‖x‖| ≤ D := by
          rw [abs_le]; constructor <;> linarith
        have h4 : |E x * (Real.log r - Real.log ‖x‖)| ≤ |E x| * D := by
          rw [abs_mul]; exact mul_le_mul_of_nonneg_left h3 (abs_nonneg _)
        linarith [neg_abs_le (E x * (Real.log r - Real.log ‖x‖))]
      have hmono := setIntegral_mono_on hg (hI.mono_set Set.sdiff_subset) hms hpt
      have e1 : ∫ x in Metric.ball (0:P) r \ Bs, -(|E x| * D)
          = -(D * ∫ x in Metric.ball (0:P) r \ Bs, |E x|) := by
        rw [integral_neg, integral_mul_const]; ring
      have e2 : ∫ x in Metric.ball (0:P) r \ Bs, |E x| ≤ ∫ x in Bsᶜ, |E x| :=
        setIntegral_mono_set hEabs.integrableOn
          (Filter.Eventually.of_forall fun x => abs_nonneg _) (Filter.Eventually.of_forall hsubc)
      rw [e1] at hmono
      nlinarith [mul_le_mul_of_nonneg_left (le_trans e2 htail.le) hD0]
    rw [hsplit]
    nlinarith [mul_le_mul_of_nonneg_left hm1.le hD0]
  refine ⟨hintOn, ⟨C, R + 1, hmain⟩, ?_⟩
  refine ⟨max (R + 1) (Real.exp ((C + 1) / (Q / 2))), fun r hr => ?_⟩
  have h1 := hmain r (le_trans (le_max_left _ _) hr)
  have hlog : (C + 1) / (Q / 2) ≤ Real.log r := by
    rw [← Real.log_exp ((C + 1) / (Q / 2))]
    exact Real.log_le_log (Real.exp_pos _) (le_trans (le_max_right _ _) hr)
  have hlog' : C + 1 ≤ Real.log r * (Q / 2) := (div_le_iff₀ (by positivity)).mp hlog
  linarith
