import Mathlib

open Real MeasureTheory Filter Topology Set

noncomputable section
namespace BentEndComplete

/-- If `f x = 0`, `f > 0` on `(x, m]` and `f` has derivative `f'` at `x`, then `0 ≤ f'`. -/
lemma deriv_nonneg_of_zero_pos_right {f : ℝ → ℝ} {f' x m : ℝ} (hf : HasDerivAt f f' x)
    (hx : f x = 0) (hm : x < m) (hpos : ∀ y ∈ Ioc x m, 0 < f y) : 0 ≤ f' := by
  refine ge_of_tendsto hf.tendsto_slope_zero_right ?_
  filter_upwards [Ioo_mem_nhdsGT (sub_pos.2 hm)] with t ht
  have h1 : 0 < f (x + t) := hpos _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
  rw [hx, sub_zero, smul_eq_mul]
  exact mul_nonneg (inv_nonneg.2 ht.1.le) h1.le

/-- If `f x = 0`, `f > 0` on `[m, x)` and `f` has derivative `f'` at `x`, then `f' ≤ 0`. -/
lemma deriv_nonpos_of_zero_pos_left {f : ℝ → ℝ} {f' x m : ℝ} (hf : HasDerivAt f f' x)
    (hx : f x = 0) (hm : m < x) (hpos : ∀ y ∈ Ico m x, 0 < f y) : f' ≤ 0 := by
  refine le_of_tendsto hf.tendsto_slope_zero_left ?_
  filter_upwards [Ioo_mem_nhdsLT (by linarith : m - x < 0)] with t ht
  have h1 : 0 < f (x + t) := hpos _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
  rw [hx, sub_zero, smul_eq_mul]
  exact mul_nonpos_of_nonpos_of_nonneg (inv_nonpos.2 ht.2.le) h1.le

/-- (K1) No stretch from a zero of `ψ'` through a positive value of `ψ'` back to a zero. -/
lemma no_bump (A : ℝ) (ψ ψ1 ψ2 ψ3 : ℝ → ℝ) (hA : 0 < A)
    (h0 : ∀ y, HasDerivAt ψ (ψ1 y) y) (h1 : ∀ y, HasDerivAt ψ1 (ψ2 y) y)
    (h2 : ∀ y, HasDerivAt ψ2 (ψ3 y) y) (hpos : ∀ y, 0 < ψ y)
    (hQ : ∀ y, 0 ≤ ψ1 y → ψ1 y ≤ 2 * A * ψ y ^ 2 * ψ3 y)
    {a m b : ℝ} (ham : a ≤ m) (hmb : m ≤ b) (ha : ψ1 a ≤ 0) (hm : 0 < ψ1 m)
    (hb : ψ1 b ≤ 0) : False := by
  have hp2 : ∀ y, 0 < 2 * A * ψ y := fun y => mul_pos (by linarith) (hpos y)
  have hc0 : Continuous ψ := continuous_iff_continuousAt.2 fun y => (h0 y).continuousAt
  have hc1 : Continuous ψ1 := continuous_iff_continuousAt.2 fun y => (h1 y).continuousAt
  have hc2 : Continuous ψ2 := continuous_iff_continuousAt.2 fun y => (h2 y).continuousAt
  -- left end `a'`
  set S := Icc a m ∩ ψ1 ⁻¹' Iic 0 with hS
  have hSc : IsCompact S := isCompact_Icc.inter_right (isClosed_Iic.preimage hc1)
  have hSne : S.Nonempty := ⟨a, ⟨le_refl a, ham⟩, ha⟩
  set a' := sSup S with ha'
  have ha'S : a' ∈ S := hSc.sSup_mem hSne
  have hright : ∀ y ∈ Ioc a' m, 0 < ψ1 y := by
    intro y hy
    by_contra hneg
    push_neg at hneg
    have hyS : y ∈ S := ⟨⟨le_trans ha'S.1.1 hy.1.le, hy.2⟩, hneg⟩
    have := le_csSup hSc.bddAbove hyS
    linarith [hy.1]
  have ha'm : a' < m := by
    rcases lt_or_eq_of_le ha'S.1.2 with h | h
    · exact h
    · exfalso
      have := ha'S.2
      simp only [mem_preimage, mem_Iic] at this
      rw [h] at this
      linarith
  have hψ1a' : ψ1 a' = 0 := by
    apply le_antisymm ha'S.2
    have ht : Tendsto ψ1 (𝓝[>] a') (𝓝 (ψ1 a')) :=
      hc1.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    apply ge_of_tendsto ht
    filter_upwards [Ioo_mem_nhdsGT ha'm] with y hy
    exact (hright y ⟨hy.1, hy.2.le⟩).le
  -- right end `b'`
  set T := Icc m b ∩ ψ1 ⁻¹' Iic 0 with hT
  have hTc : IsCompact T := isCompact_Icc.inter_right (isClosed_Iic.preimage hc1)
  have hTne : T.Nonempty := ⟨b, ⟨hmb, le_refl b⟩, hb⟩
  set b' := sInf T with hb'
  have hb'T : b' ∈ T := hTc.sInf_mem hTne
  have hleft : ∀ y ∈ Ico m b', 0 < ψ1 y := by
    intro y hy
    by_contra hneg
    push_neg at hneg
    have hyT : y ∈ T := ⟨⟨hy.1, le_trans hy.2.le hb'T.1.2⟩, hneg⟩
    have := csInf_le hTc.bddBelow hyT
    linarith [hy.2]
  have hmb' : m < b' := by
    rcases lt_or_eq_of_le hb'T.1.1 with h | h
    · exact h
    · exfalso
      have := hb'T.2
      simp only [mem_preimage, mem_Iic] at this
      rw [← h] at this
      linarith
  have hψ1b' : ψ1 b' = 0 := by
    apply le_antisymm hb'T.2
    have ht : Tendsto ψ1 (𝓝[<] b') (𝓝 (ψ1 b')) :=
      hc1.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    apply ge_of_tendsto ht
    filter_upwards [Ioo_mem_nhdsLT hmb'] with y hy
    exact (hleft y ⟨hy.1.le, hy.2⟩).le
  -- signs of `ψ''` at the ends
  have hψ2a' : 0 ≤ ψ2 a' := deriv_nonneg_of_zero_pos_right (h1 a') hψ1a' ha'm hright
  have hψ2b' : ψ2 b' ≤ 0 := deriv_nonpos_of_zero_pos_left (h1 b') hψ1b' hmb' hleft
  have hab : a' < b' := ha'm.trans hmb'
  have hint : ∀ y ∈ Ioo a' b', 0 < ψ1 y := by
    intro y hy
    rcases le_or_gt y m with h | h
    · exact hright y ⟨hy.1, h⟩
    · exact hleft y ⟨h.le, hy.2⟩
  -- `ψ` strictly increasing on `[a', b']`
  have hmono : StrictMonoOn ψ (Icc a' b') := by
    apply strictMonoOn_of_hasDerivWithinAt_pos (convex_Icc a' b') hc0.continuousOn (f' := ψ1)
    · intro y _
      exact (h0 y).hasDerivWithinAt
    · intro y hy
      rw [interior_Icc] at hy
      exact hint y hy
  have hψab : ψ a' < ψ b' := hmono ⟨le_refl _, hab.le⟩ ⟨hab.le, le_refl _⟩ hab
  -- `H = ψ'' + 1/(2Aψ)` is monotone on `[a', b']`
  have hHd : ∀ y, HasDerivAt (fun y => ψ2 y + (2 * A * ψ y)⁻¹)
      (ψ3 y + -(2 * A * ψ1 y) / (2 * A * ψ y) ^ 2) y := by
    intro y
    have hd : HasDerivAt (fun y => 2 * A * ψ y) (2 * A * ψ1 y) y := (h0 y).const_mul (2 * A)
    exact (h2 y).add (hd.inv (hp2 y).ne')
  have hHmono : MonotoneOn (fun y => ψ2 y + (2 * A * ψ y)⁻¹) (Icc a' b') := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc a' b')
      ((hc2.add ((continuous_const.mul hc0).inv₀ fun y => (hp2 y).ne'))).continuousOn
      (fun y _ => (hHd y).hasDerivWithinAt)
    intro y hy
    rw [interior_Icc] at hy
    have hy1 := hint y hy
    have hq := hQ y hy1.le
    have hp := hpos y
    have key : 2 * A * ψ1 y / (2 * A * ψ y) ^ 2 ≤ ψ3 y := by
      rw [div_le_iff₀ (pow_pos (hp2 y) 2)]
      nlinarith [mul_le_mul_of_nonneg_left hq (by linarith : (0:ℝ) ≤ 2 * A)]
    rw [neg_div]
    linarith
  have hH := hHmono ⟨le_refl _, hab.le⟩ ⟨hab.le, le_refl _⟩ hab.le
  simp only at hH
  have hinv : (2 * A * ψ b')⁻¹ < (2 * A * ψ a')⁻¹ := by
    have := hpos a'
    exact inv_strictAnti₀ (hp2 a') (mul_lt_mul_of_pos_left hψab (by linarith))
  linarith

/-- (K3) A positive continuous function bounded above on `[y0, ∞)` has `∫₀^∞ ψ⁻² = ∞`. -/
lemma int_diverges (ψ : ℝ → ℝ) (hc : Continuous ψ) (hpos : ∀ y, 0 < ψ y) (y0 M : ℝ)
    (hM : 0 < M) (hb : ∀ y, y0 ≤ y → ψ y ≤ M) :
    Tendsto (fun t => ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2) atTop atTop := by
  have hint : ∀ a b : ℝ, IntervalIntegrable (fun y => 1 / ψ y ^ 2) volume a b := fun a b =>
    (continuous_const.div (hc.pow 2) (fun y => (pow_pos (hpos y) 2).ne')).intervalIntegrable a b
  set C := ∫ y in (0:ℝ)..y0, 1 / ψ y ^ 2
  have key : ∀ t, y0 ≤ t → C + (t - y0) * (1 / M ^ 2) ≤ ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2 := by
    intro t ht
    rw [← intervalIntegral.integral_add_adjacent_intervals (hint 0 y0) (hint y0 t)]
    have h2 : ∫ _ in y0..t, (1 / M ^ 2) ≤ ∫ y in y0..t, 1 / ψ y ^ 2 := by
      apply intervalIntegral.integral_mono_on ht intervalIntegrable_const (hint y0 t)
      intro y hy
      have h1 := hb y hy.1
      have h2 := hpos y
      gcongr
    rw [intervalIntegral.integral_const, smul_eq_mul] at h2
    linarith
  rw [tendsto_atTop_atTop]
  intro b
  refine ⟨max y0 (y0 + (b - C) * M ^ 2), fun t ht => ?_⟩
  have ht1 : y0 ≤ t := le_trans (le_max_left _ _) ht
  have ht2 : y0 + (b - C) * M ^ 2 ≤ t := le_trans (le_max_right _ _) ht
  have h3 : b - C ≤ (t - y0) * (1 / M ^ 2) := by
    rw [mul_one_div, le_div_iff₀ (pow_pos hM 2)]
    linarith
  linarith [key t ht1]

/-- (K1)+(K2)+(K3): the unseen end `y → +∞` of a bent profile is complete. -/
lemma core (A D : ℝ) (ψ ψ1 ψ2 ψ3 : ℝ → ℝ) (hA : 0 < A)
    (h0 : ∀ y, HasDerivAt ψ (ψ1 y) y) (h1 : ∀ y, HasDerivAt ψ1 (ψ2 y) y)
    (h2 : ∀ y, HasDerivAt ψ2 (ψ3 y) y) (hpos : ∀ y, 0 < ψ y)
    (hlow : ∀ y, -1 < 2 * A * (ψ y * ψ2 y)) (hup : ∀ y, ψ1 y ≤ D)
    (hQ : ∀ y, 0 ≤ ψ1 y → ψ1 y ≤ 2 * A * ψ y ^ 2 * ψ3 y) :
    Tendsto (fun t => ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2) atTop atTop := by
  have hp2 : ∀ y, 0 < 2 * A * ψ y := fun y => mul_pos (by linarith) (hpos y)
  have hc0 : Continuous ψ := continuous_iff_continuousAt.2 fun y => (h0 y).continuousAt
  have hc1 : Continuous ψ1 := continuous_iff_continuousAt.2 fun y => (h1 y).continuousAt
  have hc2 : Continuous ψ2 := continuous_iff_continuousAt.2 fun y => (h2 y).continuousAt
  suffices hbd : ∃ y0 M, 0 < M ∧ ∀ y, y0 ≤ y → ψ y ≤ M by
    obtain ⟨y0, M, hM, hb⟩ := hbd
    exact int_diverges ψ hc0 hpos y0 M hM hb
  by_cases hneg : ∃ y0, ∀ y, y0 ≤ y → ψ1 y ≤ 0
  · obtain ⟨y0, hy0⟩ := hneg
    refine ⟨y0, ψ y0, hpos y0, fun y hy => ?_⟩
    have hanti : AntitoneOn ψ (Ici y0) := by
      apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici y0) hc0.continuousOn
        (fun y _ => (h0 y).hasDerivWithinAt)
      intro x hx
      rw [interior_Ici] at hx
      exact hy0 x (le_of_lt hx)
    exact hanti ((Set.mem_Ici.2 le_rfl)) hy hy
  · push_neg at hneg
    have hev : ∃ y0, ∀ y, y0 ≤ y → 0 ≤ ψ1 y := by
      by_contra hc
      push_neg at hc
      obtain ⟨a, -, ha⟩ := hc 0
      obtain ⟨m, hm1, hm⟩ := hneg a
      obtain ⟨b, hb1, hb⟩ := hc m
      exact no_bump A ψ ψ1 ψ2 ψ3 hA h0 h1 h2 hpos hQ hm1 hb1 ha.le hm hb.le
    obtain ⟨y0, hy0⟩ := hev
    have hmono : MonotoneOn ψ (Ici y0) := by
      apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici y0) hc0.continuousOn
        (fun y _ => (h0 y).hasDerivWithinAt)
      intro x hx
      rw [interior_Ici] at hx
      exact hy0 x (le_of_lt hx)
    have hHd : ∀ y, HasDerivAt (fun y => ψ2 y + (2 * A * ψ y)⁻¹)
        (ψ3 y + -(2 * A * ψ1 y) / (2 * A * ψ y) ^ 2) y := by
      intro y
      have hd : HasDerivAt (fun y => 2 * A * ψ y) (2 * A * ψ1 y) y := (h0 y).const_mul (2 * A)
      exact (h2 y).add (hd.inv (hp2 y).ne')
    have hHmono : MonotoneOn (fun y => ψ2 y + (2 * A * ψ y)⁻¹) (Ici y0) := by
      apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici y0)
        ((hc2.add ((continuous_const.mul hc0).inv₀ fun y => (hp2 y).ne'))).continuousOn
        (fun y _ => (hHd y).hasDerivWithinAt)
      intro y hy
      rw [interior_Ici] at hy
      have hq := hQ y (hy0 y (le_of_lt hy))
      have hp := hpos y
      have key : 2 * A * ψ1 y / (2 * A * ψ y) ^ 2 ≤ ψ3 y := by
        rw [div_le_iff₀ (pow_pos (hp2 y) 2)]
        nlinarith [mul_le_mul_of_nonneg_left hq (by linarith : (0:ℝ) ≤ 2 * A)]
      rw [neg_div]
      linarith
    set h0v := ψ2 y0 + (2 * A * ψ y0)⁻¹ with hh0v
    have hh0 : 0 < h0v := by
      have hp := hpos y0
      have hl := hlow y0
      have : h0v = (2 * A * (ψ y0 * ψ2 y0) + 1) / (2 * A * ψ y0) := by
        rw [hh0v]; field_simp
      rw [this]
      exact div_pos (by linarith) (hp2 y0)
    by_cases hbig : ∃ y1, y0 ≤ y1 ∧ (A * h0v)⁻¹ < ψ y1
    · exfalso
      obtain ⟨y1, hy01, hy1⟩ := hbig
      have hψ2big : ∀ y, y1 ≤ y → h0v / 2 ≤ ψ2 y := by
        intro y hy
        have hy0y : y0 ≤ y := hy01.trans hy
        have hψy : ψ y1 ≤ ψ y := hmono hy01 hy0y hy
        have hHy := hHmono (Set.mem_Ici.2 le_rfl) hy0y hy0y
        simp only at hHy
        have hp := hpos y
        have hlt : (A * h0v)⁻¹ < ψ y := hy1.trans_le hψy
        have hinv : (2 * A * ψ y)⁻¹ ≤ h0v / 2 := by
          rw [inv_le_comm₀ (hp2 y) (half_pos hh0)]
          rw [inv_lt_comm₀ (mul_pos hA hh0) hp] at hlt
          have : (h0v / 2)⁻¹ = 2 * (A * h0v)⁻¹ * A := by field_simp
          rw [this]
          have hA2 : 0 < 2 * A := by linarith
          nlinarith [mul_lt_mul_of_pos_left hlt hA2]
        linarith
      have hlin : MonotoneOn (fun y => ψ1 y - h0v / 2 * y) (Ici y1) := by
        apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici y1)
          (hc1.sub (continuous_const.mul continuous_id)).continuousOn
          (fun y _ => (((h1 y).sub ((hasDerivAt_id y).const_mul (h0v / 2)))).hasDerivWithinAt)
        intro y hy
        rw [interior_Ici] at hy
        have := hψ2big y (le_of_lt hy)
        simp only [mul_one]
        linarith
      set yb := y1 + 2 * (|D| + |ψ1 y1| + 1) / h0v
      have hyb : y1 ≤ yb := by
        have : 0 ≤ 2 * (|D| + |ψ1 y1| + 1) / h0v := div_nonneg (by positivity) hh0.le
        linarith
      have hl := hlin (Set.mem_Ici.2 le_rfl) hyb hyb
      simp only at hl
      have hD := hup yb
      have e : h0v / 2 * yb = h0v / 2 * y1 + (|D| + |ψ1 y1| + 1) := by
        simp only [yb]; field_simp
      have := le_abs_self D
      have := neg_abs_le (ψ1 y1)
      linarith
    · push_neg at hbig
      exact ⟨y0, (A * h0v)⁻¹, inv_pos.2 (mul_pos hA hh0), hbig⟩

lemma reflect {f f' : ℝ → ℝ} (hf : ∀ y, HasDerivAt f (f' y) y) (y : ℝ) :
    HasDerivAt (fun y => f (-y)) (-f' (-y)) y := by
  have := (hf (-y)).comp y (hasDerivAt_neg y)
  simpa [Function.comp_def] using this

/-- The physical form: hypotheses are the A_small bounds and `Q ≤ 0` (bent class, `α < 0`). -/
lemma phys (α β c : ℝ) (ψ ψ1 ψ2 ψ3 : ℝ → ℝ) (hα : α < 0) (hβ : β ≠ 0)
    (hc : c * (46 * |α| + 20 * |β|) ≤ 3 * |β|)
    (h0 : ∀ y, HasDerivAt ψ (ψ1 y) y) (h1 : ∀ y, HasDerivAt ψ1 (ψ2 y) y)
    (h2 : ∀ y, HasDerivAt ψ2 (ψ3 y) y) (hpos : ∀ y, 0 < ψ y)
    (hl1 : ∀ y, |β| * |3 * (ψ y * ψ2 y - ψ1 y ^ 2)| ≤ c)
    (hl3 : ∀ y, |β| * |ψ y * ψ2 y - 3 * ψ1 y ^ 2| ≤ c)
    (hR : ∀ y, |α| * |6 * ψ y * ψ2 y - 12 * ψ1 y ^ 2| ≤ c)
    (hQ : ∀ y, ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y + (4 * α + 2 * β) * ψ1 y ^ 2)
          + α * ψ y ^ 2 * ψ3 y ≤ 0) :
    Tendsto (fun t => ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2) atTop atTop := by
  have ha : 0 < |α| := abs_pos.2 hα.ne
  have hb : 0 < |β| := abs_pos.2 hβ
  have hαa : |α| = -α := abs_of_neg hα
  have hc0 : 0 ≤ c := le_trans (by positivity) (hl1 0)
  have hc20 : 20 * c ≤ 3 := by nlinarith [mul_nonneg hc0 ha.le]
  -- two-sided bounds
  have two : ∀ (k X : ℝ), 0 ≤ k → k * |X| ≤ c → -c ≤ k * X ∧ k * X ≤ c := by
    intro k X hk h
    have : |k * X| ≤ c := by rw [abs_mul, abs_of_nonneg hk]; exact h
    exact abs_le.1 this
  have hpq : ∀ y, |β| * ψ1 y ^ 2 ≤ 2 * c / 3 ∧ |β| * |ψ y * ψ2 y| ≤ c := by
    intro y
    obtain ⟨a1, a2⟩ := two _ _ hb.le (hl1 y)
    obtain ⟨b1, b2⟩ := two _ _ hb.le (hl3 y)
    have hq : |β| * ψ1 y ^ 2 ≤ 2 * c / 3 := by nlinarith
    refine ⟨hq, ?_⟩
    have hq0 : 0 ≤ |β| * ψ1 y ^ 2 := by positivity
    have habs : abs (|β| * (ψ y * ψ2 y)) ≤ c := by
      apply abs_le.2
      constructor <;> nlinarith
    rwa [abs_mul, abs_of_pos hb] at habs
  have hlow : ∀ y, -1 < 2 * |α| * (ψ y * ψ2 y) := by
    intro y
    obtain ⟨r1, -⟩ := two _ _ ha.le (hR y)
    have : 0 ≤ |α| * ψ1 y ^ 2 := by positivity
    nlinarith
  have hup : ∀ y, ψ1 y ≤ 1 + c / |β| := by
    intro y
    have h := (hpq y).1
    have : ψ1 y ^ 2 ≤ c / |β| := by
      rw [le_div_iff₀ hb]; nlinarith
    nlinarith [sq_nonneg (ψ1 y - 1)]
  have hQ' : ∀ y, 0 ≤ ψ1 y → ψ1 y ≤ 2 * |α| * ψ y ^ 2 * ψ3 y := by
    intro y hy
    obtain ⟨hq, hp⟩ := hpq y
    set p := ψ y * ψ2 y with hpdef
    set q := ψ1 y ^ 2 with hqdef
    have e1 : |5 * α + 2 * β| ≤ 5 * |α| + 2 * |β| := by
      calc |5 * α + 2 * β| ≤ |5 * α| + |2 * β| := abs_add_le _ _
        _ = 5 * |α| + 2 * |β| := by rw [abs_mul, abs_mul]; norm_num
    have e2 : |4 * α + 2 * β| ≤ 4 * |α| + 2 * |β| := by
      calc |4 * α + 2 * β| ≤ |4 * α| + |2 * β| := abs_add_le _ _
        _ = 4 * |α| + 2 * |β| := by rw [abs_mul, abs_mul]; norm_num
    have f1 : (5 * α + 2 * β) * (|β| * p) ≤ (5 * |α| + 2 * |β|) * c := by
      calc (5 * α + 2 * β) * (|β| * p) ≤ |(5 * α + 2 * β) * (|β| * p)| := le_abs_self _
        _ = |5 * α + 2 * β| * (|β| * |p|) := by rw [abs_mul, abs_mul, abs_abs]
        _ ≤ (5 * |α| + 2 * |β|) * c := by
          apply mul_le_mul e1 hp (by positivity) (by positivity)
    have hq0 : 0 ≤ |β| * q := mul_nonneg (abs_nonneg _) (sq_nonneg _)
    have f2 : -((4 * α + 2 * β) * (|β| * q)) ≤ (4 * |α| + 2 * |β|) * (2 * c / 3) := by
      calc -((4 * α + 2 * β) * (|β| * q)) ≤ |(4 * α + 2 * β) * (|β| * q)| := neg_le_abs _
        _ = |4 * α + 2 * β| * (|β| * q) := by rw [abs_mul, abs_of_nonneg hq0]
        _ ≤ (4 * |α| + 2 * |β|) * (2 * c / 3) := by
          apply mul_le_mul e2 hq hq0 (by positivity)
    have hB : 1 / 2 ≤ 1 - (5 * α + 2 * β) * ψ y * ψ2 y + (4 * α + 2 * β) * ψ1 y ^ 2 := by
      have hBb : |β| * (1 - (1 - (5 * α + 2 * β) * p + (4 * α + 2 * β) * q)) ≤ |β| / 2 := by
        nlinarith
      have : (5 * α + 2 * β) * ψ y * ψ2 y = (5 * α + 2 * β) * p := by rw [hpdef]; ring
      rw [this]
      by_contra hcon
      push_neg at hcon
      nlinarith
    have hQy := hQ y
    nlinarith [mul_nonneg hy (sub_nonneg.2 hB)]
  exact core |α| (1 + c / |β|) ψ ψ1 ψ2 ψ3 ha h0 h1 h2 hpos hlow hup hQ'

theorem bent_end_complete :
    (∀ (α β c : ℝ) (ψ ψ1 ψ2 ψ3 : ℝ → ℝ), α < 0 → β ≠ 0 →
      c * (46 * |α| + 20 * |β|) ≤ 3 * |β| →
      (∀ y, HasDerivAt ψ (ψ1 y) y) → (∀ y, HasDerivAt ψ1 (ψ2 y) y) →
      (∀ y, HasDerivAt ψ2 (ψ3 y) y) → (∀ y, 0 < ψ y) →
      (∀ y, |β| * |3 * (ψ y * ψ2 y - ψ1 y ^ 2)| ≤ c) →
      (∀ y, |β| * |ψ y * ψ2 y - 3 * ψ1 y ^ 2| ≤ c) →
      (∀ y, |α| * |6 * ψ y * ψ2 y - 12 * ψ1 y ^ 2| ≤ c) →
      (∀ y, ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y + (4 * α + 2 * β) * ψ1 y ^ 2)
          + α * ψ y ^ 2 * ψ3 y ≤ 0) →
      Tendsto (fun t => ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2) atTop atTop) ∧
    (∀ (α β c : ℝ) (ψ ψ1 ψ2 ψ3 : ℝ → ℝ), α < 0 → β ≠ 0 →
      c * (46 * |α| + 20 * |β|) ≤ 3 * |β| →
      (∀ y, HasDerivAt ψ (ψ1 y) y) → (∀ y, HasDerivAt ψ1 (ψ2 y) y) →
      (∀ y, HasDerivAt ψ2 (ψ3 y) y) → (∀ y, 0 < ψ y) →
      (∀ y, |β| * |3 * (ψ y * ψ2 y - ψ1 y ^ 2)| ≤ c) →
      (∀ y, |β| * |ψ y * ψ2 y - 3 * ψ1 y ^ 2| ≤ c) →
      (∀ y, |α| * |6 * ψ y * ψ2 y - 12 * ψ1 y ^ 2| ≤ c) →
      (∀ y, 0 ≤ ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y + (4 * α + 2 * β) * ψ1 y ^ 2)
          + α * ψ y ^ 2 * ψ3 y) →
      Tendsto (fun t => ∫ y in t..(0:ℝ), 1 / ψ y ^ 2) atBot atTop) := by
  refine ⟨fun α β c ψ ψ1 ψ2 ψ3 hα hβ hc h0 h1 h2 hpos hl1 hl3 hR hQ =>
    phys α β c ψ ψ1 ψ2 ψ3 hα hβ hc h0 h1 h2 hpos hl1 hl3 hR hQ, ?_⟩
  intro α β c ψ ψ1 ψ2 ψ3 hα hβ hc h0 h1 h2 hpos hl1 hl3 hR hQ
  -- reflect `y ↦ -y`
  have hm := phys α β c (fun y => ψ (-y)) (fun y => -ψ1 (-y)) (fun y => ψ2 (-y))
    (fun y => -ψ3 (-y)) hα hβ hc
    (fun y => reflect h0 y)
    (fun y => by have h := (reflect h1 y).neg; rw [neg_neg] at h; exact h)
    (fun y => reflect h2 y)
    (fun y => hpos (-y))
    (fun y => by simpa using hl1 (-y))
    (fun y => by simpa using hl3 (-y))
    (fun y => by simpa using hR (-y))
    (fun y => by have := hQ (-y); simp only [neg_sq]; nlinarith)
  have e : ∀ t : ℝ, (∫ y in (0:ℝ)..t, 1 / ψ (-y) ^ 2) = ∫ y in (-t)..(0:ℝ), 1 / ψ y ^ 2 := by
    intro t
    rw [intervalIntegral.integral_comp_neg (fun y => 1 / ψ y ^ 2), neg_zero]
  have hm' : Tendsto (fun t => ∫ y in (-t)..(0:ℝ), 1 / ψ y ^ 2) atTop atTop := by
    simpa only [e] using hm
  have := hm'.comp tendsto_neg_atBot_atTop
  simpa [Function.comp_def, neg_neg] using this

end BentEndComplete
