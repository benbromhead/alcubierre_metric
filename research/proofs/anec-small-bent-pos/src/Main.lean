import Mathlib

open Real MeasureTheory Filter Topology Set

noncomputable section
namespace BentEndCompletePos

/-- antitone from a pointwise derivative that is nonpositive on the open interval -/
lemma anti_of_hasDeriv {f f' : ℝ → ℝ} {a b : ℝ} (hd : ∀ x, HasDerivAt f (f' x) x)
    (hneg : ∀ x ∈ Ioo a b, f' x ≤ 0) : AntitoneOn f (Icc a b) := by
  have hc : ContinuousOn f (Icc a b) := fun x _ => (hd x).continuousAt.continuousWithinAt
  apply antitoneOn_of_deriv_nonpos (convex_Icc a b) hc
  · intro x _; exact (hd x).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [interior_Icc] at hx
    rw [(hd x).deriv]; exact hneg x hx

/-- divergence of `∫₀ᵗ ψ⁻²` from the bound `ψ² ≤ A (1 + y)` -/
lemma int_diverges (ψ : ℝ → ℝ) (A : ℝ) (hA : 0 < A) (cψ : Continuous ψ) (hpos : ∀ y, 0 < ψ y)
    (hb : ∀ y, 0 ≤ y → ψ y ^ 2 ≤ A * (1 + y)) :
    Tendsto (fun t => ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2) atTop atTop := by
  have hcont : Continuous (fun y => 1 / ψ y ^ 2) :=
    continuous_const.div (cψ.pow 2) (fun y => pow_ne_zero 2 (hpos y).ne')
  have hlow : ∀ t, 0 ≤ t → Real.log (1 + t) / A ≤ ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2 := by
    intro t ht
    have hgi : IntervalIntegrable (fun y : ℝ => (1 + y)⁻¹ / A) volume 0 t := by
      apply ContinuousOn.intervalIntegrable
      apply ContinuousOn.div_const
      apply ContinuousOn.inv₀ (continuousOn_const.add continuousOn_id)
      intro y hy
      rw [uIcc_of_le ht] at hy
      exact (by linarith [hy.1] : (0:ℝ) < 1 + y).ne'
    have hval : ∫ y in (0:ℝ)..t, (1 + y)⁻¹ / A = Real.log (1 + t) / A := by
      rw [intervalIntegral.integral_div]
      congr 1
      rw [intervalIntegral.integral_comp_add_left (fun x => x⁻¹) 1]
      rw [integral_inv_of_pos (by norm_num) (by linarith)]
      norm_num
    rw [← hval]
    apply intervalIntegral.integral_mono_on ht hgi (hcont.intervalIntegrable 0 t)
    intro y hy
    have hy0 : 0 < 1 + y := by linarith [hy.1]
    have h1 : 1 / (A * (1 + y)) ≤ 1 / ψ y ^ 2 :=
      one_div_le_one_div_of_le (pow_pos (hpos y) 2) (hb y hy.1)
    have h2 : (1 + y)⁻¹ / A = 1 / (A * (1 + y)) := by field_simp
    rw [h2]; exact h1
  have hlog : Tendsto (fun t : ℝ => Real.log (1 + t) / A) atTop atTop := by
    apply Tendsto.atTop_div_const hA
    exact Real.tendsto_log_atTop.comp (tendsto_atTop_add_const_left _ 1 tendsto_id)
  exact tendsto_atTop_mono' atTop (eventually_atTop.2 ⟨0, hlow⟩) hlog


/-- maximum point `z` of `ψ` on `[0, y]` and the last point `w ≤ z` where `ψ'` is not positive -/
lemma last_point (ψ ψ1 : ℝ → ℝ) (d0 : ∀ y, HasDerivAt ψ (ψ1 y) y) (cψ1 : Continuous ψ1)
    (y : ℝ) (hy : 0 ≤ y) :
    ∃ z ∈ Icc 0 y, (∀ t ∈ Icc 0 y, ψ t ≤ ψ z) ∧
      ∃ w ∈ Icc 0 z, (w = 0 ∨ ψ1 w = 0) ∧ ∀ t ∈ Ioo w z, 0 ≤ ψ1 t := by
  have cψ : Continuous ψ := continuous_iff_continuousAt.2 fun t => (d0 t).continuousAt
  obtain ⟨z, hz, hzmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 hy) cψ.continuousOn
  have hzm : ∀ t ∈ Icc 0 y, ψ t ≤ ψ z := fun t ht => hzmax ht
  refine ⟨z, hz, hzm, ?_⟩
  have hz1 : 0 < z → 0 ≤ ψ1 z := by
    intro hz0
    by_contra hneg
    push Not at hneg
    have ev : ∀ᶠ t in 𝓝 z, ψ1 t < 0 := cψ1.continuousAt.eventually_lt continuousAt_const hneg
    obtain ⟨δ, hδ, hδb⟩ := Metric.eventually_nhds_iff.1 ev
    have ht0z : max 0 (z - δ / 2) < z := max_lt hz0 (by linarith)
    obtain ⟨ξ, hξ, hξeq⟩ := exists_hasDerivAt_eq_slope ψ ψ1 ht0z cψ.continuousOn
      (fun x _ => d0 x)
    have hξneg : ψ1 ξ < 0 := by
      apply hδb
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith [hξ.1, hξ.2, le_max_right 0 (z - δ / 2)]
    have hpos' : 0 < z - max 0 (z - δ / 2) := by linarith
    rw [hξeq] at hξneg
    have hneg' : ψ z - ψ (max 0 (z - δ / 2)) < 0 := by
      by_contra h; push Not at h
      exact absurd hξneg (not_lt.2 (div_nonneg h hpos'.le))
    have := hzm (max 0 (z - δ / 2)) ⟨le_max_left _ _, by linarith [hz.2, max_le hz.1 (by linarith : z - δ / 2 ≤ z)]⟩
    linarith
  set S : Set ℝ := Icc 0 z ∩ {t | ψ1 t ≤ 0} with hS
  by_cases hSne : S.Nonempty
  · have hSc : IsCompact S := isCompact_Icc.inter_right (isClosed_le cψ1 continuous_const)
    obtain ⟨w, hwS, hwmax⟩ := hSc.exists_isMaxOn hSne continuousOn_id
    have after : ∀ t ∈ Ioc w z, 0 < ψ1 t := by
      intro t ht
      by_contra hn; push Not at hn
      have : t ≤ w := hwmax ⟨⟨by linarith [hwS.1.1, ht.1], ht.2⟩, hn⟩
      linarith [ht.1]
    refine ⟨w, hwS.1, ?_, fun t ht => (after t ⟨ht.1, ht.2.le⟩).le⟩
    rcases eq_or_lt_of_le hwS.1.2 with hwz | hwz
    · rcases eq_or_lt_of_le hwS.1.1 with h0 | h0
      · left; exact h0.symm
      · right
        have h1 := hz1 (by rw [← hwz]; exact h0)
        rw [← hwz] at h1
        exact le_antisymm hwS.2 h1
    · right
      by_contra hne
      have hlt : ψ1 w < 0 := lt_of_le_of_ne hwS.2 hne
      have ev : ∀ᶠ t in 𝓝 w, ψ1 t < 0 := cψ1.continuousAt.eventually_lt continuousAt_const hlt
      obtain ⟨δ, hδ, hδb⟩ := Metric.eventually_nhds_iff.1 ev
      have h1 : w < min z (w + δ / 2) := lt_min hwz (by linarith)
      have h2 : min z (w + δ / 2) ≤ z := min_le_left _ _
      have h3 : ψ1 (min z (w + δ / 2)) < 0 := by
        apply hδb
        rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [min_le_right z (w + δ / 2)]
      linarith [after _ ⟨h1, h2⟩]
  · refine ⟨0, ⟨le_refl 0, hz.1⟩, Or.inl rfl, fun t ht => ?_⟩
    by_contra hn; push Not at hn
    exact hSne ⟨t, ⟨ht.1.le, ht.2.le⟩, hn.le⟩

/-- growth bound from the Lyapunov functional `Ξ` and the comparison functional `V` -/
lemma growth (ψ ψ1 Xi Xid V Vd : ℝ → ℝ) (d0 : ∀ y, HasDerivAt ψ (ψ1 y) y)
    (cψ1 : Continuous ψ1) (hpos : ∀ y, 0 < ψ y)
    (dXi : ∀ y, HasDerivAt Xi (Xid y) y) (hXid : ∀ y, Xid y ≤ -ψ1 y ^ 2)
    (hXi0 : ∀ y, ψ1 y = 0 → 0 ≤ Xi y)
    (dV : ∀ y, HasDerivAt V (Vd y) y) (hVd : ∀ y, 0 ≤ ψ1 y → Vd y ≤ 0)
    (hcmp : ∀ z w, V z ≤ V w → ψ z ≤ 2 * ψ w) :
    ∀ y, 0 ≤ y → ψ y ^ 2 ≤ 4 * (ψ 0 + |Xi 0| / 2 + 1 / 2) ^ 2 * (1 + y) := by
  intro y hy
  set K0 : ℝ := ψ 0 + |Xi 0| / 2 + 1 / 2 with hK0
  set μ : ℝ := Real.sqrt (1 + y) with hμ
  have hμ1 : 1 ≤ μ := by rw [hμ]; exact Real.one_le_sqrt.mpr (by linarith)
  have hμpos : 0 < μ := by linarith
  have hμsq : μ ^ 2 = 1 + y := Real.sq_sqrt (by linarith)
  have dL : ∀ t, HasDerivAt (fun t => ψ t + μ / 2 * Xi t - t / (2 * μ))
      (ψ1 t + μ / 2 * Xid t - 1 / (2 * μ)) t := by
    intro t
    exact ((d0 t).add ((dXi t).const_mul (μ / 2))).sub ((hasDerivAt_id' t).div_const (2 * μ))
  have hLanti : AntitoneOn (fun t => ψ t + μ / 2 * Xi t - t / (2 * μ)) (Icc 0 y) := by
    apply anti_of_hasDeriv dL
    intro t _
    have h2 : μ / 2 * Xid t ≤ μ / 2 * (-ψ1 t ^ 2) :=
      mul_le_mul_of_nonneg_left (hXid t) (by positivity)
    have h3 : ψ1 t + μ / 2 * (-ψ1 t ^ 2) - 1 / (2 * μ) = -((μ * ψ1 t - 1) ^ 2) / (2 * μ) := by
      field_simp; ring
    have h4 : -((μ * ψ1 t - 1) ^ 2) / (2 * μ) ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg (μ * ψ1 t - 1)]) (by positivity)
    linarith
  have hexp : μ * K0 = ψ 0 * μ + μ / 2 * |Xi 0| + μ / 2 := by rw [hK0]; ring
  have hψ0 : ψ 0 ≤ ψ 0 * μ := le_mul_of_one_le_right (hpos 0).le hμ1
  have bw : ∀ w ∈ Icc 0 y, (w = 0 ∨ ψ1 w = 0) → ψ w ≤ μ * K0 := by
    intro w hw hw0
    have hX0 : μ / 2 * Xi 0 ≤ μ / 2 * |Xi 0| :=
      mul_le_mul_of_nonneg_left (le_abs_self _) (by positivity)
    have hX0' : 0 ≤ μ / 2 * |Xi 0| := by positivity
    have hyμ : y / (2 * μ) ≤ μ / 2 := by
      rw [div_le_iff₀ (by positivity)]; nlinarith
    rcases hw0 with h | h
    · rw [h, hexp]; linarith
    · have hl := hLanti ⟨le_refl 0, hy⟩ hw hw.1
      simp only [zero_div, sub_zero] at hl
      have hwy : w / (2 * μ) ≤ y / (2 * μ) := div_le_div_of_nonneg_right hw.2 (by positivity)
      have : 0 ≤ μ / 2 * Xi w := mul_nonneg (by positivity) (hXi0 w h)
      rw [hexp]; linarith
  obtain ⟨z, hz, hzm, w, hwI, hw0, hwpos⟩ := last_point ψ ψ1 d0 cψ1 y hy
  have hVanti : AntitoneOn V (Icc w z) := anti_of_hasDeriv dV (fun t ht => hVd t (hwpos t ht))
  have hz2 : ψ z ≤ 2 * ψ w := hcmp z w (hVanti ⟨le_refl w, hwI.2⟩ ⟨hwI.2, le_refl z⟩ hwI.2)
  have hbw := bw w ⟨hwI.1, le_trans hwI.2 hz.2⟩ hw0
  have hyz : ψ y ≤ ψ z := hzm y ⟨hy, le_refl y⟩
  have : ψ y ≤ 2 * (μ * K0) := by linarith
  have hpy := hpos y
  calc ψ y ^ 2 ≤ (2 * (μ * K0)) ^ 2 := by gcongr
    _ = 4 * K0 ^ 2 * μ ^ 2 := by ring
    _ = 4 * K0 ^ 2 * (1 + y) := by rw [hμsq]


lemma dXi_lemma (α β : ℝ) (ψ ψ1 ψ2 ψ3 ψ4 : ℝ → ℝ)
    (d0 : ∀ y, HasDerivAt ψ (ψ1 y) y) (d1 : ∀ y, HasDerivAt ψ1 (ψ2 y) y)
    (d2 : ∀ y, HasDerivAt ψ2 (ψ3 y) y) (d3 : ∀ y, HasDerivAt ψ3 (ψ4 y) y) (y : ℝ) :
    HasDerivAt (fun t => -ψ t * (2 * (ψ1 t * (1 - (5 * α + 2 * β) * ψ t * ψ2 t
      + (4 * α + 2 * β) * ψ1 t ^ 2) + α * ψ t ^ 2 * ψ3 t)
      + 4 * (α + β) * ψ t * ψ1 t * ψ2 t - (16 * α + 8 * β) / 3 * ψ1 t ^ 3))
    (-2 * ψ y * (ψ2 y + α * ψ y ^ 2 * ψ4 y - 5 * α * ψ y * ψ2 y ^ 2
      + 2 * (β - α) * ψ1 y ^ 2 * ψ2 y) - (4 * α * ψ y ^ 2 * ψ2 y ^ 2
      + ψ1 y ^ 2 * (2 + (8 * α + 4 * β) / 3 * ψ1 y ^ 2))) y := by
  have hQd := ((d1 y).mul (((hasDerivAt_const y (1:ℝ)).sub (((d0 y).const_mul (5 * α + 2 * β)).mul
    (d2 y))).add (((d1 y).pow 2).const_mul (4 * α + 2 * β)))).add
    ((((d0 y).pow 2).const_mul α).mul (d3 y))
  have h := ((d0 y).neg).mul (((hQd.const_mul 2).add ((((d0 y).const_mul (4 * (α + β))).mul
    (d1 y)).mul (d2 y))).sub (((d1 y).pow 3).const_mul ((16 * α + 8 * β) / 3)))
  convert h using 1
  simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Nat.cast_ofNat, Nat.add_one_sub_one, pow_one, Pi.pow_apply]
  ring

lemma dV_lemma (α β : ℝ) (ψ ψ1 ψ2 ψ3 : ℝ → ℝ)
    (d0 : ∀ y, HasDerivAt ψ (ψ1 y) y) (d2 : ∀ y, HasDerivAt ψ2 (ψ3 y) y) (y : ℝ) :
    HasDerivAt (fun t => ψ t + α * ψ t ^ 2 * ψ2 t - 2 / 3 * ψ t)
    ((ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y
      + (4 * α + 2 * β) * ψ1 y ^ 2) + α * ψ y ^ 2 * ψ3 y)
      - ((-(7 * α + 2 * β) * (ψ y * ψ2 y) + (4 * α + 2 * β) * ψ1 y ^ 2) + 2 / 3) * ψ1 y) y := by
  have h := ((d0 y).add ((((d0 y).pow 2).const_mul α).mul (d2 y))).sub ((d0 y).const_mul (2 / 3))
  convert h using 1
  simp only [Nat.cast_ofNat, Nat.add_one_sub_one, pow_one, Pi.pow_apply]
  ring


lemma pt_bounds (α β c p p1 p2 : ℝ) (hα : 0 < α) (hβ0 : β ≠ 0)
    (hsm : c * (46 * |α| + 20 * |β|) ≤ 3 * |β|)
    (hb1 : |β| * |3 * (p * p2 - p1 ^ 2)| ≤ c) (hb2 : |β| * |p * p2 - 3 * p1 ^ 2| ≤ c) :
    -1 ≤ (8 * α + 4 * β) / 3 * p1 ^ 2 ∧ |α * (p * p2)| ≤ 1 / 12 ∧
      |(-(7 * α + 2 * β) * (p * p2) + (4 * α + 2 * β) * p1 ^ 2)| ≤ 2 / 3 := by
  have hβ : 0 < |β| := abs_pos.mpr hβ0
  have hαa : |α| = α := abs_of_pos hα
  have hc0 : 0 ≤ c := le_trans (mul_nonneg hβ.le (abs_nonneg _)) hb1
  have hsq : 0 ≤ p1 ^ 2 := sq_nonneg _
  have hY : 3 * |β| * p1 ^ 2 ≤ 2 * c := by
    have e1 : |β| * (3 * (p * p2 - p1 ^ 2)) ≤ |β| * |3 * (p * p2 - p1 ^ 2)| :=
      mul_le_mul_of_nonneg_left (le_abs_self _) hβ.le
    have e2 : |β| * (-(p * p2 - 3 * p1 ^ 2)) ≤ |β| * |p * p2 - 3 * p1 ^ 2| :=
      mul_le_mul_of_nonneg_left (neg_le_abs _) hβ.le
    nlinarith
  have hX : |β| * |p * p2| ≤ c := by
    have e1 : |β| * (3 * (p * p2 - p1 ^ 2)) ≤ |β| * |3 * (p * p2 - p1 ^ 2)| :=
      mul_le_mul_of_nonneg_left (le_abs_self _) hβ.le
    have e1' : |β| * (-(3 * (p * p2 - p1 ^ 2))) ≤ |β| * |3 * (p * p2 - p1 ^ 2)| :=
      mul_le_mul_of_nonneg_left (neg_le_abs _) hβ.le
    have e2 : |β| * (-(p * p2 - 3 * p1 ^ 2)) ≤ |β| * |p * p2 - 3 * p1 ^ 2| :=
      mul_le_mul_of_nonneg_left (neg_le_abs _) hβ.le
    have e2' : |β| * (p * p2 - 3 * p1 ^ 2) ≤ |β| * |p * p2 - 3 * p1 ^ 2| :=
      mul_le_mul_of_nonneg_left (le_abs_self _) hβ.le
    rcases abs_cases (p * p2) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> nlinarith
  have h20 : 20 * (|β| * c) ≤ 3 * |β| := by
    have : 0 ≤ c * (46 * α) := mul_nonneg hc0 (by positivity)
    rw [hαa] at hsm; nlinarith
  refine ⟨?_, ?_, ?_⟩
  · have hb : -|β| ≤ β := neg_abs_le β
    have h1 : |β| * (-(1:ℝ)) ≤ |β| * ((8 * α + 4 * β) / 3 * p1 ^ 2) := by
      have k1 : 0 ≤ (β + |β|) * (|β| * p1 ^ 2) := mul_nonneg (by linarith) (mul_nonneg hβ.le hsq)
      have k2 : 0 ≤ |β| * (α * p1 ^ 2) := mul_nonneg hβ.le (mul_nonneg hα.le hsq)
      have k3 : |β| * (3 * |β| * p1 ^ 2) ≤ |β| * (2 * c) := mul_le_mul_of_nonneg_left hY hβ.le
      nlinarith [k1, k2, k3, h20]
    exact le_of_mul_le_mul_left h1 hβ
  · rw [abs_mul, hαa]
    have h1 : |β| * (α * |p * p2|) ≤ |β| * (1 / 12) := by
      have : 0 ≤ c * (20 * |β|) := mul_nonneg hc0 (by positivity)
      rw [hαa] at hsm
      nlinarith [abs_nonneg (p * p2)]
    exact le_of_mul_le_mul_left h1 hβ
  · have h1 : |β| * |(-(7 * α + 2 * β) * (p * p2) + (4 * α + 2 * β) * p1 ^ 2)|
        ≤ |β| * (2 / 3) := by
      have t1 : |(-(7 * α + 2 * β) * (p * p2) + (4 * α + 2 * β) * p1 ^ 2)|
          ≤ (7 * α + 2 * |β|) * |p * p2| + (4 * α + 2 * |β|) * p1 ^ 2 := by
        calc _ ≤ |(-(7 * α + 2 * β) * (p * p2))| + |(4 * α + 2 * β) * p1 ^ 2| :=
              abs_add_le _ _
          _ = |7 * α + 2 * β| * |p * p2| + |4 * α + 2 * β| * p1 ^ 2 := by
              rw [abs_mul (-(7 * α + 2 * β)), abs_mul (4 * α + 2 * β), abs_neg, abs_of_nonneg hsq]
          _ ≤ (7 * α + 2 * |β|) * |p * p2| + (4 * α + 2 * |β|) * p1 ^ 2 := by
              gcongr
              · calc |7 * α + 2 * β| ≤ |7 * α| + |2 * β| := abs_add_le _ _
                  _ = 7 * α + 2 * |β| := by rw [abs_mul, abs_mul]; norm_num [hαa]
              · calc |4 * α + 2 * β| ≤ |4 * α| + |2 * β| := abs_add_le _ _
                  _ = 4 * α + 2 * |β| := by rw [abs_mul, abs_mul]; norm_num [hαa]
      have t2 : |β| * ((7 * α + 2 * |β|) * |p * p2| + (4 * α + 2 * |β|) * p1 ^ 2)
          ≤ |β| * (2 / 3) := by
        have u2 : |β| * p1 ^ 2 ≤ 2 * c / 3 := by linarith
        have : |β| * ((7 * α + 2 * |β|) * |p * p2| + (4 * α + 2 * |β|) * p1 ^ 2)
            = (7 * α + 2 * |β|) * (|β| * |p * p2|) + (4 * α + 2 * |β|) * (|β| * p1 ^ 2) := by
          ring
        rw [this]
        have v1 : (7 * α + 2 * |β|) * (|β| * |p * p2|) ≤ (7 * α + 2 * |β|) * c :=
          mul_le_mul_of_nonneg_left hX (by positivity)
        have v2 : (4 * α + 2 * |β|) * (|β| * p1 ^ 2) ≤ (4 * α + 2 * |β|) * (2 * c / 3) :=
          mul_le_mul_of_nonneg_left u2 (by positivity)
        have h46 : 46 * (α * c) ≤ 3 * |β| := by
          have : 0 ≤ c * (20 * |β|) := mul_nonneg hc0 (by positivity)
          rw [hαa] at hsm; nlinarith
        nlinarith
      calc _ ≤ |β| * ((7 * α + 2 * |β|) * |p * p2| + (4 * α + 2 * |β|) * p1 ^ 2) :=
            mul_le_mul_of_nonneg_left t1 hβ.le
        _ ≤ _ := t2
    exact le_of_mul_le_mul_left h1 hβ

/-- clause 1: `Q ≤ 0` on `ℝ` -/
theorem end_pos (α β c : ℝ) (ψ ψ1 ψ2 ψ3 ψ4 : ℝ → ℝ) (hα : 0 < α) (hβ0 : β ≠ 0)
    (hsm : c * (46 * |α| + 20 * |β|) ≤ 3 * |β|)
    (d0 : ∀ y, HasDerivAt ψ (ψ1 y) y) (d1 : ∀ y, HasDerivAt ψ1 (ψ2 y) y)
    (d2 : ∀ y, HasDerivAt ψ2 (ψ3 y) y) (d3 : ∀ y, HasDerivAt ψ3 (ψ4 y) y) (hpos : ∀ y, 0 < ψ y)
    (hb1 : ∀ y, |β| * |3 * (ψ y * ψ2 y - ψ1 y ^ 2)| ≤ c)
    (hb2 : ∀ y, |β| * |ψ y * ψ2 y - 3 * ψ1 y ^ 2| ≤ c)
    (hP : ∀ y, 0 ≤ ψ2 y + α * ψ y ^ 2 * ψ4 y - 5 * α * ψ y * ψ2 y ^ 2
          + 2 * (β - α) * ψ1 y ^ 2 * ψ2 y)
    (hQ : ∀ y, ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y + (4 * α + 2 * β) * ψ1 y ^ 2)
          + α * ψ y ^ 2 * ψ3 y ≤ 0) :
    Tendsto (fun t => ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2) atTop atTop := by
  have pb := fun y => pt_bounds α β c (ψ y) (ψ1 y) (ψ2 y) hα hβ0 hsm (hb1 y) (hb2 y)
  have cψ : Continuous ψ := continuous_iff_continuousAt.2 fun t => (d0 t).continuousAt
  have cψ1 : Continuous ψ1 := continuous_iff_continuousAt.2 fun t => (d1 t).continuousAt
  have hgr := growth ψ ψ1
    (fun t => -ψ t * (2 * (ψ1 t * (1 - (5 * α + 2 * β) * ψ t * ψ2 t
      + (4 * α + 2 * β) * ψ1 t ^ 2) + α * ψ t ^ 2 * ψ3 t)
      + 4 * (α + β) * ψ t * ψ1 t * ψ2 t - (16 * α + 8 * β) / 3 * ψ1 t ^ 3))
    (fun y => -2 * ψ y * (ψ2 y + α * ψ y ^ 2 * ψ4 y - 5 * α * ψ y * ψ2 y ^ 2
      + 2 * (β - α) * ψ1 y ^ 2 * ψ2 y) - (4 * α * ψ y ^ 2 * ψ2 y ^ 2
      + ψ1 y ^ 2 * (2 + (8 * α + 4 * β) / 3 * ψ1 y ^ 2)))
    (fun t => ψ t + α * ψ t ^ 2 * ψ2 t - 2 / 3 * ψ t)
    (fun y => (ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y
      + (4 * α + 2 * β) * ψ1 y ^ 2) + α * ψ y ^ 2 * ψ3 y)
      - ((-(7 * α + 2 * β) * (ψ y * ψ2 y) + (4 * α + 2 * β) * ψ1 y ^ 2) + 2 / 3) * ψ1 y)
    d0 cψ1 hpos (dXi_lemma α β ψ ψ1 ψ2 ψ3 ψ4 d0 d1 d2 d3) ?_ ?_ (dV_lemma α β ψ ψ1 ψ2 ψ3 d0 d2)
    ?_ ?_
  · have hK : 0 < ψ 0 + |(-ψ 0 * (2 * (ψ1 0 * (1 - (5 * α + 2 * β) * ψ 0 * ψ2 0
        + (4 * α + 2 * β) * ψ1 0 ^ 2) + α * ψ 0 ^ 2 * ψ3 0)
        + 4 * (α + β) * ψ 0 * ψ1 0 * ψ2 0 - (16 * α + 8 * β) / 3 * ψ1 0 ^ 3))| / 2 + 1 / 2 := by
      have := hpos 0; positivity
    exact int_diverges ψ _ (by positivity) cψ hpos hgr
  · intro y
    have h1 : 0 ≤ ψ y * (ψ2 y + α * ψ y ^ 2 * ψ4 y - 5 * α * ψ y * ψ2 y ^ 2
      + 2 * (β - α) * ψ1 y ^ 2 * ψ2 y) := mul_nonneg (hpos y).le (hP y)
    have h2 : 0 ≤ α * ψ y ^ 2 * ψ2 y ^ 2 := by have := hα; positivity
    have h3 : 0 ≤ ψ1 y ^ 2 * (1 + (8 * α + 4 * β) / 3 * ψ1 y ^ 2) :=
      mul_nonneg (sq_nonneg _) (by linarith [(pb y).1])
    nlinarith
  · intro y h
    simp only [h]
    have := hQ y; rw [h] at this
    have := hpos y
    nlinarith
  · intro y hy
    have he := (abs_le.mp (pb y).2.2).1
    have : 0 ≤ ((-(7 * α + 2 * β) * (ψ y * ψ2 y) + (4 * α + 2 * β) * ψ1 y ^ 2) + 2 / 3) * ψ1 y :=
      mul_nonneg (by linarith) hy
    linarith [hQ y]
  · intro z w hzw
    have e1 : ψ z + α * ψ z ^ 2 * ψ2 z - 2 / 3 * ψ z = ψ z * (1 / 3 + α * (ψ z * ψ2 z)) := by ring
    have e2 : ψ w + α * ψ w ^ 2 * ψ2 w - 2 / 3 * ψ w = ψ w * (1 / 3 + α * (ψ w * ψ2 w)) := by ring
    rw [e1, e2] at hzw
    have a1 := abs_le.mp (pb z).2.1
    have a2 := abs_le.mp (pb w).2.1
    have m1 : ψ z * (1 / 4) ≤ ψ z * (1 / 3 + α * (ψ z * ψ2 z)) :=
      mul_le_mul_of_nonneg_left (by linarith [a1.1]) (hpos z).le
    have m2 : ψ w * (1 / 3 + α * (ψ w * ψ2 w)) ≤ ψ w * (5 / 12) :=
      mul_le_mul_of_nonneg_left (by linarith [a2.2]) (hpos w).le
    linarith [hpos w]


lemma neg_comp {f f' : ℝ → ℝ} (hd : ∀ y, HasDerivAt f (f' y) y) (y : ℝ) :
    HasDerivAt (fun t => f (-t)) (-f' (-y)) y := by
  have := (hd (-y)).comp y (hasDerivAt_neg y)
  simpa [Function.comp_def] using this

theorem bent_end_complete_pos :
    (∀ (α β c : ℝ) (ψ ψ1 ψ2 ψ3 ψ4 : ℝ → ℝ), 0 < α → β ≠ 0 →
      c * (46 * |α| + 20 * |β|) ≤ 3 * |β| →
      (∀ y, HasDerivAt ψ (ψ1 y) y) → (∀ y, HasDerivAt ψ1 (ψ2 y) y) →
      (∀ y, HasDerivAt ψ2 (ψ3 y) y) → (∀ y, HasDerivAt ψ3 (ψ4 y) y) → (∀ y, 0 < ψ y) →
      (∀ y, |β| * |3 * (ψ y * ψ2 y - ψ1 y ^ 2)| ≤ c) →
      (∀ y, |β| * |ψ y * ψ2 y - 3 * ψ1 y ^ 2| ≤ c) →
      (∀ y, |α| * |6 * ψ y * ψ2 y - 12 * ψ1 y ^ 2| ≤ c) →
      (∀ y, 0 ≤ ψ2 y + α * ψ y ^ 2 * ψ4 y - 5 * α * ψ y * ψ2 y ^ 2
          + 2 * (β - α) * ψ1 y ^ 2 * ψ2 y) →
      (∀ y, ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y + (4 * α + 2 * β) * ψ1 y ^ 2)
          + α * ψ y ^ 2 * ψ3 y ≤ 0) →
      Tendsto (fun t => ∫ y in (0:ℝ)..t, 1 / ψ y ^ 2) atTop atTop) ∧
    (∀ (α β c : ℝ) (ψ ψ1 ψ2 ψ3 ψ4 : ℝ → ℝ), 0 < α → β ≠ 0 →
      c * (46 * |α| + 20 * |β|) ≤ 3 * |β| →
      (∀ y, HasDerivAt ψ (ψ1 y) y) → (∀ y, HasDerivAt ψ1 (ψ2 y) y) →
      (∀ y, HasDerivAt ψ2 (ψ3 y) y) → (∀ y, HasDerivAt ψ3 (ψ4 y) y) → (∀ y, 0 < ψ y) →
      (∀ y, |β| * |3 * (ψ y * ψ2 y - ψ1 y ^ 2)| ≤ c) →
      (∀ y, |β| * |ψ y * ψ2 y - 3 * ψ1 y ^ 2| ≤ c) →
      (∀ y, |α| * |6 * ψ y * ψ2 y - 12 * ψ1 y ^ 2| ≤ c) →
      (∀ y, 0 ≤ ψ2 y + α * ψ y ^ 2 * ψ4 y - 5 * α * ψ y * ψ2 y ^ 2
          + 2 * (β - α) * ψ1 y ^ 2 * ψ2 y) →
      (∀ y, 0 ≤ ψ1 y * (1 - (5 * α + 2 * β) * ψ y * ψ2 y + (4 * α + 2 * β) * ψ1 y ^ 2)
          + α * ψ y ^ 2 * ψ3 y) →
      Tendsto (fun t => ∫ y in t..(0:ℝ), 1 / ψ y ^ 2) atBot atTop) := by
  refine ⟨fun α β c ψ ψ1 ψ2 ψ3 ψ4 hα hβ hsm d0 d1 d2 d3 hpos hb1 hb2 _ hP hQ =>
    end_pos α β c ψ ψ1 ψ2 ψ3 ψ4 hα hβ hsm d0 d1 d2 d3 hpos hb1 hb2 hP hQ, ?_⟩
  intro α β c ψ ψ1 ψ2 ψ3 ψ4 hα hβ hsm d0 d1 d2 d3 hpos hb1 hb2 _ hP hQ
  have h := end_pos α β c (fun t => ψ (-t)) (fun t => -ψ1 (-t)) (fun t => ψ2 (-t))
    (fun t => -ψ3 (-t)) (fun t => ψ4 (-t)) hα hβ hsm
    (fun y => neg_comp d0 y)
    (fun y => by convert (neg_comp d1 y).neg using 1; ring)
    (fun y => neg_comp d2 y)
    (fun y => by convert (neg_comp d3 y).neg using 1; ring)
    (fun y => hpos (-y))
    (fun y => by simpa [neg_sq] using hb1 (-y))
    (fun y => by simpa [neg_sq] using hb2 (-y))
    (fun y => by have := hP (-y); simp only [neg_sq]; linarith)
    (fun y => by have := hQ (-y); simp only [neg_sq]; nlinarith)
  have e : ∀ t, ∫ y in (0:ℝ)..t, 1 / ψ (-y) ^ 2 = ∫ y in -t..(0:ℝ), 1 / ψ y ^ 2 := by
    intro t
    rw [intervalIntegral.integral_comp_neg (fun y => 1 / ψ y ^ 2)]
    simp
  refine (h.comp tendsto_neg_atBot_atTop).congr ?_
  intro t
  simp only [Function.comp, e, neg_neg]

end BentEndCompletePos
