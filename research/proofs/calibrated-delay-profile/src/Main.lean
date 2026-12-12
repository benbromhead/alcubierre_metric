import Mathlib

open Set MeasureTheory

namespace DelayProfile

noncomputable section

def L (m c : ℝ) : ℝ := 1 + c + 15 / 16 * m * (1 - c)

def D (m c : ℝ) : ℝ := c + m * (2 + c) * (1 - c) / L m c

def slope (m c : ℝ) : ℝ := 1 + m * (1 - c) / L m c - 2 * m * (2 + c) / L m c ^ 2

def z (ε c : ℝ) : ℝ := Real.sqrt (ε ^ 2 + (1 - ε ^ 2) * c ^ 2)

def profile (m ε δ c : ℝ) : ℝ := D m (z ε c) + δ

def rate (m ε c : ℝ) : ℝ := slope m (z ε c) * ((1 - ε ^ 2) * c / z ε c)

def G (m c : ℝ) : ℝ := D m c ^ 2 + (1 - 2 * m) * (1 - c ^ 2)

def optical (m c : ℝ) : ℝ := 1 / Real.sqrt (G m c)

private lemma slope_deriv {m c : ℝ} (h : 0 < L m c) : HasDerivAt (D m) (slope m c) c := by
  have x := hasDerivAt_id' c
  have y := (hasDerivAt_const c (1 : ℝ)).sub x
  have hL : HasDerivAt (L m) (1 - 15 / 16 * m) c := by
    refine ((x.const_add 1).add (y.const_mul (15 / 16 * m))).congr_deriv ?_
    ring
  refine (x.add ((((x.const_add 2).const_mul m).mul y).fun_div hL h.ne')).congr_deriv ?_
  unfold slope
  simp only [Pi.mul_apply, Pi.sub_apply]
  field_simp
  unfold L
  ring

private lemma slope_pos {m c : ℝ} (hm : 0 < m) (hu : m < 1 / 2)
    (hc : 0 ≤ c) (ht : c ≤ 1) (h : 0 < L m c) : 0 < slope m c := by
  have ha : 0 < 1/2 - m := sub_pos.mpr hu
  have hb : 0 < 2 - 2*m - 2*(15/16*m)^2 := by nlinarith
  have he : L m c ^ 2 - 2*m*(2+c) =
      161/1024 + 319/256 * (1/2 - m) + 225/256 * (1/2 - m)^2 +
      (2 - 2*m - 2*(15/16*m)^2)*c + (1-15/16*m)^2*c^2 := by unfold L; ring
  have hp : 0 < L m c ^ 2 - 2*m*(2+c) := by rw [he]; positivity
  have hs : 2*m*(2+c) / L m c^2 < 1 := by
    apply (div_lt_iff₀ (by positivity : 0 < L m c ^ 2)).2
    linarith only [hp]
  exact sub_pos.mpr (hs.trans_le (le_add_of_nonneg_right
    (div_nonneg (mul_nonneg hm.le (sub_nonneg.mpr ht)) h.le)))

set_option maxHeartbeats 700000 in
private lemma residual {m c : ℝ} (hu : m < 1 / 2) (hc : 0 ≤ c) (ht : c ≤ 1)
    (h : 0 < L m c) : 2 * c * D m c + (1 - c ^ 2) * slope m c ≤
        2 * D m c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) := by
  have he : (2 * D m c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) -
      (2 * c * D m c + (1 - c ^ 2) * slope m c)) * (16 * L m c) ^ 2 =
      m^2 * (1-c)^2 * (368 + 128*c - 208*c^2 - 675*m*(1-c^2)) := by
    unfold D slope
    field_simp
    unfold L
    ring
  have ha : 0 ≤ 1 - c^2 := by nlinarith
  have hb : 0 < 368 + 128*c - 208*c^2 - 675*m*(1-c^2) := by
    linarith only [mul_le_mul_of_nonneg_right hu.le ha, hc, sq_nonneg c]
  apply sub_nonneg.mp
  apply nonneg_of_mul_nonneg_left _ (by positivity : 0 < (16 * L m c) ^ 2)
  rw [he]
  positivity

private lemma raw {m : ℝ} (hm : 0 < m) (hu : m < 1 / 2) (c : ℝ) (h : c ∈ Icc (0 : ℝ) 1) :
    0 < L m c ∧ 0 < D m c ∧ c ≤ D m c ∧
    HasDerivAt (D m) (slope m c) c ∧ 0 < slope m c ∧
    2 * c * D m c + (1 - c ^ 2) * slope m c ≤
      2 * D m c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) ∧ 0 < G m c := by
  obtain ⟨hc, ht⟩ := h
  have hd := sub_nonneg.mpr ht
  have hL : 0 < L m c := by unfold L; positivity
  have hle : c ≤ D m c := le_add_of_nonneg_right (by positivity)
  have hD : 0 < D m c := by
    rcases ht.eq_or_lt with rfl | hlt
    · exact lt_of_lt_of_le zero_lt_one hle
    · have hp := sub_pos.mpr hlt
      unfold D
      positivity
  refine ⟨hL, hD, hle, slope_deriv hL, slope_pos hm hu hc ht hL, residual hu hc ht hL, ?_⟩
  have ha : 0 ≤ 1 - c^2 := by nlinarith
  have hf : 0 < 1 - 2*m := by linarith
  unfold G
  positivity

-- The last term is nonnegative. For small w the first term absorbs the possible
-- negative linear contribution of the middle term.
set_option maxHeartbeats 700000 in
private lemma optical_poly {w c : ℝ} (hw : 0 < w) (hc : 0 ≤ c) (ht : c ≤ 1) :
    0 < (1 + 15/16*w)^2 - ((c * (1 + 15/16*w) + (2+c)*w)^2 +
      (1-c^2-2*w*(1+c)^2)*(1+15/16*w)^2) * (1+9/10*w)^2 := by
  let p := ((3*w-1)^2*(4050*w^2+9099*w+5124)+269*w-4)/25600
  let q := 729*w^3/256+9801*w^2/1600+981*w/320-1/4
  let r := 729*w^3/512+12393*w^2/3200+2133*w/640+7/8
  have he : (1 + 15/16*w)^2 - ((c * (1 + 15/16*w) + (2+c)*w)^2 +
      (1-c^2-2*w*(1+c)^2)*(1+15/16*w)^2) * (1+9/10*w)^2 =
      w * (p + c*w*q + c^2*w*r) := by unfold p q r; ring
  rw [he]
  apply mul_pos hw
  have hr : 0 ≤ r := by unfold r; positivity
  apply add_pos_of_pos_of_nonneg _ (by positivity)
  have hq : 0 ≤ 729*w^3/256+9801*w^2/1600 := by positivity
  rcases le_total (1/10 : ℝ) w with h | h
  · have hp : 0 < p := by
      have hx : 0 ≤ (3*w-1)^2*(4050*w^2+9099*w+5124) := by positivity
      unfold p
      linarith only [h, hx]
    have hq' : 0 ≤ q := by unfold q; linarith only [h, hq]
    exact add_pos_of_pos_of_nonneg hp (by positivity)
  · have ha : (49:ℝ)/100 ≤ (3*w-1)^2 := by nlinarith [sq_nonneg (3*w-1+7/10)]
    have hb : (5124:ℝ) ≤ 4050*w^2+9099*w+5124 := by nlinarith
    have hp : 1/40 < p := by
      unfold p
      linarith only [mul_le_mul ha hb (by norm_num) (sq_nonneg _), hw]
    have hq' : -(1/4) ≤ q := by unfold q; linarith only [hq, hw]
    have hcw := (mul_le_mul_of_nonneg_right ht hw.le).trans (by simpa using h : 1*w ≤ 1/10)
    linarith only [hp, hcw, mul_le_mul_of_nonneg_left hq' (by positivity : 0 ≤ c*w)]

set_option maxHeartbeats 700000 in
private lemma optical_lt {m c : ℝ} (hm : 0 < m) (hc : 0 ≤ c) (ht : c < 1)
    (hL : 0 < L m c) (hG : 0 < G m c) :
    1 + 9 / 10 * (m * (1 - c) / (1 + c)) < optical m c := by
  let w := m * (1-c)/(1+c)
  let B := 1 + 15/16*w
  have hw : 0 < w := div_pos (mul_pos hm (sub_pos.mpr ht)) (by positivity)
  have hb : 0 < B := by unfold B; positivity
  have hp : 0 < 1 + c := by positivity
  have he : D m c * B = c * B + (2+c)*w := by
    unfold D B w
    field_simp
    unfold L
    ring
  have hf : (1-2*m)*(1-c^2) = 1-c^2-2*w*(1+c)^2 := by
    unfold w
    field_simp
    ring
  have hg : G m c * B^2 = (c * B + (2+c)*w)^2 + (1-c^2-2*w*(1+c)^2)*B^2 := by
    unfold G
    rw [hf, add_mul, ← mul_pow, he]
  have hx : 0 < B^2 - G m c * B^2 * (1+9/10*w)^2 := by
    rw [hg]
    exact optical_poly hw hc ht.le
  have hy : 0 < 1 - G m c * (1+9/10*w)^2 := by
    apply pos_of_mul_pos_left _ (by positivity : 0 ≤ B^2)
    linarith only [hx]
  apply (lt_div_iff₀ (Real.sqrt_pos.2 hG)).2
  change (1+9/10*w)*Real.sqrt (G m c) < 1
  have hs : ((1+9/10*w)*Real.sqrt (G m c))^2 < 1 := by
    rw [mul_pow, Real.sq_sqrt hG.le]
    linarith only [hy]
  nlinarith only [hs, sq_nonneg ((1+9/10*w)*Real.sqrt (G m c)-1)]

private lemma z_data {ε c : ℝ} (hε : 0 < ε) (hu : ε < 1) (hc : 0 ≤ c) (ht : c ≤ 1) :
    0 < z ε c ∧ c ≤ z ε c ∧ z ε c ≤ 1 ∧ z ε c ^ 2 = ε ^ 2 + (1 - ε ^ 2) * c ^ 2 ∧
    HasDerivAt (z ε) ((1 - ε ^ 2) * c / z ε c) c := by
  have he : 0 < 1 - ε ^ 2 := by nlinarith
  have ha : 0 ≤ 1 - c ^ 2 := by nlinarith
  have hz : 0 < ε ^ 2 + (1 - ε ^ 2) * c ^ 2 := by positivity
  have hp : 0 < z ε c := Real.sqrt_pos.2 hz
  have hs : z ε c ^ 2 = ε ^ 2 + (1 - ε ^ 2) * c ^ 2 := Real.sq_sqrt hz.le
  refine ⟨hp, ?_, ?_, hs, ?_⟩
  · nlinarith only [hc, hp, hs, mul_nonneg (sq_nonneg ε) ha]
  · nlinarith only [hp, hs, mul_nonneg he.le ha]
  · refine (((((hasDerivAt_id' c).pow 2).const_mul (1 - ε ^ 2)).const_add
      (ε ^ 2)).sqrt hz.ne').congr_deriv ?_
    unfold z
    simp only [Pi.pow_apply]
    ring

set_option maxHeartbeats 700000 in
private lemma smooth_sign {m ε δ c : ℝ} (hm : 0 < m) (hu : m < 1 / 2)
    (hε : 0 < ε) (ht : ε < 1) (hd : ε ≤ δ) (h : c ∈ Icc (0 : ℝ) 1) :
    0 < z ε c ∧ c ≤ z ε c ∧ z ε c ≤ 1 ∧ c < profile m ε δ c ∧
    HasDerivAt (profile m ε δ) (rate m ε c) c ∧ 0 ≤ rate m ε c ∧
    |2 * c * profile m ε δ c + (1 - c ^ 2) * rate m ε c| <
      2 * profile m ε δ c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) := by
  obtain ⟨hc, hc1⟩ := h
  obtain ⟨hp, hcZ, hz1, hs, hz'⟩ := z_data hε ht hc hc1
  obtain ⟨_, hD, hle, hD', hsl, hres, _⟩ := raw hm hu (z ε c) ⟨hp.le, hz1⟩
  have he : 0 < 1 - ε ^ 2 := by nlinarith
  have ha : 0 ≤ 1 - c ^ 2 := by nlinarith
  have hb : 0 ≤ 1 - z ε c ^ 2 := by nlinarith only [hp, hz1]
  have hδ := hε.trans_le hd
  have hpro : c < profile m ε δ c := (hcZ.trans hle).trans_lt (lt_add_of_pos_right _ hδ)
  have hr : 0 ≤ rate m ε c := by unfold rate; positivity
  refine ⟨hp, hcZ, hz1, hpro, (hD'.comp c hz').add_const δ, hr, ?_⟩
  have hv := hc.trans hpro.le
  rw [abs_of_nonneg (by positivity)]
  have hae : (1 - c^2) * rate m ε c = (1-z ε c^2)*slope m (z ε c)*(c/z ε c) := by
    have hj : 1 - z ε c^2 = (1-c^2)*(1-ε^2) := by rw [hs]; ring
    unfold rate
    rw [hj]
    ring
  rw [hae]
  have hv' := mul_le_of_le_one_right (mul_nonneg hb hsl.le) ((div_le_one hp).2 hcZ)
  have hdif : 0 ≤ z ε c^2 - c^2 := by nlinarith only [hc, hcZ]
  have hsq : z ε c^2 - c^2 ≤ δ^2 := by
    nlinarith only [hs, hε, hd, sq_nonneg (ε*c)]
  have hbad := mul_le_mul_of_nonneg_right (show -(1/2) ≤ 1-3*m by linarith) hdif
  have hl := mul_le_mul_of_nonneg_right hcZ hD.le
  have hδD := mul_nonneg (sub_nonneg.mpr (hcZ.trans hle)) hδ.le
  unfold profile
  linarith only [hres, hv', hbad, hl, hδD, mul_pos hδ hD, hsq, sq_pos_of_pos hδ]

private lemma area {m : ℝ} (hm : 0 < m) (hu : m < 1/2) :
    IntervalIntegrable (optical m) volume 0 1 ∧
    1 + 9/10*m*(2 * Real.log 2 - 1) < ∫ c in (0 : ℝ)..1, optical m c := by
  let J (c : ℝ) := 1 + 9/10*(m*(1-c)/(1+c))
  let H (c : ℝ) := c + 9/10*m*(2*Real.log (1+c)-c)
  have hJ : ContinuousOn J (Icc 0 1) := by
    unfold J
    fun_prop (disch := intro x hx; linarith [hx.1])
  have hO : ContinuousOn (optical m) (Icc 0 1) := by
    intro c hc
    obtain ⟨_, _, _, hd, _, _, hg⟩ := raw hm hu c hc
    have hG : ContinuousAt (G m) c := by
      have := hd.continuousAt
      unfold G
      fun_prop
    exact (continuousAt_const.div hG.sqrt (Real.sqrt_pos.2 hg).ne').continuousWithinAt
  have iJ : IntervalIntegrable J volume 0 1 := by
    apply ContinuousOn.intervalIntegrable
    rwa [uIcc_of_le zero_le_one]
  have iO : IntervalIntegrable (optical m) volume 0 1 := by
    apply ContinuousOn.intervalIntegrable
    rwa [uIcc_of_le zero_le_one]
  have hH : ∀ c ∈ uIcc (0 : ℝ) 1, HasDerivAt H (J c) c := by
    rw [uIcc_of_le zero_le_one]
    intro c hc
    have hp : 0 < 1+c := by linarith [hc.1]
    have x := hasDerivAt_id' c
    refine (x.add (((((x.const_add 1).log hp.ne').const_mul 2).sub x).const_mul
      (9/10*m))).congr_deriv ?_
    unfold J
    field_simp
    ring
  have eqJ := intervalIntegral.integral_eq_sub_of_hasDerivAt hH iJ
  have hj : H 1 - H 0 = 1 + 9/10*m*(2*Real.log 2-1) := by norm_num [H]
  have hlt (c : ℝ) (hc : c ∈ Icc (0 : ℝ) 1) (ht : c < 1) : J c < optical m c := by
    obtain ⟨hl, _, _, _, _, _, hg⟩ := raw hm hu c hc
    exact optical_lt hm hc.1 ht hl hg
  have hint : 0 < ∫ c in (0 : ℝ)..1, optical m c - J c := by
    apply intervalIntegral.integral_pos zero_lt_one (hO.sub hJ)
    · intro c hc
      rcases hc.2.eq_or_lt with he | he
      · subst c
        norm_num [optical, G, D, L, J]
      · exact (sub_pos.mpr (hlt c ⟨hc.1.le, hc.2⟩ he)).le
    · exact ⟨0, ⟨le_rfl, zero_le_one⟩, sub_pos.mpr (hlt 0 ⟨le_rfl, zero_le_one⟩ zero_lt_one)⟩
  rw [intervalIntegral.integral_sub iO iJ, eqJ, hj] at hint
  exact ⟨iO, sub_pos.mp hint⟩

theorem calibratedProfile (M R : ℝ) (hM : 0 < M) (hR : 2 * M < R) :
    let m := M / R
    (∀ c ∈ Icc (0 : ℝ) 1,
      0 < L m c ∧ 0 < D m c ∧ c ≤ D m c ∧
      HasDerivAt (D m) (slope m c) c ∧ 0 < slope m c ∧
      2 * c * D m c + (1 - c ^ 2) * slope m c ≤
        2 * D m c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) ∧
      0 < G m c ∧ (c < 1 → 1 + 9 / 10 * (m * (1 - c) / (1 + c)) < optical m c)) ∧
    optical m 1 = 1 ∧
    (∀ ε δ : ℝ, 0 < ε → ε < 1 → ε ≤ δ →
      StrictMonoOn (profile m ε δ) (Icc 0 1) ∧
      ∀ c ∈ Icc (0 : ℝ) 1,
        0 < z ε c ∧ c ≤ z ε c ∧ z ε c ≤ 1 ∧ c < profile m ε δ c ∧
        HasDerivAt (profile m ε δ) (rate m ε c) c ∧ 0 ≤ rate m ε c ∧
        |2 * c * profile m ε δ c + (1 - c ^ 2) * rate m ε c| <
          2 * profile m ε δ c ^ 2 + (1 - 3 * m) * (1 - c ^ 2)) ∧
    IntervalIntegrable (optical m) volume 0 1 ∧
    2 * R < 2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M ∧
    2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M <
      2 * R * (∫ c in (0 : ℝ)..1, optical m c) := by
  let m := M / R
  have hr : 0 < R := by linarith
  have hm : 0 < m := div_pos hM hr
  have hu : m < 1 / 2 := (div_lt_iff₀ hr).2 (by linarith)
  obtain ⟨hi, hi'⟩ := area hm hu
  refine ⟨?_, ?_, ?_, hi, ?_, ?_⟩
  · intro c hc
    obtain ⟨hl, hd, he, hder, hs, hb, hg⟩ := raw hm hu c hc
    exact ⟨hl, hd, he, hder, hs, hb, hg, fun ht => optical_lt hm hc.1 ht hl hg⟩
  · norm_num [optical, G, D, L]
  · intro ε δ he ht hd
    have hs (c : ℝ) (hc : c ∈ Icc (0 : ℝ) 1) := smooth_sign hm hu he ht hd hc
    refine ⟨strictMonoOn_of_deriv_pos (convex_Icc 0 1) ?_ ?_, hs⟩
    · intro c hc
      exact (hs c hc).2.2.2.2.1.continuousAt.continuousWithinAt
    · rw [interior_Icc]
      intro c hc
      obtain ⟨hp, _, hz, _, hder, _, _⟩ := hs c ⟨hc.1.le, hc.2.le⟩
      obtain ⟨_, _, _, _, hsl, _, _⟩ := raw hm hu (z ε c) ⟨hp.le, hz⟩
      have ha : 0 < 1 - ε^2 := by nlinarith
      rw [hder.deriv]
      exact mul_pos hsl (div_pos (mul_pos ha hc.1) hp)
  · have hl : 0 < 2*Real.log 2 - 1 := by linarith [Real.log_two_gt_d9]
    exact lt_add_of_pos_right _ (by positivity)
  · have he : 2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M =
        2 * R * (1 + 9/10*m*(2 * Real.log 2 - 1)) := by
      unfold m
      field_simp
      ring
    rw [he]
    exact mul_lt_mul_of_pos_left hi' (by positivity)

end

end DelayProfile
