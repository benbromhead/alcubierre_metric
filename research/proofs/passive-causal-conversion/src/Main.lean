import Mathlib

open MeasureTheory Set
namespace Meter30

private theorem perturbation
    {X : Type*} [Preorder X] [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ClosedIicTopology X] [MeasurableSpace X] [OpensMeasurableSpace X]
    {μ : Measure X} [IsFiniteMeasure μ] {a U B : X → ℝ}
    (ha : Continuous a) (hU : Continuous U)
    (hn : ∀ x, 0 ≤ B x) (hb : Monotone B)
    (hs : ∀ x, (∫ y in Iic x, |a y| ∂μ) ≤ 1 / 4)
    (he : ∀ x, U x = B x + ∫ y in Iic x, a y * U y ∂μ) (x : X) :
    |U x - B x| ≤ B x / 3 := by
  obtain ⟨z, hz, hmax⟩ := (isClosed_Iic (a := x)).isCompact.exists_isMaxOn
    ⟨x, le_rfl⟩ hU.abs.continuousOn
  have step : ∀ t ≤ x, |U t - B t| ≤ 1 / 4 * |U z| := by
    intro t ht
    have cp := (isClosed_Iic (a := t)).isCompact
    calc
      |U t - B t| = |∫ y in Iic t, a y * U y ∂μ| := by rw [he t, add_sub_cancel_left]
      _ ≤ ∫ y in Iic t, |a y * U y| ∂μ := abs_integral_le_integral_abs
      _ ≤ ∫ y in Iic t, |a y| * |U z| ∂μ := by
        apply setIntegral_mono_on
          ((ha.mul hU).abs.continuousOn.integrableOn_compact cp)
          ((ha.abs.mul continuous_const).continuousOn.integrableOn_compact cp)
          isClosed_Iic.measurableSet
        intro y hy
        change |a y * U y| ≤ |a y| * |U z|
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (hmax (mem_Iic.mpr (le_trans (mem_Iic.mp hy) ht))) (abs_nonneg _)
      _ = (∫ y in Iic t, |a y| ∂μ) * |U z| := integral_mul_const _ _
      _ ≤ 1 / 4 * |U z| := mul_le_mul_of_nonneg_right (hs t) (abs_nonneg _)
  have hz' : |U z| ≤ |U z - B z| + B z := by
    simpa only [sub_add_cancel, abs_of_nonneg (hn z)] using abs_add_le (U z - B z) (B z)
  linarith only [step x le_rfl, step z hz, hz', hb (mem_Iic.mp hz)]

theorem passive_echo
    {X : Type*} [Preorder X] [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ClosedIicTopology X] [MeasurableSpace X] [OpensMeasurableSpace X]
    {μ : Measure X} [IsFiniteMeasure μ] {q k F D M : X → ℝ}
    (cq : Continuous q) (ck : Continuous k) (cd : Continuous D) (cm : Continuous M)
    (hk : ∀ x, 0 ≤ k x) (hf : ∀ x, 0 ≤ F x) (hm : Monotone F)
    (hq : ∀ x, (∫ y in Iic x, |q y| ∂μ) ≤ 1 / 4)
    (hd : ∀ x, (∫ y in Iic x, |q y - 2 * k y| ∂μ) ≤ 1 / 4)
    (ed : ∀ x, D x = F x + ∫ y in Iic x, (q y - 2 * k y) * D y ∂μ)
    (em : ∀ x, M x = (∫ y in Iic x, k y * D y ∂μ) + ∫ y in Iic x, q y * M y ∂μ)
    (x : X) :
    |D x - F x| ≤ F x / 3 ∧
    |M x - (∫ y in Iic x, k y * D y ∂μ)| ≤ (∫ y in Iic x, k y * D y ∂μ) / 3 ∧
    0 ≤ M x ∧
    ∀ S : Set X, MeasurableSet S → S ⊆ Iic x → 0 < μ.real S →
      ∀ a b : ℝ, 0 < a → 0 < b → (∀ y ∈ S, a ≤ F y) → (∀ y ∈ S, b ≤ k y) →
        4 / 9 * μ.real S * a * b ≤ M x ∧ 0 < M x := by
  have hD := perturbation (a := fun y => q y - 2 * k y)
    (cq.sub (continuous_const.mul ck)) cd hf hm hd ed
  have lower (y : X) : 2 / 3 * F y ≤ D y := by
    linarith only [(abs_le.mp (hD y)).1]
  let J (t : X) := ∫ y in Iic t, k y * D y ∂μ
  have kn (y : X) : 0 ≤ k y * D y :=
    mul_nonneg (hk y) ((mul_nonneg (by norm_num) (hf y)).trans (lower y))
  have ji (t : X) : IntegrableOn (fun y => k y * D y) (Iic t) μ :=
    (ck.mul cd).continuousOn.integrableOn_compact isClosed_Iic.isCompact
  have jn (t : X) : 0 ≤ J t := setIntegral_nonneg isClosed_Iic.measurableSet (fun y _ => kn y)
  have jm : Monotone J := by
    intro s t hst
    exact setIntegral_mono_set (ji t) (ae_of_all _ kn) (ae_of_all _ (Iic_subset_Iic.mpr hst))
  have hM := perturbation cq cm jn jm hq em x
  have lm : 2 / 3 * J x ≤ M x := by linarith only [(abs_le.mp hM).1]
  refine ⟨hD x, hM, (mul_nonneg (by norm_num) (jn x)).trans lm, ?_⟩
  intro S hs sub area a b pa pb fa kb
  have cv : μ.real S * (b * (2 / 3 * a)) ≤ J x := by
    calc
      _ = ∫ _y in S, b * (2 / 3 * a) ∂μ := by rw [setIntegral_const, smul_eq_mul]
      _ ≤ ∫ y in S, k y * D y ∂μ := by
        apply setIntegral_mono_on (integrableOn_const (measure_ne_top μ S)) ((ji x).mono_set sub) hs
        intro y hy
        exact mul_le_mul (kb y hy)
          ((mul_le_mul_of_nonneg_left (fa y hy) (by norm_num : (0 : ℝ) ≤ 2 / 3)).trans (lower y))
          (by positivity) (hk y)
      _ ≤ J x := setIntegral_mono_set (ji x) (ae_of_all _ kn) (ae_of_all _ sub)
  have bound : 4 / 9 * μ.real S * a * b ≤ M x := by linarith only [cv, lm]
  exact ⟨bound, lt_of_lt_of_le (by positivity) bound⟩

end Meter30
