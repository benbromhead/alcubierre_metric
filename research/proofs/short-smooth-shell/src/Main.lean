import Mathlib

namespace FastShell
open scoped ContDiff
open MeasureTheory
noncomputable section

/- P=N B where g=−N²dt²+B²dr²+r²σ.  The quotient χ(r)/r at 0
   has the removable value zero since χ vanishes throughout the core. -/
def P (C : ℝ) (χ : ℝ → ℝ) (r : ℝ) : ℝ := C - (C-1) * χ r
def invP (C : ℝ) (χ : ℝ → ℝ) (r : ℝ) : ℝ := 1 / P C χ r
def F (M : ℝ) (χ : ℝ → ℝ) (r : ℝ) : ℝ := 1 - 2*M*χ r / r
def optical (M C : ℝ) (χ : ℝ → ℝ) (r : ℝ) : ℝ := invP C χ r / F M χ r
def flight (M R C : ℝ) (χ : ℝ → ℝ) : ℝ := 2 * ∫ r in (0 : ℝ)..R, optical M C χ r

/- s is signed radial distance in the coordinate chart, not affine time.
   This is the radial null curvature with affine Jacobian included. -/
def radialWeight (E C : ℝ) (χ : ℝ → ℝ) (s : ℝ) : ℝ :=
  -2 * E * (deriv (invP C χ) |s| / |s|)

def admissible (M R a b C : ℝ) (χ : ℝ → ℝ) : Prop :=
  2*M < a ∧ a < b ∧ b < R ∧ 1 < C ∧ ContDiff ℝ ∞ χ ∧
  (∀ r, 0 ≤ χ r ∧ χ r ≤ 1) ∧ (∀ r ≤ a, χ r = 0) ∧ (∀ r ≥ b, χ r = 1)

def step (a b r : ℝ) : ℝ := Real.smoothTransition ((r-a)/(b-a))
def width (M R ε : ℝ) : ℝ := min ((R-2*M)/8) (ε*(R-2*M)/(16*R))

def estimates (M R a b C : ℝ) (χ : ℝ → ℝ) : Prop :=
  (∀ r : ℝ, 0 < F M χ r ∧ 1 ≤ P C χ r ∧ 0 < optical M C χ r) ∧
  Continuous (optical M C χ) ∧
  0 < flight M R C χ ∧
  flight M R C χ ≤ 2*a/C + 2*(R-a)*a/(a-2*M) ∧
  ∀ E : ℝ, 0 < E →
    Integrable (radialWeight E C χ) ∧
    (∀ s : ℝ, |s| < a ∨ b < |s| → radialWeight E C χ s = 0) ∧
    (∫ s : ℝ, radialWeight E C χ s) =
      -4*E * (∫ r in a..b, deriv (invP C χ) r / r) ∧
    (∫ s : ℝ, radialWeight E C χ s) ≤ -4*E*(1-1/C)/b ∧
    -4*E*(1-1/C)/b < 0

lemma smoothChoice {M R a b C : ℝ} (ha : 2*M < a) (hab : a < b) (hb : b < R)
    (hC : 1 < C) : admissible M R a b C (step a b) ∧ Monotone (step a b) := by
  have hd : 0 < b-a := sub_pos.mpr hab
  refine ⟨⟨ha, hab, hb, hC, ?_, ?_, ?_, ?_⟩, ?_⟩
  · exact Real.smoothTransition.contDiff.comp (f := fun r : ℝ => (r-a)/(b-a))
      (by fun_prop)
  · intro r
    exact ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩
  · intro r hr
    exact Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg
      (sub_nonpos.mpr hr) hd.le)
  · intro r hr
    exact Real.smoothTransition.one_of_one_le ((le_div_iff₀ hd).2 (by linarith))
  · intro r s hrs
    exact Real.smoothTransition.monotone (div_le_div_of_nonneg_right
      (sub_le_sub_right hrs _) hd.le)

-- No derivative sign assumption: compare (q(r) - q(a))/r by FTC.
lemma weightedFTC (a b : ℝ) (ha : 0 < a) (hab : a < b) (q : ℝ → ℝ)
    (hq : ContDiff ℝ ∞ q) (h : ∀ r : ℝ, q a ≤ q r) :
    (q b - q a)/b ≤ ∫ r in a..b, deriv q r / r := by
  let g := fun r : ℝ => (deriv q r * r - (q r - q a)) / r^2
  have hn : ∀ r ∈ Set.uIcc a b, r ≠ 0 := by
    rw [Set.uIcc_of_le hab.le]
    exact fun _ hr => (ha.trans_le hr.1).ne'
  have hg : ∀ r ∈ Set.uIcc a b, HasDerivAt (fun x => (q x - q a)/x) (g r) r := by
    intro r hr
    have hd := (hq.differentiable (by simp) r).hasDerivAt
    simpa [g, Pi.div_def] using ((hd.sub_const (q a)).div (hasDerivAt_id' r) (hn r hr))
  have hc := hq.continuous_deriv (by simp)
  have hi : IntervalIntegrable g volume a b := by
    apply ContinuousOn.intervalIntegrable
    exact ((hc.mul continuous_id').sub (hq.continuous.sub continuous_const)).continuousOn.div
      (continuous_id'.pow 2).continuousOn (fun r hr => pow_ne_zero _ (hn r hr))
  have hj : IntervalIntegrable (fun r => deriv q r / r) volume a b :=
    (hc.continuousOn.div continuous_id'.continuousOn hn).intervalIntegrable
  have hm := intervalIntegral.integral_mono_on hab.le hi hj (by
    intro r hr
    have hp := ha.trans_le hr.1
    dsimp [g]
    field_simp
    linarith [h r])
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hg hi] at hm
  simpa using hm

open Filter Topology Set

lemma diameterIntegral {a b : ℝ} (ha : 0 < a) (hab : a < b) (q : ℝ → ℝ)
    (hq : ContDiff ℝ ∞ q) (h₀ : ∀ r ≤ a, q r = q a) (h₁ : ∀ r ≥ b, q r = q b)
    (E : ℝ) :
    let f := fun s : ℝ => -2 * E * (deriv q |s| / |s|)
    Integrable f ∧ (∀ s : ℝ, |s| < a ∨ b < |s| → f s = 0) ∧
    (∫ s : ℝ, f s) = -4*E * (∫ r in a..b, deriv q r / r) := by
  let k := fun r : ℝ => deriv q r / r
  have hz : ∀ r, r < a ∨ b < r → k r = 0 := by
    intro r hr
    have hd : deriv q r = 0 := by
      rcases hr with hl | hu
      · have he : q =ᶠ[𝓝 r] fun _ => q a := by
          filter_upwards [gt_mem_nhds hl] with x hx using h₀ x hx.le
        exact he.deriv_eq.trans (deriv_const _ _)
      · have he : q =ᶠ[𝓝 r] fun _ => q b := by
          filter_upwards [lt_mem_nhds hu] with x hx using h₁ x hx.le
        exact he.deriv_eq.trans (deriv_const _ _)
    simp [k, hd]
  have hc : Continuous k := by
    rw [continuous_iff_continuousAt]
    intro r
    by_cases hr : r = 0
    · subst r
      apply (continuousAt_const (y := (0 : ℝ))).congr
      filter_upwards [gt_mem_nhds ha] with x hx using (hz x (.inl hx)).symm
    exact (hq.continuous_deriv (by simp)).continuousAt.div continuousAt_id hr
  change Integrable (fun s : ℝ => -2 * E * k |s|) ∧ _
  refine ⟨?_, ?_, ?_⟩
  · apply (continuous_const.mul (hc.comp continuous_abs)).integrable_of_hasCompactSupport
    apply HasCompactSupport.of_support_subset_isCompact (isCompact_Icc (a := -b) (b := b))
    intro s hs
    apply abs_le.mp
    by_contra! h
    exact hs (by simp [hz |s| (.inr h)])
  · intro s hs
    exact mul_eq_zero_of_right _ (hz |s| hs)
  · have hp : (∫ r in Ioi (0 : ℝ), k r) = ∫ r, k r := by
      apply setIntegral_eq_integral_of_forall_compl_eq_zero
      exact fun r hr => hz r (.inl ((not_lt.mp hr).trans_lt ha))
    have hi : (∫ r in a..b, k r) = ∫ r, k r := by
      rw [intervalIntegral.integral_of_le hab.le, ← integral_Icc_eq_integral_Ioc]
      apply setIntegral_eq_integral_of_forall_compl_eq_zero
      intro r hr
      exact hz r (by contrapose! hr; exact hr)
    change (∫ s : ℝ, -2 * E * k |s|) = -4*E * (∫ r in a..b, k r)
    rw [integral_const_mul, integral_comp_abs (f := k), hp, hi]
    ring

lemma shellEstimates {M R a b C : ℝ} {χ : ℝ → ℝ} (hM : 0 < M)
    (h : admissible M R a b C χ) : estimates M R a b C χ := by
  obtain ⟨ha, hab, hb, hC, hχ, hχb, h₀, h₁⟩ := h
  have ha' : 0 < a := by linarith
  have hb' := ha'.trans hab
  have hR := hb'.trans hb
  have hd := sub_pos.mpr ha
  have hP : ∀ r, 1 ≤ P C χ r := by
    intro r
    unfold P
    nlinarith [(hχb r).2]
  have hP' (r : ℝ) := lt_of_lt_of_le zero_lt_one (hP r)
  have hq : ContDiff ℝ ∞ (invP C χ) := by
    have hPC : ContDiff ℝ ∞ (P C χ) := by unfold P; fun_prop
    exact contDiff_const.div hPC (fun r => (hP' r).ne')
  have hq₀ (r : ℝ) (hr : r ≤ a) : invP C χ r = 1/C := by simp [invP, P, h₀ r hr]
  have hq₁ (r : ℝ) (hr : b ≤ r) : invP C χ r = 1 := by simp [invP, P, h₁ r hr]
  have hF (r : ℝ) : (a-2*M)/a ≤ F M χ r := by
    rw [sub_div, div_self ha'.ne']
    apply sub_le_sub_left
    rcases le_or_gt r a with hr | hr
    · simp only [h₀ r hr, mul_zero, zero_div]
      positivity
    have hr' := ha'.trans hr
    calc 2*M*χ r/r ≤ 2*M/r := div_le_div_of_nonneg_right
            (mul_le_of_le_one_right (by positivity) (hχb r).2) hr'.le
      _ ≤ 2*M/a := div_le_div_of_nonneg_left (by positivity) ha' hr.le
  have hF' (r : ℝ) := (div_pos hd ha').trans_le (hF r)
  have hop (r : ℝ) : 0 < optical M C χ r := div_pos (one_div_pos.mpr (hP' r)) (hF' r)
  have hc : Continuous (optical M C χ) := by
    apply hq.continuous.div _ (fun r => (hF' r).ne')
    rw [continuous_iff_continuousAt]
    intro r
    by_cases hr : r = 0
    · subst r
      apply (continuousAt_const (y := (1 : ℝ))).congr
      filter_upwards [gt_mem_nhds ha'] with x hx
      simp [F, h₀ x hx.le]
    exact continuousAt_const.sub ((continuousAt_const.mul hχ.continuous.continuousAt).div
      continuousAt_id hr)
  refine ⟨fun r => ⟨hF' r, hP r, hop r⟩, hc, ?_, ?_, ?_⟩
  · exact mul_pos (by norm_num) (intervalIntegral.integral_pos hR hc.continuousOn
      (fun r _ => (hop r).le) ⟨0, ⟨le_rfl, hR.le⟩, hop 0⟩)
  · have hi : (∫ r in (0:ℝ)..a, optical M C χ r) = ∫ _r in (0:ℝ)..a, 1/C := by
      apply intervalIntegral.integral_congr
      rw [uIcc_of_le ha'.le]
      intro r hr
      simp [optical, hq₀ r hr.2, F, h₀ r hr.2]
    have hj : (∫ r in a..R, optical M C χ r) ≤ ∫ _r in a..R, a/(a-2*M) := by
      apply intervalIntegral.integral_mono_on (hab.trans hb).le (hc.intervalIntegrable _ _)
        (continuous_const.intervalIntegrable _ _)
      intro r _
      have hqle : invP C χ r ≤ 1 := by
        simpa [invP] using one_div_le_one_div_of_le zero_lt_one (hP r)
      exact (div_le_div_of_nonneg_right hqle (hF' r).le).trans
        (by simpa using one_div_le_one_div_of_le (div_pos hd ha') (hF r))
    unfold flight
    rw [← intervalIntegral.integral_add_adjacent_intervals (hc.intervalIntegrable 0 a)
      (hc.intervalIntegrable a R), hi, intervalIntegral.integral_const, smul_eq_mul]
    rw [intervalIntegral.integral_const, smul_eq_mul] at hj
    refine (mul_le_mul_of_nonneg_left (add_le_add le_rfl hj) (by norm_num : (0:ℝ) ≤ 2)).trans_eq ?_
    ring
  · intro E hE
    obtain ⟨hi, hz, he⟩ := diameterIntegral ha' hab _ hq
      (fun r hr => (hq₀ r hr).trans (hq₀ a le_rfl).symm)
      (fun r hr => (hq₁ r hr).trans (hq₁ b le_rfl).symm) E
    refine ⟨hi, hz, he, ?_, ?_⟩
    · have hmin (r : ℝ) : invP C χ a ≤ invP C χ r := by
        rw [hq₀ a le_rfl]
        exact one_div_le_one_div_of_le (hP' r)
          (sub_le_self _ (mul_nonneg (sub_nonneg.mpr hC.le) (hχb r).1))
      have hlow := weightedFTC a b ha' hab _ hq hmin
      rw [hq₀ a le_rfl, hq₁ b le_rfl] at hlow
      unfold radialWeight
      rw [he, mul_div_assoc]
      exact mul_le_mul_of_nonpos_left hlow (by linarith)
    · have hsmall : 1/C < 1 := by simpa using one_div_lt_one_div_of_lt zero_lt_one hC
      exact div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by linarith) (sub_pos.mpr hsmall)) hb'

/- No monotonicity is needed for the curvature deficit. This theorem
   concerns the optical and affine integrals, not global achronality. -/
theorem arbitrarily_short (M R : ℝ) (hM : 0 < M) (hR : 2*M < R) :
    (∀ a b C χ, admissible M R a b C χ → estimates M R a b C χ) ∧
    (∀ ε : ℝ, 0 < ε →
      let a := R - width M R ε
      let b := R - width M R ε / 2
      let C := 2 + 8*R/ε
      admissible M R a b C (step a b) ∧ Monotone (step a b) ∧
      estimates M R a b C (step a b) ∧
      flight M R C (step a b) < min ε (2*R)) := by
  refine ⟨fun _ _ _ _ => shellEstimates hM, ?_⟩
  intro ε hε a b C
  have hr : 0 < R := by linarith
  have hw : 0 < width M R ε := by
    have := sub_pos.mpr hR
    unfold width
    positivity
  have hw₁ : width M R ε ≤ (R-2*M)/8 := min_le_left _ _
  have hw₂ : width M R ε * (16*R) ≤ ε*(R-2*M) :=
    (le_div_iff₀ (by positivity : 0 < 16*R)).mp (min_le_right _ _)
  have ha : 2*M < a := by unfold a; linarith
  have hab : a < b := by unfold a b; linarith
  have hb : b < R := by unfold b; linarith
  have hC : 2 < C := lt_add_of_pos_right _ (by positivity)
  obtain ⟨had, hmon⟩ := smoothChoice ha hab hb (lt_trans (by norm_num) hC)
  have hest := shellEstimates hM had
  refine ⟨had, hmon, hest, lt_of_le_of_lt hest.2.2.2.1 ?_⟩
  have hc : 0 < C := by linarith
  have he : 8*R < ε*C := by
    unfold C
    field_simp
    linarith
  have hi : 2*a/C < ε/4 := (div_lt_iff₀ hc).mpr (by linarith)
  have hj : 2*a/C < R := (div_lt_iff₀ hc).mpr (by nlinarith)
  have hd : (R-2*M)/2 ≤ a-2*M := by unfold a; linarith
  have ht : 2*(R-a)*a/(a-2*M) ≤ ε/4 := by
    apply (div_le_iff₀ (sub_pos.mpr ha)).mpr
    have hl := mul_le_mul_of_nonneg_left (hab.trans hb).le hw.le
    have he' := mul_le_mul_of_nonneg_left hd hε.le
    unfold a at *
    linarith only [hl, he', hw₂]
  have hu : 2*(R-a)*a/(a-2*M) ≤ R/2 := by
    apply (div_le_iff₀ (sub_pos.mpr ha)).mpr
    have hl := mul_le_mul_of_nonneg_left (hab.trans hb).le hw.le
    have hd' := mul_le_mul_of_nonneg_left hd hr.le
    have hw' := mul_le_mul_of_nonneg_right hw₁ hr.le
    unfold a at *
    linarith only [hl, hd', hw']
  exact lt_min (by linarith) (by linarith)

end
end FastShell
