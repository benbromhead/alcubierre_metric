import Mathlib

/-!
Corner {α = 0, β < 0}, WEC law, plane-symmetric and H²-symmetric classes
(task #439, corner2.md).  Kernel of Theorem P / Theorem H.

(1) Pointwise lemma.  At a point of a negative-type chart (g = u⁻² g₀, g₀ = η
(κ = 0, plane symmetry) or g₀ = dS₂ × H² (κ = 1)), u depending only on the
2D factor, in a null frame k, l of that factor with g₀(k,l) = -1:
ukk = K(k,k), ull = K(l,l), ukl = K(k,l) (K = g₀-Hessian of u),
uk = du(k), ul = du(l), b = -β > 0.  Hypotheses (for every s > 0):
R_nn ≤ 0 for the null vectors n = t̂ + e (e transverse),
G(t̂,t̂) ≤ -3/b (negative type) in the 2D frames t̂, and NEC along k.
Conclusion: uk * ul ≤ -1/(4b) + κ u²/2.
(2) End lemma: if φ > 0, φ → 0 at 0⁺ and φ φ' ≥ c > 0 on (0,1),
then φ φ'' is not integrable on (0,1).
(3) Algebra combining (1) with concavity along l (ul ≥ -u/δ).
-/

namespace CornerPlane

theorem alg1 (b u ukk ull ukl uk ul κ : ℝ) (hb : 0 < b) (hu : 0 < u) (hκ : 0 ≤ κ) (hkk : ukk ≤ 0) (hll : ull ≤ 0)
    (hN1 : ∀ s : ℝ, 0 < s → s * ukk + 2 * ukl + ull / s ≤ 2 * κ * u)
    (hN2 : ∀ s : ℝ, 0 < s → u * (s * ukk - 2 * ukl + ull / s) + 6 * uk * ul - κ * u ^ 2 ≤ -3 / b)
    (hNEC : 0 ≤ ukk * (1 / (2 * b) + 2 * uk * ul - κ * u ^ 2)) :
    uk * ul ≤ -1 / (4 * b) + κ * u ^ 2 / 2 := by
  rcases lt_or_eq_of_le hkk with hlt | heq
  · have h : 1 / (2 * b) + 2 * uk * ul - κ * u ^ 2 ≤ 0 := by
      by_contra hc
      push Not at hc
      have := mul_neg_of_neg_of_pos hlt hc
      linarith
    have e1 : 1 / (2 * b) = 2 * (1 / (4 * b)) := by field_simp; ring
    have e2 : -1 / (4 * b) = -(1 / (4 * b)) := by ring
    rw [e1] at h; rw [e2]; nlinarith
  · subst heq
    -- K_kl ≤ κ u
    have hkl : ukl ≤ κ * u := by
      by_contra hc
      push Not at hc
      have hd : 0 < ukl - κ * u := by linarith
      have hs : 0 < (-ull + 1) / (ukl - κ * u) := div_pos (by linarith) hd
      have h := hN1 _ hs
      have h2 : ull / ((-ull + 1) / (ukl - κ * u)) = ull * (ukl - κ * u) / (-ull + 1) := by
        field_simp
      rw [h2] at h
      have h3 : ull * (ukl - κ * u) / (-ull + 1) > -(ukl - κ * u) := by
        rw [gt_iff_lt, lt_div_iff₀ (by linarith)]
        nlinarith
      nlinarith
    -- 6 uk ul + 3/b ≤ 3 κ u^2
    have key : 6 * uk * ul + 3 / b ≤ 3 * κ * u ^ 2 := by
      by_contra hc
      push Not at hc
      set d := 6 * uk * ul + 3 / b - 3 * κ * u ^ 2 with hd
      have hdpos : 0 < d := by linarith
      have hs : 0 < (u * (-ull) + 1) / d := div_pos (by nlinarith) hdpos
      have h := hN2 _ hs
      have h2 : u * (((u * (-ull) + 1) / d) * 0 - 2 * ukl + ull / ((u * (-ull) + 1) / d))
          = -2 * u * ukl + u * ull * d / (u * (-ull) + 1) := by
        field_simp
        ring
      rw [h2] at h
      have h3 : u * ull * d / (u * (-ull) + 1) > -d := by
        rw [gt_iff_lt, lt_div_iff₀ (by nlinarith)]
        nlinarith
      have h4 : -2 * u * ukl ≥ -2 * u * (κ * u) := by nlinarith
      have e3 : (3:ℝ) / b = -(-3 / b) := by ring
      nlinarith
    have e4 : (3:ℝ) / b = 12 * (1 / (4 * b)) := by field_simp; ring
    have e2 : -1 / (4 * b) = -(1 / (4 * b)) := by ring
    rw [e4] at key; rw [e2]; nlinarith [sq_nonneg u, show 0 < 1 / (4 * b) by positivity]

theorem end2 (φ φ' φ'' : ℝ → ℝ) (c : ℝ) (hc : 0 < c)
    (h1 : ∀ x ∈ Set.Ioo (0:ℝ) 1, HasDerivAt φ (φ' x) x)
    (h2 : ∀ x ∈ Set.Ioo (0:ℝ) 1, HasDerivAt φ' (φ'' x) x)
    (h3 : ContinuousOn φ'' (Set.Ioo 0 1))
    (hpos : ∀ x ∈ Set.Ioo (0:ℝ) 1, 0 < φ x)
    (hlim : Filter.Tendsto φ (nhdsWithin 0 (Set.Ioi 0)) (nhds 0))
    (hc' : ∀ x ∈ Set.Ioo (0:ℝ) 1, c ≤ φ x * φ' x) :
    ¬ MeasureTheory.IntegrableOn (fun x => φ x * φ'' x) (Set.Ioo 0 1) := by
  intro hint
  set M := ∫ x in Set.Ioo (0:ℝ) 1, |φ x * φ'' x| with hM
  set F : ℝ → ℝ := fun t => φ t * φ' t - c * Real.log (φ t) with hF
  set F' : ℝ → ℝ := fun t => φ' t * φ' t + φ t * φ'' t - c * (φ' t / φ t) with hF'
  have key : ∀ ε, 0 < ε → ε < 1/2 → F ε ≤ F (1/2) + M := by
    intro ε hε hε2
    have hsub : Set.uIcc ε (1/2) ⊆ Set.Ioo (0:ℝ) 1 := by
      intro x hx
      rw [Set.uIcc_of_le (by linarith)] at hx
      exact ⟨by linarith [hx.1], by linarith [hx.2]⟩
    have hderF : ∀ x ∈ Set.uIcc ε (1/2), HasDerivAt F (F' x) x := by
      intro x hx
      have hx' := hsub hx
      have hp := hpos x hx'
      have := ((h1 x hx').mul (h2 x hx')).sub (((h1 x hx').log hp.ne').const_mul c)
      convert this using 1
    have hcφ : ContinuousOn φ (Set.uIcc ε (1/2)) := fun x hx =>
      (h1 x (hsub hx)).continuousAt.continuousWithinAt
    have hcφ' : ContinuousOn φ' (Set.uIcc ε (1/2)) := fun x hx =>
      (h2 x (hsub hx)).continuousAt.continuousWithinAt
    have hcφ'' : ContinuousOn φ'' (Set.uIcc ε (1/2)) := h3.mono hsub
    have hcontF' : ContinuousOn F' (Set.uIcc ε (1/2)) := by
      apply ContinuousOn.sub ((hcφ'.mul hcφ').add (hcφ.mul hcφ''))
      exact continuousOn_const.mul (hcφ'.div hcφ (fun x hx => (hpos x (hsub hx)).ne'))
    have hcontf : ContinuousOn (fun x => φ x * φ'' x) (Set.uIcc ε (1/2)) := hcφ.mul hcφ''
    have hle : ∫ x in ε..(1/2), φ x * φ'' x ≤ ∫ x in ε..(1/2), F' x := by
      apply intervalIntegral.integral_mono_on (by linarith) hcontf.intervalIntegrable
        hcontF'.intervalIntegrable
      intro x hx
      have hx' : x ∈ Set.Ioo (0:ℝ) 1 := ⟨by linarith [hx.1], by linarith [hx.2]⟩
      have hp := hpos x hx'
      have hq := hc' x hx'
      have hd : c / φ x ≤ φ' x := by rw [div_le_iff₀ hp]; linarith
      have hd0 : 0 < φ' x := lt_of_lt_of_le (div_pos hc hp) hd
      have : c * (φ' x / φ x) ≤ φ' x * φ' x := by
        calc c * (φ' x / φ x) = φ' x * (c / φ x) := by ring
          _ ≤ φ' x * φ' x := mul_le_mul_of_nonneg_left hd hd0.le
      simp only [hF']
      linarith
    have hFTC := intervalIntegral.integral_eq_sub_of_hasDerivAt hderF hcontF'.intervalIntegrable
    have hbound : -M ≤ ∫ x in ε..(1/2), φ x * φ'' x := by
      rw [intervalIntegral.integral_of_le (by linarith)]
      have h4 : |∫ x in Set.Ioc ε (1/2), φ x * φ'' x| ≤ M := by
        calc _ ≤ ∫ x in Set.Ioc ε (1/2), |φ x * φ'' x| := MeasureTheory.abs_integral_le_integral_abs
          _ ≤ M := by
            apply MeasureTheory.setIntegral_mono_set hint.abs
            · exact Filter.Eventually.of_forall (fun x => abs_nonneg _)
            · exact Filter.Eventually.of_forall (fun x hx => ⟨by linarith [hx.1], by linarith [hx.2]⟩)
      linarith [neg_abs_le (∫ x in Set.Ioc ε (1/2), φ x * φ'' x)]
    linarith
  set K := F (1/2) + M - c
  have hev : ∀ᶠ x in nhdsWithin (0:ℝ) (Set.Ioi 0), φ x < Real.exp (-K / c) ∧ x ∈ Set.Ioo (0:ℝ) (1/2) := by
    refine (hlim.eventually (gt_mem_nhds (Real.exp_pos _))).and ?_
    exact Ioo_mem_nhdsGT (by norm_num)
  obtain ⟨ε, hε1, hε2⟩ := hev.exists
  have hεI : ε ∈ Set.Ioo (0:ℝ) 1 := ⟨hε2.1, by linarith [hε2.2]⟩
  have hk := key ε hε2.1 hε2.2
  have hp := hpos ε hεI
  have hq := hc' ε hεI
  have hlog : Real.log (φ ε) < -K / c := by
    rw [Real.log_lt_iff_lt_exp hp]; exact hε1
  have : c * Real.log (φ ε) < -K := by
    have := mul_lt_mul_of_pos_left hlog hc
    rwa [mul_div_cancel₀ _ hc.ne'] at this
  simp only [hF] at hk
  linarith

theorem alg3 (b δ u x y : ℝ) (hb : 0 < b) (hδ : 0 < δ) (hu : 0 < u) (hxy : x * y ≤ -1 / (8 * b))
    (hy1 : -u / δ ≤ y) (hy2 : y < 0) :
    δ / (8 * b) ≤ u * x ∧ δ / (8 * b) - u ^ 2 / δ ≤ u * (x + y) := by
  have h1 : -u ≤ δ * y := by rw [div_le_iff₀ hδ] at hy1; linarith
  have h2 : δ / (8 * b) ≤ u * x := by
    -- δ x y ≤ -δ/(8b), and δ y ≥ -u, x > 0
    have hx : 0 < x := by
      by_contra hc; push Not at hc
      have : 0 ≤ x * y := mul_nonneg_of_nonpos_of_nonpos hc hy2.le
      have : 0 < 1 / (8 * b) := by positivity
      linarith [show -1 / (8 * b) = -(1 / (8 * b)) by ring]
    have e : δ / (8 * b) = δ * (1 / (8 * b)) := by ring
    rw [e]
    have : δ * (x * y) ≤ δ * (-1 / (8 * b)) := mul_le_mul_of_nonneg_left hxy hδ.le
    nlinarith [show -1 / (8 * b) = -(1 / (8 * b)) by ring]
  refine ⟨h2, ?_⟩
  have h3 : -(u ^ 2 / δ) ≤ u * y := by
    have := mul_le_mul_of_nonneg_left hy1 hu.le
    have e : u * (-u / δ) = -(u ^ 2 / δ) := by ring
    linarith
  nlinarith


theorem corner_plane :
    (∀ b u ukk ull ukl uk ul κ : ℝ, 0 < b → 0 < u → 0 ≤ κ → ukk ≤ 0 → ull ≤ 0 →
      (∀ s : ℝ, 0 < s → s * ukk + 2 * ukl + ull / s ≤ 2 * κ * u) →
      (∀ s : ℝ, 0 < s → u * (s * ukk - 2 * ukl + ull / s) + 6 * uk * ul - κ * u ^ 2 ≤ -3 / b) →
      0 ≤ ukk * (1 / (2 * b) + 2 * uk * ul - κ * u ^ 2) →
      uk * ul ≤ -1 / (4 * b) + κ * u ^ 2 / 2) ∧
    (∀ (φ φ' φ'' : ℝ → ℝ) (c : ℝ), 0 < c →
      (∀ x ∈ Set.Ioo (0:ℝ) 1, HasDerivAt φ (φ' x) x) →
      (∀ x ∈ Set.Ioo (0:ℝ) 1, HasDerivAt φ' (φ'' x) x) →
      ContinuousOn φ'' (Set.Ioo 0 1) →
      (∀ x ∈ Set.Ioo (0:ℝ) 1, 0 < φ x) →
      Filter.Tendsto φ (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) →
      (∀ x ∈ Set.Ioo (0:ℝ) 1, c ≤ φ x * φ' x) →
      ¬ MeasureTheory.IntegrableOn (fun x => φ x * φ'' x) (Set.Ioo 0 1)) ∧
    (∀ b δ u x y : ℝ, 0 < b → 0 < δ → 0 < u → x * y ≤ -1 / (8 * b) → -u / δ ≤ y → y < 0 →
      δ / (8 * b) ≤ u * x ∧ δ / (8 * b) - u ^ 2 / δ ≤ u * (x + y)) := by
  exact ⟨alg1, end2, alg3⟩

end CornerPlane
