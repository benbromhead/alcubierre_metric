import Mathlib

open Set

noncomputable section
namespace FRWRigid

/-- Effective coupling on FRW_k: `F = 1 - 2β X - 2α (Y + 2X)`, `X = H² + k/a²`,
`Y = Ḣ - k/a²` (`R = 6(Y + 2X)`, Schouten slice eigenvalue `X/2`). -/
def Feff (α β k : ℝ) (a H Y : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * (H t ^ 2 + k / a t ^ 2) - 2 * α * (Y t + 2 * (H t ^ 2 + k / a t ^ 2))

/-- `(ρ + p)` of the classical part on FRW_k:
`N = -2 Y F + 2α (Ÿ + 3 H Ẏ + 4 Y (Ḣ - H²))`, `Ḣ = Y + k/a²`. -/
def Ncl (α β k : ℝ) (a H Y Y1 Y2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * Y t * Feff α β k a H Y t
    + 2 * α * (Y2 t + 3 * H t * Y1 t + 4 * Y t * (Y t + k / a t ^ 2 - H t ^ 2))

/-- `(ρ + p)` of the classical part on flat FRW in terms of `H` and its derivatives. -/
def Nflat (α β : ℝ) (H H1 H2 H3 : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * H1 t + 4 * β * H t ^ 2 * H1 t + α * (12 * H1 t ^ 2 + 6 * H t * H2 t + 2 * H3 t)

/-- The monotone quantity `Ω` of flat FRW (`x = 1/a`). -/
def Om (α β : ℝ) (x H H1 H2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  (-2 * α * H2 t - 12 * α * H t * H1 t + 2 * H t - (4 * β / 3 + 12 * α) * H t ^ 3) * x t ^ 3

/-- The companion quantity `Q = x³ (1 + 3α (Ḣ + (9/2) H²))`. -/
def Qf (α : ℝ) (x H H1 : ℝ → ℝ) (t : ℝ) : ℝ :=
  x t ^ 3 * (1 + 3 * α * (H1 t + 9 / 2 * H t ^ 2))

lemma mono_Icc {f f' : ℝ → ℝ} {t0 t1 : ℝ} (hf : ∀ t, HasDerivAt f (f' t) t)
    (hf' : ∀ t, t0 < t → t < t1 → 0 ≤ f' t) :
    ∀ s t, t0 ≤ s → s ≤ t → t ≤ t1 → f s ≤ f t := by
  have hm : MonotoneOn f (Icc t0 t1) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc t0 t1)
    · exact fun t _ => (hf t).continuousAt.continuousWithinAt
    · exact fun t _ => (hf t).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      rw [(hf t).deriv]
      exact hf' t ht.1 ht.2
  intro s t hs hst ht
  exact hm ⟨hs, hst.trans ht⟩ ⟨hs.trans hst, ht⟩ hst

lemma mono_ge {f f' : ℝ → ℝ} {t0 : ℝ} (hf : ∀ t, HasDerivAt f (f' t) t)
    (hf' : ∀ t, t0 < t → 0 ≤ f' t) : ∀ s t, t0 ≤ s → s ≤ t → f s ≤ f t :=
  fun s t hs hst => mono_Icc (t1 := t) hf (fun u hu _ => hf' u hu) s t hs hst le_rfl

lemma rev {f : ℝ → ℝ} {f' t : ℝ} (h : HasDerivAt f f' (-t)) :
    HasDerivAt (fun x => f (-x)) (-f') t := by
  have h2 : HasDerivAt (fun x => f (-x)) (f' * -1) t := HasDerivAt.comp t h (hasDerivAt_neg t)
  exact h2.congr_deriv (by ring)


lemma exists_pos {f f' : ℝ → ℝ} {T d : ℝ} (hd : 0 < d) (hf : ∀ t, HasDerivAt f (f' t) t)
    (h : ∀ t, T < t → d ≤ f' t) : ∃ t, T ≤ t ∧ 0 < f t := by
  have hg : ∀ t, HasDerivAt (fun x => f x - d * x) (f' t - d * 1) t :=
    fun t => (hf t).sub ((hasDerivAt_id t).const_mul d)
  have hm := mono_ge (t0 := T) hg (fun t ht => by have := h t ht; linarith)
  by_cases h0 : 0 < f T
  · exact ⟨T, le_rfl, h0⟩
  · push Not at h0
    have hq : 0 ≤ (-f T) / d := div_nonneg (by linarith) hd.le
    refine ⟨T + (-f T) / d + 1, by linarith, ?_⟩
    have h6 : f T - d * T ≤ f (T + (-f T) / d + 1) - d * (T + (-f T) / d + 1) :=
      hm T (T + (-f T) / d + 1) le_rfl (by linarith)
    have h8 : d * (T + -f T / d + 1) = d * T - f T + d := by
      field_simp
      ring
    linarith

/-- Forward half: a point with `Y > 0` and `(a⁴Y)' ≥ 0` is impossible. -/
theorem forward (α β k : ℝ) (hα : 0 < α) (a H Y Y1 Y2 : ℝ → ℝ)
    (ha : ∀ t, 0 < a t)
    (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hdH : ∀ t, HasDerivAt H (Y t + k / a t ^ 2) t)
    (hdY : ∀ t, HasDerivAt Y (Y1 t) t)
    (hdY1 : ∀ t, HasDerivAt Y1 (Y2 t) t)
    (hF : ∀ t, 0 < Y t → 0 < 1 - 2 * β * (H t ^ 2 + k / a t ^ 2)
      - 2 * α * (Y t + 2 * (H t ^ 2 + k / a t ^ 2)))
    (hN : ∀ t, 0 < Y t → 0 ≤ -2 * Y t * (1 - 2 * β * (H t ^ 2 + k / a t ^ 2)
        - 2 * α * (Y t + 2 * (H t ^ 2 + k / a t ^ 2)))
      + 2 * α * (Y2 t + 3 * H t * Y1 t + 4 * Y t * (Y t + k / a t ^ 2 - H t ^ 2)))
    (t0 : ℝ) (hY0 : 0 < Y t0) (hr0 : 0 ≤ Y1 t0 + 4 * H t0 * Y t0) : False := by
  obtain ⟨P, hPt⟩ : ∃ P : ℝ → ℝ, ∀ t, P t = a t ^ 4 * Y t := ⟨_, fun _ => rfl⟩
  obtain ⟨r, hrt⟩ : ∃ r : ℝ → ℝ, ∀ t, r t = (Y1 t + 4 * H t * Y t) / a t := ⟨_, fun _ => rfl⟩
  obtain ⟨R, hRt⟩ : ∃ R : ℝ → ℝ, ∀ t, R t =
      (Y2 t + 3 * H t * Y1 t + 4 * Y t * (Y t + k / a t ^ 2 - H t ^ 2)) / a t :=
    ⟨_, fun _ => rfl⟩
  have hapos4 : ∀ t, 0 < a t ^ 4 := fun t => pow_pos (ha t) 4
  have hP : ∀ t, HasDerivAt P (a t ^ 5 * r t) t := by
    intro t
    have hane := (ha t).ne'
    have h1 : HasDerivAt (fun x => a x ^ 4 * Y x) _ t := ((hda t).pow 4).mul (hdY t)
    have hfun : P = fun x => a x ^ 4 * Y x := funext hPt
    have e : a t ^ 5 * ((Y1 t + 4 * H t * Y t) / a t) = a t ^ 4 * (Y1 t + 4 * H t * Y t) := by
      field_simp
    rw [hfun, hrt, e]
    refine h1.congr_deriv ?_
    (try norm_num) <;> ring
  have hr : ∀ t, HasDerivAt r (R t) t := by
    intro t
    have hane := (ha t).ne'
    have h1 : HasDerivAt (fun x => (Y1 x + 4 * H x * Y x) / a x) _ t :=
      ((hdY1 t).add (((hdH t).const_mul 4).mul (hdY t))).div (hda t) hane
    have hfun : r = fun x => (Y1 x + 4 * H x * Y x) / a x := funext hrt
    rw [hfun, hRt]
    refine h1.congr_deriv ?_
    simp only [Pi.add_apply, Pi.mul_apply]
    field_simp
    ring
  have hRpos : ∀ t, 0 < Y t → 0 < R t := by
    intro t hY
    rw [hRt]
    apply div_pos _ (ha t)
    have h1 := hN t hY
    have h2 := mul_pos hY (hF t hY)
    by_contra hS
    push Not at hS
    have h3 := mul_nonpos_of_nonneg_of_nonpos hα.le hS
    linarith
  have hp0 : 0 < P t0 := by rw [hPt]; exact mul_pos (hapos4 t0) hY0
  have hr00 : 0 ≤ r t0 := by rw [hrt]; exact div_nonneg hr0 (ha t0).le
  have hYofP : ∀ t, 0 < P t → 0 < Y t := by
    intro t h
    rw [hPt] at h
    by_contra hc
    push Not at hc
    have := mul_nonpos_of_nonneg_of_nonpos (hapos4 t).le hc
    linarith
  -- Step A: P stays positive
  have hA : ∀ t, t0 ≤ t → P t0 / 2 < P t := by
    by_contra hcon
    push Not at hcon
    obtain ⟨tb, htb, hPb⟩ := hcon
    have hPc : Continuous P := continuous_iff_continuousAt.mpr fun t => (hP t).continuousAt
    have hSc : IsClosed (Ici t0 ∩ P ⁻¹' Iic (P t0 / 2)) :=
      isClosed_Ici.inter (isClosed_Iic.preimage hPc)
    have hSn : (Ici t0 ∩ P ⁻¹' Iic (P t0 / 2)).Nonempty := ⟨tb, htb, hPb⟩
    have hSb : BddBelow (Ici t0 ∩ P ⁻¹' Iic (P t0 / 2)) := ⟨t0, fun x hx => hx.1⟩
    have hts : sInf (Ici t0 ∩ P ⁻¹' Iic (P t0 / 2)) ∈ Ici t0 ∩ P ⁻¹' Iic (P t0 / 2) :=
      hSc.csInf_mem hSn hSb
    obtain ⟨ts, htsdef⟩ : ∃ ts, ts = sInf (Ici t0 ∩ P ⁻¹' Iic (P t0 / 2)) := ⟨_, rfl⟩
    rw [← htsdef] at hts
    have hlt : ∀ t, t0 ≤ t → t < ts → 0 < Y t := by
      intro t h1 h2
      apply hYofP
      by_contra hc
      push Not at hc
      have hmem : t ∈ Ici t0 ∩ P ⁻¹' Iic (P t0 / 2) := ⟨h1, by
        show P t ≤ P t0 / 2
        linarith⟩
      have := csInf_le hSb hmem
      rw [← htsdef] at this
      linarith
    have hrm := mono_Icc (t0 := t0) (t1 := ts) hr
      (fun t h1 h2 => (hRpos t (hlt t h1.le h2)).le)
    have hPm := mono_Icc (t0 := t0) (t1 := ts) hP (fun t h1 h2 => by
      have h3 : 0 ≤ r t := le_trans hr00 (hrm t0 t le_rfl h1.le h2.le)
      exact mul_nonneg (pow_pos (ha t) 5).le h3)
    have h4 := hPm t0 ts le_rfl hts.1 le_rfl
    have h5 : P ts ≤ P t0 / 2 := hts.2
    linarith
  have hYpos : ∀ t, t0 ≤ t → 0 < Y t := fun t ht => hYofP t (by linarith [hA t ht])
  have hrmono := mono_ge (t0 := t0) hr (fun t ht => (hRpos t (hYpos t ht.le)).le)
  have hrnn : ∀ t, t0 ≤ t → 0 ≤ r t := fun t ht => le_trans hr00 (hrmono t0 t le_rfl ht)
  have hPmono := mono_ge (t0 := t0) hP
    (fun t ht => mul_nonneg (pow_pos (ha t) 5).le (hrnn t ht.le))
  have hPge : ∀ t, t0 ≤ t → P t0 ≤ P t := fun t ht => hPmono t0 t le_rfl ht
  have hPpos : ∀ t, t0 ≤ t → 0 < P t := fun t ht => lt_of_lt_of_le hp0 (hPge t ht)
  obtain ⟨t1, ht1⟩ : ∃ t1, t1 = t0 + 1 := ⟨_, rfl⟩
  have ht01 : t0 ≤ t1 := by linarith
  have hc : 0 < r t1 := by
    have hs : StrictMonoOn r (Icc t0 t1) := by
      apply strictMonoOn_of_deriv_pos (convex_Icc _ _)
      · exact fun t _ => (hr t).continuousAt.continuousWithinAt
      · intro t ht
        rw [interior_Icc] at ht
        rw [(hr t).deriv]
        exact hRpos t (hYpos t ht.1.le)
    have := hs (left_mem_Icc.mpr ht01) (right_mem_Icc.mpr ht01) (by linarith : t0 < t1)
    linarith
  obtain ⟨c, hcdef⟩ : ∃ c, c = r t1 := ⟨_, rfl⟩
  rw [← hcdef] at hc
  have hrc : ∀ t, t1 ≤ t → c ≤ r t := by
    intro t ht
    rw [hcdef]
    exact hrmono t1 t ht01 ht
  -- Step B: the energy E = H² + k/a² + Y/2 has derivative a r / 2 and becomes nonnegative
  have hq : ∀ t, k / a t ^ 2 * a t ^ 4 = k * a t ^ 2 := by
    intro t
    have hane := (ha t).ne'
    field_simp
  obtain ⟨E, hEt⟩ : ∃ E : ℝ → ℝ, ∀ t, E t = H t ^ 2 + k / a t ^ 2 + Y t / 2 :=
    ⟨_, fun _ => rfl⟩
  have hE : ∀ t, HasDerivAt E (a t * r t / 2) t := by
    intro t
    have hane := (ha t).ne'
    have h1 : HasDerivAt (fun x => H x ^ 2 + k / a x ^ 2 + Y x / 2) _ t :=
      (((hdH t).pow 2).add ((hasDerivAt_const t k).div ((hda t).pow 2)
        (pow_ne_zero 2 hane))).add ((hdY t).div_const 2)
    have hfun : E = fun x => H x ^ 2 + k / a x ^ 2 + Y x / 2 := funext hEt
    rw [hfun, hrt]
    refine h1.congr_deriv ?_
    (try norm_num) <;> field_simp <;> ring
  have hEmono := mono_ge (t0 := t0) hE (fun t ht =>
    div_nonneg (mul_nonneg (ha t).le (hrnn t ht.le)) (by norm_num))
  have hB : ∃ T2, t1 ≤ T2 ∧ 0 ≤ E T2 := by
    by_contra hcon
    push Not at hcon
    have hkneg : k < 0 := by
      by_contra hk
      push Not at hk
      have h1 := hcon t1 le_rfl
      rw [hEt] at h1
      have h2 := hYpos t1 ht01
      have h3 : 0 ≤ k / a t1 ^ 2 := div_nonneg hk (pow_pos (ha t1) 2).le
      nlinarith [sq_nonneg (H t1)]
    obtain ⟨am, ham⟩ : ∃ am, am = min 1 (P t0 / (2 * (-k))) := ⟨_, rfl⟩
    have hampos : 0 < am := by
      rw [ham]
      exact lt_min one_pos (div_pos hp0 (by linarith))
    have hlow : ∀ t, t1 ≤ t → am ≤ a t := by
      intro t ht
      have h1 := hcon t ht
      rw [hEt] at h1
      have h3 := hPge t (ht01.trans ht)
      have hat := ha t
      have h6 : Y t / 2 < -(k / a t ^ 2) := by nlinarith [sq_nonneg (H t)]
      have h7 : Y t / 2 * a t ^ 4 < -(k / a t ^ 2) * a t ^ 4 :=
        mul_lt_mul_of_pos_right h6 (hapos4 t)
      have h8 : -(k / a t ^ 2) * a t ^ 4 = -(k * a t ^ 2) := by rw [neg_mul, hq t]
      have h5 : P t < 2 * (-k) * a t ^ 2 := by
        rw [hPt]
        linarith
      have h9 : P t0 / (2 * (-k)) < a t ^ 2 := by
        rw [div_lt_iff₀ (by linarith)]
        linarith
      rw [ham]
      rcases le_or_gt 1 (a t) with h10 | h10
      · exact le_trans (min_le_left _ _) h10
      · have h11 : a t ^ 2 < a t := by nlinarith
        exact le_trans (min_le_right _ _) (by linarith)
    obtain ⟨t', ht', hpos⟩ := exists_pos (T := t1) (d := am * c / 2)
      (by positivity) hE (fun t ht => by
        have h1 := hlow t ht.le
        have h2 := hrc t ht.le
        have h3 : am * c ≤ a t * r t := mul_le_mul h1 h2 hc.le (ha t).le
        linarith)
    linarith [hcon t' ht']
  obtain ⟨T2, hT2, hET2⟩ := hB
  have ht02 : t0 ≤ T2 := ht01.trans hT2
  have hEnn : ∀ t, T2 ≤ t → 0 ≤ E t := fun t ht => hET2.trans (hEmono T2 t ht02 ht)
  -- Step C: w = ȧ = H a is nondecreasing and becomes positive
  obtain ⟨w, hwt⟩ : ∃ w : ℝ → ℝ, ∀ t, w t = H t * a t := ⟨_, fun _ => rfl⟩
  obtain ⟨D, hDt⟩ : ∃ D : ℝ → ℝ, ∀ t, D t = a t * (E t + Y t / 2) := ⟨_, fun _ => rfl⟩
  have hda' : ∀ t, HasDerivAt a (w t) t := fun t => by rw [hwt]; exact hda t
  have hw : ∀ t, HasDerivAt w (D t) t := by
    intro t
    have h1 : HasDerivAt (fun x => H x * a x)
        ((Y t + k / a t ^ 2) * a t + H t * (H t * a t)) t := (hdH t).mul (hda t)
    have hfun : w = fun x => H x * a x := funext hwt
    rw [hfun, hDt, hEt]
    exact h1.congr_deriv (by ring)
  have hDnn : ∀ t, T2 ≤ t → 0 ≤ D t := by
    intro t ht
    rw [hDt]
    have := hEnn t ht
    have := hYpos t (ht02.trans ht)
    exact mul_nonneg (ha t).le (by linarith)
  have hDlow : ∀ t, T2 ≤ t → P t / 2 ≤ D t * a t ^ 3 := by
    intro t ht
    have e : D t * a t ^ 3 = a t ^ 4 * E t + a t ^ 4 * Y t / 2 := by rw [hDt]; ring
    have h1 := mul_nonneg (hapos4 t).le (hEnn t ht)
    rw [e, hPt]
    linarith
  have hwmono := mono_ge (t0 := T2) hw (fun t ht => hDnn t ht.le)
  have hC : ∃ T3, T2 ≤ T3 ∧ 0 < w T3 := by
    by_contra hcon
    push Not at hcon
    have hnad : ∀ t, HasDerivAt (fun x => -a x) (-w t) t := fun t => (hda' t).neg
    have ham := mono_ge (t0 := T2) hnad (fun t ht => by
      have h1 := hcon t ht.le
      linarith)
    obtain ⟨y0, hy0⟩ : ∃ y0, y0 = P t0 / (2 * a T2 ^ 3) := ⟨_, rfl⟩
    have hy0pos : 0 < y0 := by
      rw [hy0]
      exact div_pos hp0 (mul_pos two_pos (pow_pos (ha T2) 3))
    obtain ⟨t', ht', hpos⟩ := exists_pos (T := T2) (d := y0) hy0pos hw (fun t ht => by
      have h0 : -a T2 ≤ -a t := ham T2 t le_rfl ht.le
      have h1 : a t ≤ a T2 := by linarith
      have h2 : a t ^ 3 ≤ a T2 ^ 3 := pow_le_pow_left₀ (ha t).le h1 3
      have h3 := hPge t (ht02.trans ht.le)
      have h4 := hDlow t ht.le
      have h5 : D t * a t ^ 3 ≤ D t * a T2 ^ 3 :=
        mul_le_mul_of_nonneg_left h2 (hDnn t ht.le)
      rw [hy0, div_le_iff₀ (mul_pos two_pos (pow_pos (ha T2) 3))]
      linarith)
    linarith [hcon t' ht']
  obtain ⟨T3, hT23, hw3⟩ := hC
  have ht03 : t0 ≤ T3 := ht02.trans hT23
  have ht13 : t1 ≤ T3 := hT2.trans hT23
  have hwpos : ∀ t, T3 ≤ t → 0 < w t := fun t ht => lt_of_lt_of_le hw3 (hwmono T3 t hT23 ht)
  -- Step D: P w ≥ c₂ a⁶
  obtain ⟨c2, hc2⟩ : ∃ c2, c2 = min (c / 6) (P T3 * w T3 / a T3 ^ 6) := ⟨_, rfl⟩
  have hc2pos : 0 < c2 := by
    rw [hc2]
    exact lt_min (by linarith) (div_pos (mul_pos (hPpos T3 ht03) hw3) (pow_pos (ha T3) 6))
  have hc2a : c2 ≤ c / 6 := by rw [hc2]; exact min_le_left _ _
  have hc2b : c2 * a T3 ^ 6 ≤ P T3 * w T3 := by
    have h1 : c2 ≤ P T3 * w T3 / a T3 ^ 6 := by rw [hc2]; exact min_le_right _ _
    rwa [le_div_iff₀ (pow_pos (ha T3) 6)] at h1
  have hGd : ∀ t, HasDerivAt (fun x => P x * w x - c2 * a x ^ 6)
      (a t ^ 5 * r t * w t + P t * D t - c2 * (6 * a t ^ 5 * w t)) t := by
    intro t
    have h1 : HasDerivAt (fun x => P x * w x - c2 * a x ^ 6) _ t :=
      ((hP t).mul (hw t)).sub (((hda' t).pow 6).const_mul c2)
    refine h1.congr_deriv ?_
    (try norm_num) <;> ring
  have hG := mono_ge (t0 := T3) hGd (fun t ht => by
    have h1 := hrc t (ht13.trans ht.le)
    have h2 := hwpos t ht.le
    have h3 := hPpos t (ht03.trans ht.le)
    have h4 := hDnn t (hT23.trans ht.le)
    have h6 : 0 ≤ a t ^ 5 * w t * (r t - 6 * c2) :=
      mul_nonneg (mul_nonneg (pow_pos (ha t) 5).le h2.le) (by linarith)
    have h7 : 0 ≤ P t * D t := mul_nonneg h3.le h4
    linarith)
  have hPw : ∀ t, T3 ≤ t → c2 * a t ^ 6 ≤ P t * w t := by
    intro t ht
    have h : P T3 * w T3 - c2 * a T3 ^ 6 ≤ P t * w t - c2 * a t ^ 6 := hG T3 t le_rfl ht
    linarith
  -- Step E: w³ ≥ c₃ a⁴
  obtain ⟨c3, hc3⟩ : ∃ c3, c3 = min (3 * c2 / 8) (w T3 ^ 3 / a T3 ^ 4) := ⟨_, rfl⟩
  have hc3pos : 0 < c3 := by
    rw [hc3]
    exact lt_min (by linarith) (div_pos (pow_pos hw3 3) (hapos4 T3))
  have hc3a : c3 ≤ 3 * c2 / 8 := by rw [hc3]; exact min_le_left _ _
  have hc3b : c3 * a T3 ^ 4 ≤ w T3 ^ 3 := by
    have h1 : c3 ≤ w T3 ^ 3 / a T3 ^ 4 := by rw [hc3]; exact min_le_right _ _
    rwa [le_div_iff₀ (hapos4 T3)] at h1
  have hMd : ∀ t, HasDerivAt (fun x => w x ^ 3 - c3 * a x ^ 4)
      (3 * w t ^ 2 * D t - c3 * (4 * a t ^ 3 * w t)) t := by
    intro t
    have h1 : HasDerivAt (fun x => w x ^ 3 - c3 * a x ^ 4) _ t :=
      ((hw t).pow 3).sub (((hda' t).pow 4).const_mul c3)
    refine h1.congr_deriv ?_
    (try norm_num) <;> ring
  have hM := mono_ge (t0 := T3) hMd (fun t ht => by
    have hwp := hwpos t ht.le
    have ha3 := pow_pos (ha t) 3
    have h1 := hDlow t (hT23.trans ht.le)
    have h2 := hPw t ht.le
    have h3 : w t * (P t / 2) ≤ w t * (D t * a t ^ 3) := mul_le_mul_of_nonneg_left h1 hwp.le
    have h4 : c2 * a t ^ 3 * a t ^ 3 ≤ 2 * w t * D t * a t ^ 3 := by
      have e : c2 * a t ^ 3 * a t ^ 3 = c2 * a t ^ 6 := by ring
      rw [e]
      linarith
    have h5 : c2 * a t ^ 3 ≤ 2 * w t * D t := le_of_mul_le_mul_right h4 ha3
    have h6 : 4 * c3 * a t ^ 3 ≤ 3 / 2 * c2 * a t ^ 3 := by nlinarith
    have h7 : 0 ≤ w t * (3 * w t * D t - 4 * c3 * a t ^ 3) :=
      mul_nonneg hwp.le (by linarith)
    linarith)
  have hH3 : ∀ t, T3 ≤ t → c3 * a t ≤ H t ^ 3 := by
    intro t ht
    have h : w T3 ^ 3 - c3 * a T3 ^ 4 ≤ w t ^ 3 - c3 * a t ^ 4 := hM T3 t le_rfl ht
    have ha3 := pow_pos (ha t) 3
    have h1 : c3 * a t * a t ^ 3 ≤ H t ^ 3 * a t ^ 3 := by
      have e1 : c3 * a t * a t ^ 3 = c3 * a t ^ 4 := by ring
      have e2 : H t ^ 3 * a t ^ 3 = w t ^ 3 := by rw [hwt]; ring
      rw [e1, e2]
      linarith
    exact le_of_mul_le_mul_right h1 ha3
  have hHpos : ∀ t, T3 ≤ t → 0 < H t := by
    intro t ht
    have h1 := hwpos t ht
    rw [hwt] at h1
    by_contra hcon
    push Not at hcon
    have := mul_nonpos_of_nonpos_of_nonneg hcon (ha t).le
    linarith
  -- Step F: blow-up of a through ψ = a^(-1/3)
  obtain ⟨κ, hκ⟩ : ∃ κ, κ = min 1 c3 := ⟨_, rfl⟩
  have hκpos : 0 < κ := by rw [hκ]; exact lt_min one_pos hc3pos
  have hκ1 : κ ≤ 1 := by rw [hκ]; exact min_le_left _ _
  have hκm : κ ≤ c3 := by rw [hκ]; exact min_le_right _ _
  have hκ3 : κ ^ 3 ≤ κ := pow_le_of_le_one hκpos.le hκ1 (by norm_num)
  have hψpos : ∀ t, 0 < a t ^ (-(1 / 3) : ℝ) := fun t => Real.rpow_pos_of_pos (ha t) _
  have hψ3 : ∀ t, (a t ^ (-(1 / 3) : ℝ)) ^ 3 = (a t)⁻¹ := by
    intro t
    rw [← Real.rpow_natCast, ← Real.rpow_mul (ha t).le]
    norm_num [Real.rpow_neg_one]
  have hHψ : ∀ t, T3 ≤ t → κ ≤ H t * a t ^ (-(1 / 3) : ℝ) := by
    intro t ht
    have h1 := hH3 t ht
    have h2 := hHpos t ht
    have h3 : (H t * a t ^ (-(1 / 3) : ℝ)) ^ 3 = H t ^ 3 * (a t)⁻¹ := by
      rw [mul_pow, hψ3]
    have h4 : c3 ≤ H t ^ 3 * (a t)⁻¹ := by
      rw [← div_eq_mul_inv, le_div_iff₀ (ha t)]
      exact h1
    by_contra hcon
    push Not at hcon
    have h5 : (H t * a t ^ (-(1 / 3) : ℝ)) ^ 3 < κ ^ 3 :=
      pow_lt_pow_left₀ hcon (mul_nonneg h2.le (hψpos t).le) (by norm_num)
    linarith
  have hφd : ∀ t, HasDerivAt (fun x => -(a x ^ (-(1 / 3) : ℝ)))
      (-(H t * a t * (-(1 / 3)) * a t ^ (-(1 / 3) - 1 : ℝ))) t :=
    fun t => ((hda t).rpow_const (Or.inl (ha t).ne')).neg
  obtain ⟨t', ht', hpos⟩ := exists_pos (T := T3) (d := κ / 3) (by positivity) hφd
    (fun t ht => by
      have h1 := hHψ t ht.le
      have hane := (ha t).ne'
      rw [Real.rpow_sub_one hane]
      have h2 : H t * a t * (-(1 / 3)) * (a t ^ (-(1 / 3) : ℝ) / a t)
          = -(1 / 3) * (H t * a t ^ (-(1 / 3) : ℝ)) := by
        field_simp
      rw [h2]
      linarith)
  have h11 := hψpos t'
  linarith

/-- **Kernel.** Scale factor `a > 0` on all of `ℝ`, `H = ȧ/a`, `Y = Ḣ - k/a²` (so
`R_kk = -2Y/a²` on null geodesics of FRW_k), any real `k`, `α > 0`, any `β`. If the effective
coupling `F = 1 - 2β(H² + k/a²) - 2α(Y + 2(H² + k/a²))` is positive and
`N = -2YF + 2α(Ÿ + 3HẎ + 4Y(Ḣ - H²)) ≥ 0` (NEC of the classical part) at every time with
`Y > 0`, then `Y ≤ 0` at all times. -/
theorem alpha_pos_kernel_aux (α β k : ℝ) (hα : 0 < α) (a H Y Y1 Y2 : ℝ → ℝ)
    (ha : ∀ t, 0 < a t)
    (hda : ∀ t, HasDerivAt a (H t * a t) t)
    (hdH : ∀ t, HasDerivAt H (Y t + k / a t ^ 2) t)
    (hdY : ∀ t, HasDerivAt Y (Y1 t) t)
    (hdY1 : ∀ t, HasDerivAt Y1 (Y2 t) t)
    (hF : ∀ t, 0 < Y t → 0 < 1 - 2 * β * (H t ^ 2 + k / a t ^ 2)
      - 2 * α * (Y t + 2 * (H t ^ 2 + k / a t ^ 2)))
    (hN : ∀ t, 0 < Y t → 0 ≤ -2 * Y t * (1 - 2 * β * (H t ^ 2 + k / a t ^ 2)
        - 2 * α * (Y t + 2 * (H t ^ 2 + k / a t ^ 2)))
      + 2 * α * (Y2 t + 3 * H t * Y1 t + 4 * Y t * (Y t + k / a t ^ 2 - H t ^ 2))) :
    ∀ t, Y t ≤ 0 := by
  intro t0
  by_contra h
  push Not at h
  rcases le_or_gt 0 (Y1 t0 + 4 * H t0 * Y t0) with h1 | h1
  · exact forward α β k hα a H Y Y1 Y2 ha hda hdH hdY hdY1 hF hN t0 h h1
  · have hda' : ∀ t, HasDerivAt (fun x => a (-x)) (-H (-t) * a (-t)) t :=
      fun t => (rev (hda (-t))).congr_deriv (by ring)
    have hdH' : ∀ t, HasDerivAt (fun x => -H (-x)) (Y (-t) + k / a (-t) ^ 2) t :=
      fun t => ((rev (hdH (-t))).neg).congr_deriv (by ring)
    have hdY' : ∀ t, HasDerivAt (fun x => Y (-x)) (-Y1 (-t)) t := fun t => rev (hdY (-t))
    have hdY1' : ∀ t, HasDerivAt (fun x => -Y1 (-x)) (Y2 (-t)) t :=
      fun t => ((rev (hdY1 (-t))).neg).congr_deriv (by ring)
    have hF' : ∀ t, 0 < Y (-t) → 0 < 1 - 2 * β * ((-H (-t)) ^ 2 + k / a (-t) ^ 2)
        - 2 * α * (Y (-t) + 2 * ((-H (-t)) ^ 2 + k / a (-t) ^ 2)) := by
      intro t hY
      have h2 := hF (-t) hY
      have e : (-H (-t)) ^ 2 = H (-t) ^ 2 := by ring
      rw [e]
      exact h2
    have hN' : ∀ t, 0 < Y (-t) → 0 ≤ -2 * Y (-t) * (1 - 2 * β * ((-H (-t)) ^ 2 + k / a (-t) ^ 2)
          - 2 * α * (Y (-t) + 2 * ((-H (-t)) ^ 2 + k / a (-t) ^ 2)))
        + 2 * α * (Y2 (-t) + 3 * (-H (-t)) * (-Y1 (-t))
          + 4 * Y (-t) * (Y (-t) + k / a (-t) ^ 2 - (-H (-t)) ^ 2)) := by
      intro t hY
      have h2 := hN (-t) hY
      have e : (-H (-t)) ^ 2 = H (-t) ^ 2 := by ring
      have e2 : 3 * (-H (-t)) * (-Y1 (-t)) = 3 * H (-t) * Y1 (-t) := by ring
      rw [e, e2]
      exact h2
    have hY0' : 0 < Y (- -t0) := by rw [neg_neg]; exact h
    have hr0' : 0 ≤ -Y1 (- -t0) + 4 * (-H (- -t0)) * Y (- -t0) := by
      rw [neg_neg]
      linarith
    exact forward α β k hα (fun x => a (-x)) (fun x => -H (-x)) (fun x => Y (-x))
      (fun x => -Y1 (-x)) (fun x => Y2 (-x)) (fun t => ha (-t)) hda' hdH' hdY' hdY1' hF' hN'
      (-t0) hY0' hr0'


theorem flat_kernel (α β : ℝ) (x H H1 H2 H3 : ℝ → ℝ)
    (hx : ∀ t, 0 < x t)
    (hdx : ∀ t, HasDerivAt x (-(H t * x t)) t)
    (hdH : ∀ t, HasDerivAt H (H1 t) t)
    (hdH1 : ∀ t, HasDerivAt H1 (H2 t) t)
    (hdH2 : ∀ t, HasDerivAt H2 (H3 t) t) :
    (∀ t, HasDerivAt (Om α β x H H1 H2)
        (-(Nflat α β H H1 H2 H3 t) * x t ^ 3 - 6 * H t ^ 2 * x t ^ 3
          + 4 * (β + 9 * α) * H t ^ 4 * x t ^ 3) t) ∧
      (∀ t, HasDerivAt (Qf α x H H1)
        (-(3 / 2) * Om α β x H H1 H2 t + (117 * α / 2 + 2 * β) * (-(H t * x t)) ^ 3) t) ∧
      (β + 9 * α ≤ 0 → (∀ t, 0 ≤ Nflat α β H H1 H2 H3 t) →
        Antitone (Om α β x H H1 H2) ∧
        ((∀ t, Om α β x H H1 H2 t = Om α β x H H1 H2 0) → ∀ t, H t = 0)) := by
  have hOm : ∀ t, HasDerivAt (Om α β x H H1 H2)
        (-(Nflat α β H H1 H2 H3 t) * x t ^ 3 - 6 * H t ^ 2 * x t ^ 3
          + 4 * (β + 9 * α) * H t ^ 4 * x t ^ 3) t := by
    intro t
    have h1 : HasDerivAt (fun s => (-2 * α * H2 s - 12 * α * H s * H1 s + 2 * H s
        - (4 * β / 3 + 12 * α) * H s ^ 3) * x s ^ 3)
        ((-2 * α * H3 t - (12 * α * H1 t * H1 t + 12 * α * H t * H2 t) + 2 * H1 t
          - (4 * β / 3 + 12 * α) * (3 * H t ^ 2 * H1 t)) * x t ^ 3
          + (-2 * α * H2 t - 12 * α * H t * H1 t + 2 * H t
            - (4 * β / 3 + 12 * α) * H t ^ 3) * (3 * x t ^ 2 * (-(H t * x t)))) t := by
      have e1 := (hdH2 t).const_mul (-2 * α)
      have e2 := ((hdH t).const_mul (12 * α)).mul (hdH1 t)
      have e3 := (hdH t).const_mul 2
      have e4 := ((hdH t).pow 3).const_mul (4 * β / 3 + 12 * α)
      have e5 := (hdx t).pow 3
      have e6 := (((e1.sub e2).add e3).sub e4).mul e5
      refine e6.congr_deriv ?_
      simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.pow_apply]
      push_cast
      ring
    have hfun : Om α β x H H1 H2 = fun s => (-2 * α * H2 s - 12 * α * H s * H1 s + 2 * H s
        - (4 * β / 3 + 12 * α) * H s ^ 3) * x s ^ 3 := rfl
    rw [hfun]
    refine h1.congr_deriv ?_
    simp only [Nflat]
    ring
  refine ⟨hOm, ?_, ?_⟩
  · intro t
    have h1 : HasDerivAt (fun s => x s ^ 3 * (1 + 3 * α * (H1 s + 9 / 2 * H s ^ 2)))
        (3 * x t ^ 2 * (-(H t * x t)) * (1 + 3 * α * (H1 t + 9 / 2 * H t ^ 2))
          + x t ^ 3 * (3 * α * (H2 t + 9 / 2 * (2 * H t * H1 t)))) t := by
      have e1 := (hdx t).pow 3
      have e2 := (((hdH1 t).add (((hdH t).pow 2).const_mul (9 / 2))).const_mul (3 * α)).const_add 1
      have e3 := e1.mul e2
      refine e3.congr_deriv ?_
      simp only [Pi.add_apply, Pi.mul_apply, Pi.pow_apply]
      push_cast
      ring
    have hfun : Qf α x H H1 = fun s => x s ^ 3 * (1 + 3 * α * (H1 s + 9 / 2 * H s ^ 2)) := rfl
    rw [hfun]
    refine h1.congr_deriv ?_
    simp only [Om]
    ring
  · intro hβ hN
    have hneg : ∀ t, -(Nflat α β H H1 H2 H3 t) * x t ^ 3 - 6 * H t ^ 2 * x t ^ 3
          + 4 * (β + 9 * α) * H t ^ 4 * x t ^ 3 ≤ -(6 * H t ^ 2 * x t ^ 3) := by
      intro t
      have hx3 := pow_pos (hx t) 3
      have h1 : 0 ≤ Nflat α β H H1 H2 H3 t * x t ^ 3 := mul_nonneg (hN t) hx3.le
      have h2 : 0 ≤ H t ^ 4 * x t ^ 3 := mul_nonneg (by positivity) hx3.le
      have h3 : 4 * (β + 9 * α) * (H t ^ 4 * x t ^ 3) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (by linarith) h2
      nlinarith
    have hnonpos : ∀ t, -(Nflat α β H H1 H2 H3 t) * x t ^ 3 - 6 * H t ^ 2 * x t ^ 3
          + 4 * (β + 9 * α) * H t ^ 4 * x t ^ 3 ≤ 0 := by
      intro t
      have := hneg t
      have h2 : 0 ≤ 6 * H t ^ 2 * x t ^ 3 := by have := pow_pos (hx t) 3; positivity
      linarith
    constructor
    · apply antitone_of_deriv_nonpos
      · exact fun t => (hOm t).differentiableAt
      · intro t
        rw [(hOm t).deriv]
        exact hnonpos t
    · intro hconst t
      have hfun : Om α β x H H1 H2 = fun _ => Om α β x H H1 H2 0 := funext hconst
      have h0 : HasDerivAt (Om α β x H H1 H2) 0 t := by
        rw [hfun]
        exact hasDerivAt_const t _
      have he := (hOm t).unique h0
      have h1 := hneg t
      have hx3 := pow_pos (hx t) 3
      have h2 : 0 ≤ H t ^ 2 * x t ^ 3 := mul_nonneg (sq_nonneg _) hx3.le
      have h3 : H t ^ 2 * x t ^ 3 = 0 := by nlinarith
      rcases mul_eq_zero.mp h3 with h | h
      · exact pow_eq_zero_iff (by norm_num) |>.mp h
      · exact absurd h hx3.ne'

/-- **β-independent rigidity kernels for the trace-anomaly law on FRW.**
(1) FRW_k, any real `k`, `α > 0`, any `β`: scale factor `a > 0` on all of `ℝ`, `H = ȧ/a`,
`Y = Ḣ - k/a²` (on a null vector `R_kk = -2 Y (k^t)²`). If at every time with `Y > 0` the
effective coupling `F` is positive and `N = (ρ + p)_cl ≥ 0`, then `Y ≤ 0` at all times.
(2) Flat FRW, `x = 1/a`: `Ω' = -N x³ - 6 H² x³ + 4(β + 9α) H⁴ x³`,
`Q' = -(3/2) Ω + (117α/2 + 2β) ẋ³`; if `β + 9α ≤ 0` and `N ≥ 0` then `Ω` is nonincreasing, and
`Ω` constant forces `H ≡ 0`. -/
theorem frw_rigidity_kernels :
    (∀ (α β k : ℝ), 0 < α → ∀ (a H Y Y1 Y2 : ℝ → ℝ),
      (∀ t, 0 < a t) →
      (∀ t, HasDerivAt a (H t * a t) t) →
      (∀ t, HasDerivAt H (Y t + k / a t ^ 2) t) →
      (∀ t, HasDerivAt Y (Y1 t) t) →
      (∀ t, HasDerivAt Y1 (Y2 t) t) →
      (∀ t, 0 < Y t → 0 < Feff α β k a H Y t) →
      (∀ t, 0 < Y t → 0 ≤ Ncl α β k a H Y Y1 Y2 t) →
      ∀ t, Y t ≤ 0) ∧
    (∀ (α β : ℝ) (x H H1 H2 H3 : ℝ → ℝ),
      (∀ t, 0 < x t) →
      (∀ t, HasDerivAt x (-(H t * x t)) t) →
      (∀ t, HasDerivAt H (H1 t) t) →
      (∀ t, HasDerivAt H1 (H2 t) t) →
      (∀ t, HasDerivAt H2 (H3 t) t) →
      (∀ t, HasDerivAt (Om α β x H H1 H2)
        (-(Nflat α β H H1 H2 H3 t) * x t ^ 3 - 6 * H t ^ 2 * x t ^ 3
          + 4 * (β + 9 * α) * H t ^ 4 * x t ^ 3) t) ∧
      (∀ t, HasDerivAt (Qf α x H H1)
        (-(3 / 2) * Om α β x H H1 H2 t + (117 * α / 2 + 2 * β) * (-(H t * x t)) ^ 3) t) ∧
      (β + 9 * α ≤ 0 → (∀ t, 0 ≤ Nflat α β H H1 H2 H3 t) →
        Antitone (Om α β x H H1 H2) ∧
        ((∀ t, Om α β x H H1 H2 t = Om α β x H H1 H2 0) → ∀ t, H t = 0))) := by
  refine ⟨?_, flat_kernel⟩
  intro α β k hα a H Y Y1 Y2 ha hda hdH hdY hdY1 hF hN
  exact alpha_pos_kernel_aux α β k hα a H Y Y1 Y2 ha hda hdH hdY hdY1
    (fun t ht => by have := hF t ht; simpa only [Feff] using this)
    (fun t ht => by have := hN t ht; simpa only [Ncl, Feff] using this)

end FRWRigid
