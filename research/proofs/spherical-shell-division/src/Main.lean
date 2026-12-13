import Mathlib

open MeasureTheory Set Filter Topology

noncomputable section
namespace Shell28

def quotient (a : ℝ) (g : ℝ → ℝ) (dbl : Bool) : ℝ :=
  ∫ t in (0 : ℝ)..a, (g t / t ^ (if dbl then 2 else 1 : ℕ)) ^ 2

def cost (a : ℝ) (g : ℝ → ℝ) (dbl : Bool) : ℝ :=
  if dbl then (16 / 9) * ∫ t in (0 : ℝ)..a, (deriv (deriv g) t) ^ 2
  else 4 * ∫ t in (0 : ℝ)..a, (deriv g t) ^ 2

/-- The solution has finite shell energy; no trace values or estimates assumed. -/
def slice (a : ℝ) (g : ℝ → ℝ) (dbl : Bool) : Prop :=
  0 < a ∧ AbsolutelyContinuousOnInterval g 0 a ∧
  IntervalIntegrable (fun t => (g t / t ^ (if dbl then 2 else 1 : ℕ)) ^ 2) volume 0 a ∧
  if dbl then DifferentiableAt ℝ g 0 ∧ AbsolutelyContinuousOnInterval (deriv g) 0 a ∧
    IntervalIntegrable (fun t => (deriv (deriv g) t) ^ 2) volume 0 a
  else IntervalIntegrable (fun t => (deriv g t) ^ 2) volume 0 a

private theorem trace_zero {a L : ℝ} {f : ℝ → ℝ} (ha : 0 < a)
    (hf : IntervalIntegrable f volume 0 a)
    (h : Tendsto (fun t => t ^ 2 * f t) (𝓝[>] 0) (𝓝 L)) (hL : 0 ≤ L) : L = 0 := by
  by_contra hn
  have hp := lt_of_le_of_ne hL (Ne.symm hn)
  have ev : ∀ᶠ t in 𝓝[>] (0 : ℝ), L / 2 < t ^ 2 * f t ∧ t ≤ a ∧ t ≤ 1 := by
    filter_upwards [h.eventually (lt_mem_nhds (half_lt_self hp)), Ioc_mem_nhdsGT ha,
      Ioc_mem_nhdsGT (zero_lt_one : (0 : ℝ) < 1)] with t ht hta ht1
    exact ⟨ht, hta.2, ht1.2⟩
  obtain ⟨u, hu, hus⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp ev
  change 0 < u at hu
  have hsub : uIcc 0 u ⊆ uIcc 0 a := by
    rw [uIcc_of_le hu.le, uIcc_of_le ha.le]
    exact Icc_subset_Icc_right (hus (right_mem_Ioc.mpr hu)).2.1
  have hi : IntervalIntegrable (fun x : ℝ => x⁻¹) volume 0 u := by
    refine ((hf.mono_set hsub).const_mul (2 / L)).mono_fun
      (by exact (measurable_id.inv).aestronglyMeasurable) ?_
    rw [uIoc_of_le hu.le]
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
    obtain ⟨htf, _, ht1⟩ := hus ht
    have ht0 := ht.1
    change ‖t⁻¹‖ ≤ ‖2 / L * f t‖
    rw [Real.norm_eq_abs, abs_of_pos (inv_pos.mpr ht0), Real.norm_eq_abs]
    apply le_trans _ (le_abs_self _)
    rw [inv_eq_one_div]
    field_simp
    nlinarith [mul_le_mul_of_nonneg_left ht1 hp.le, mul_pos ht0 hp]
  rcases intervalIntegrable_inv_iff.mp hi with he|he
  · exact hu.ne he
  · exact he left_mem_uIcc

private theorem regular {a e : ℝ} (ha : 0 < a) (he : 0 < e) (m : ℕ)
    {f : ℝ → ℝ} (hf : IntervalIntegrable (fun t => (f t) ^ 2) volume 0 a) :
    IntervalIntegrable (fun t => (f t / (t + e) ^ m) ^ 2) volume 0 a := by
  simp_rw [div_pow, div_eq_mul_inv]
  apply hf.mul_continuousOn
  apply ContinuousOn.inv₀ (by fun_prop)
  intro t ht
  rw [uIcc_of_le ha.le] at ht
  exact pow_ne_zero _ (pow_ne_zero _ (add_pos_of_nonneg_of_pos ht.1 he).ne')

private theorem square (q u v : ℝ) :
    q ^ 2 * u ^ 2 + 2 * q * (2 * v * u - q * u ^ 2) ≤ 4 * v ^ 2 := by
  nlinarith only [sq_nonneg (q * u - 2 * v)]

private theorem weighted {a e : ℝ} {g : ℝ → ℝ} (ha : 0 < a) (he : 0 < e) (m : ℕ)
    (hg : AbsolutelyContinuousOnInterval g 0 a) (h0 : g 0 = 0)
    (hd : IntervalIntegrable (fun t => (deriv g t) ^ 2) volume 0 a) :
    (2 * (m : ℝ) + 1) ^ 2 * (∫ t in (0 : ℝ)..a, (g t / (t + e) ^ (m + 1)) ^ 2) ≤
      4 * ∫ t in (0 : ℝ)..a, (deriv g t / (t + e) ^ m) ^ 2 := by
  let q := 2 * (m : ℝ) + 1
  let F := fun t : ℝ => g t * g t * ((t + e) ^ (2 * m + 1))⁻¹
  have hp : ∀ t ∈ uIcc 0 a, 0 < t + e := by
    rw [uIcc_of_le ha.le]
    exact fun _ ht => add_pos_of_nonneg_of_pos ht.1 he
  have hF : AbsolutelyContinuousOnInterval F 0 a := by
    apply (hg.mul hg).mul (g := fun t => ((t + e) ^ (2 * m + 1))⁻¹)
    apply ContDiffOn.absolutelyContinuousOnInterval
    exact (show ContDiffOn ℝ 1 (fun t : ℝ => (t + e) ^ (2*m+1)) (uIcc 0 a) by fun_prop).inv
      (fun t ht => pow_ne_zero _ (hp t ht).ne')
  have hder : ∀ᵐ t : ℝ, t ∈ uIcc 0 a → deriv F t =
      2 * (deriv g t / (t + e) ^ m) * (g t / (t + e) ^ (m+1)) -
        q * (g t / (t + e) ^ (m+1)) ^ 2 := by
    filter_upwards [hg.ae_differentiableAt] with t ht
    intro hta
    have ht0 := (hp t hta).ne'
    have h1 : HasDerivAt (fun t : ℝ => t + e) 1 t := (hasDerivAt_id' t).add_const e
    have h2 := (ht hta).hasDerivAt
    have h3 := (h2.mul h2).mul (((h1.fun_pow (2*m+1)).inv (pow_ne_zero _ ht0)))
    rw [show deriv F t = _ from h3.deriv]
    simp only [Pi.mul_apply, Pi.inv_apply, Nat.add_sub_cancel, Nat.cast_add, Nat.cast_mul,
      Nat.cast_ofNat, Nat.cast_one, q, pow_succ, Nat.mul_comm 2 m, pow_mul]
    field_simp
    ring
  have h1 := (regular ha he (m+1) ((hg.continuousOn.pow 2).intervalIntegrable)).const_mul (q^2)
  have h2 := hF.intervalIntegrable_deriv.const_mul (2*q)
  have h3 := (regular ha he m hd).const_mul 4
  have hh := intervalIntegral.integral_mono_ae_restrict ha.le (h1.add h2) h3 (by
    filter_upwards [ae_restrict_of_ae hder, ae_restrict_mem measurableSet_Icc] with t ht hta
    rw [← uIcc_of_le ha.le] at hta
    rw [ht hta]
    exact square _ _ _)
  rw [intervalIntegral.integral_add h1 h2, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    hF.integral_deriv_eq_sub] at hh
  have hF0 : F 0 = 0 := by simp [F, h0]
  have hFa : 0 ≤ F a := by
    unfold F
    rw [← sq]
    positivity
  apply le_trans _ hh
  exact le_add_of_nonneg_right (mul_nonneg (by unfold q; positivity) (by simpa [hF0] using hFa))

private theorem release {a K : ℝ} {g : ℝ → ℝ} (ha : 0 < a) (m : ℕ)
    (hg : AbsolutelyContinuousOnInterval g 0 a)
    (hi : IntervalIntegrable (fun t => (g t / t ^ m) ^ 2) volume 0 a)
    (h : ∀ e : ℝ, 0 < e → (∫ t in (0 : ℝ)..a, (g t / (t+e) ^ m) ^ 2) ≤ K) :
    (∫ t in (0 : ℝ)..a, (g t / t ^ m) ^ 2) ≤ K := by
  apply le_of_tendsto (f := fun e : ℝ => ∫ t in (0 : ℝ)..a, (g t / (t+e) ^ m) ^ 2)
    (x := 𝓝[>] 0) _ (eventually_mem_nhdsWithin.mono fun e he => h e he)
  refine intervalIntegral.tendsto_integral_filter_of_dominated_convergence _ ?_ ?_ hi ?_
  · filter_upwards [self_mem_nhdsWithin] with e he
    rw [uIoc_of_le ha.le]
    exact ((intervalIntegrable_iff_integrableOn_Ioc_of_le ha.le).mp
      (regular ha he m (hg.continuousOn.pow 2).intervalIntegrable)).aestronglyMeasurable
  · filter_upwards [self_mem_nhdsWithin] with e he
    change 0 < e at he
    rw [uIoc_of_le ha.le]
    refine Eventually.of_forall fun t ht => ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _), div_pow, div_pow]
    exact div_le_div_of_nonneg_left (sq_nonneg _) (pow_pos (pow_pos ht.1 _) _)
      (pow_le_pow_left₀ (pow_nonneg ht.1.le _) (pow_le_pow_left₀ ht.1.le (by linarith) _) _)
  · rw [uIoc_of_le ha.le]
    refine Eventually.of_forall fun t ht => ?_
    have hs : Tendsto (fun e : ℝ => t + e) (𝓝[>] 0) (𝓝 t) := by
      have h0 : Tendsto (fun e : ℝ => e) (𝓝[>] 0) (𝓝 0) := tendsto_id.mono_left nhdsWithin_le_nhds
      simpa using h0.const_add t
    exact (tendsto_const_nhds.div (hs.pow m) (pow_ne_zero _ ht.1.ne')).pow 2

private theorem one_trace {a : ℝ} {g : ℝ → ℝ} (ha : 0 < a)
    (hg : AbsolutelyContinuousOnInterval g 0 a)
    (hi : IntervalIntegrable (fun t => (g t / t) ^ 2) volume 0 a) : g 0 = 0 := by
  have hlim : Tendsto g (𝓝[>] 0) (𝓝 (g 0)) := by
    apply (hg.continuousOn.continuousWithinAt left_mem_uIcc).tendsto.mono_left
    apply nhdsWithin_le_of_mem
    rw [uIcc_of_le ha.le]
    exact mem_of_superset (Ioc_mem_nhdsGT ha) Ioc_subset_Icc_self
  have hz := trace_zero ha hi (L := (g 0)^2) (by
    apply (hlim.pow 2).congr'
    filter_upwards [self_mem_nhdsWithin] with t ht
    change 0 < t at ht
    field_simp) (sq_nonneg _)
  simpa using hz

private theorem normal (a : ℝ) (g : ℝ → ℝ) (dbl : Bool) (hs : slice a g dbl) :
    g 0 = 0 ∧ (dbl = true → deriv g 0 = 0) ∧ quotient a g dbl ≤ cost a g dbl := by
  rcases hs with ⟨ha,hg,hi,hd⟩
  cases dbl
  · simp only [Bool.false_eq_true, ite_false, pow_one] at hi hd
    have hz := one_trace ha hg hi
    refine ⟨hz, by simp, release ha 1 hg (by simpa using hi) ?_⟩
    intro e he
    simpa [cost] using weighted ha he 0 hg hz hd
  · simp only [ite_true] at hi hd
    rcases hd with ⟨hd0,hdg,hdd⟩
    have hz : g 0 = 0 := by
      apply one_trace ha hg
      refine IntervalIntegrable.congr ?_ (hi.mul_continuousOn (g := fun t => t ^ 2) (by fun_prop))
      rw [uIoc_of_le ha.le]
      intro t ht
      have ht0 := ht.1
      dsimp only
      field_simp
    have hdz : deriv g 0 = 0 := by
      have hlim := (hasDerivAt_iff_tendsto_slope.mp hd0.hasDerivAt).mono_left (nhdsGT_le_nhdsNE 0)
      have hh := trace_zero ha hi (L := (deriv g 0)^2) (by
        apply (hlim.pow 2).congr'
        filter_upwards [self_mem_nhdsWithin] with t ht
        change 0 < t at ht
        simp only [slope_def_field, hz, sub_zero]
        field_simp) (sq_nonneg _)
      simpa using hh
    refine ⟨hz, fun _ => hdz, release ha 2 hg hi ?_⟩
    intro e he
    have h1 := weighted ha he 0 hdg hdz hdd
    have h2 := weighted ha he 1 hg hz (hdg.continuousOn.pow 2).intervalIntegrable
    norm_num [cost] at h1 h2 ⊢
    linarith only [h1,h2]

/-- One-sided normal division, then angular aggregation and forced absorption. -/
theorem shell_division_absorption :
    (∀ a g dbl, slice a g dbl → g 0 = 0 ∧ (dbl = true → deriv g 0 = 0) ∧
      quotient a g dbl ≤ cost a g dbl) ∧
    (∀ {Ω : Type} [MeasurableSpace Ω] (μ : Measure Ω) (a w : Ω → ℝ)
      (g : Ω → ℝ → ℝ) (dbl : Ω → Bool) (A B C U D M : ℝ),
      (∀ᵐ i ∂μ, 0 ≤ w i ∧ slice (a i) (g i) (dbl i)) →
      Integrable (fun i => w i * quotient (a i) (g i) (dbl i)) μ →
      Integrable (fun i => w i * cost (a i) (g i) (dbl i)) μ →
      A ^ 2 ≤ D + (∫ i, w i * quotient (a i) (g i) (dbl i) ∂μ) →
      D + (∫ i, w i * cost (a i) (g i) (dbl i) ∂μ) ≤ C * U ^ 4 + M →
      0 ≤ U → 0 ≤ C → U ^ 3 ≤ B * A ^ 2 → (2 * C) ^ 3 * B ^ 4 * A ^ 2 ≤ 1 →
      A ^ 2 ≤ 2 * M ∧ (M = 0 → A = 0)) := by
  refine ⟨normal, ?_⟩
  intro Ω _ μ a w g dbl A B C U D M hs hi hj ha hc hu hc0 hinter hsmall
  have ham := ha.trans ((add_le_add_right (integral_mono_ae hi hj (by
    filter_upwards [hs] with i h
    exact mul_le_mul_of_nonneg_left (normal _ _ _ h.2).2.2 h.1)) D).trans hc)
  have hcu : 2 * C * U ^ 4 ≤ A ^ 2 := by
    apply le_of_pow_le_pow_left₀ (n := 3) (by decide) (sq_nonneg _)
    calc (2 * C * U ^ 4) ^ 3 = (2 * C)^3 * (U^3)^4 := by ring
      _ ≤ (2 * C)^3 * (B * A^2)^4 :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hinter _) (by positivity)
      _ = ((2 * C)^3 * B^4 * A^2) * (A^2)^3 := by ring
      _ ≤ (A^2)^3 := mul_le_of_le_one_left (by positivity) hsmall
  exact ⟨by linarith, fun hm => by nlinarith⟩

end Shell28
