import Mathlib

open MeasureTheory Set Filter Topology

namespace Detector

/-- `x = 1/(4s)`. The unnormalized heat pairing is the half-line Gaussian
    transform of a cosine response. `d` can overestimate the aperture distance. -/
structure HeatProbe (lo d T : ℝ) (H w Y : ℝ → ℝ) : Prop where
  floor : 0 ≤ lo
  ordered : lo ≤ d
  deadline : d < T
  wave : Continuous w
  bounded : ∃ B : ℝ, 0 < B ∧ ∀ t : ℝ, |w t| ≤ B
  early : ∀ t ∈ Ioc 0 lo, w t = 0
  transform : ∀ x : ℝ, 0 < x → H x = ∫ t in Ioi (0:ℝ), Real.exp (-x * t^2) * w t
  heatRate : ∀ E : ℝ, d < E → ∀ᶠ x : ℝ in atTop, Real.exp (-x * E^2) ≤ H x
  primitive : ∀ t ∈ Ioo 0 T, HasDerivAt Y (w t) t

/-- The two bit channels have opposite infinitesimal polarizations. The sample
    clock is common to them. `cut` is a comparison deadline in the same unit. -/
structure Readout (T rate : ℝ) (Y : ℝ → ℝ) (plus minus clock : ℝ → ℝ → ℝ)
    (cut : ℝ → ℝ) : Prop where
  start : ∀ t ∈ Ioo 0 T, plus t 0 = 0 ∧ minus t 0 = 0
  linear : ∀ t ∈ Ioo 0 T, HasDerivAt (plus t) (Y t) 0 ∧ HasDerivAt (minus t) (-Y t) 0
  rate_pos : 0 < rate
  stamp : ∀ t ∈ Ioo 0 T, clock t 0 = rate * t ∧ ContinuousAt (clock t) 0
  slow : rate * T < cut 0
  stable : ContinuousAt cut 0

private lemma positive_wave {lo d T : ℝ} {H w Y : ℝ → ℝ}
    (h : HeatProbe lo d T H w Y) : ∃ t ∈ Ioo lo T, 0 < w t := by
  have hd := h.floor.trans h.ordered
  obtain ⟨E, he, et⟩ := exists_between h.deadline
  have ep := hd.trans_lt he
  have tp := ep.trans et
  have gap : 0 < T^2 - E^2 := by nlinarith
  obtain ⟨B, bp, bd⟩ := h.bounded
  let C := B * (Real.sqrt (Real.pi / 1) / 2)
  obtain ⟨x, low, hx, big⟩ := ((h.heatRate E he).and
    ((eventually_ge_atTop (1:ℝ)).and (eventually_gt_atTop ((C + T^2) / (T^2 - E^2))))).exists
  have xp := zero_lt_one.trans_le hx
  let f := fun t : ℝ => Real.exp (-x * t^2) * w t
  have int : IntegrableOn f (Ioi 0) := by
    apply Integrable.integrableOn
    apply ((integrable_exp_neg_mul_sq xp).const_mul B).mono'
    · have cw := h.wave
      exact (show Continuous f by unfold f; fun_prop).aestronglyMeasurable
    · apply Eventually.of_forall
      intro t
      unfold f
      rw [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _), mul_comm]
      exact mul_le_mul_of_nonneg_right (bd t) (Real.exp_pos _).le
  by_contra! no
  let A := B * Real.exp (-(x-1)*T^2)
  have aux : IntegrableOn (fun t : ℝ => A * Real.exp (-1 * t^2)) (Ioi 0) :=
    ((integrable_exp_neg_mul_sq (show (0:ℝ) < 1 by norm_num)).const_mul A).integrableOn
  have upper : H x ≤ C * Real.exp (-(x-1)*T^2) := by
    rw [h.transform x xp]
    have step : ∀ t ∈ Ioi (0:ℝ), f t ≤ A * Real.exp (-1 * t^2) := by
      intro t ht
      rcases lt_or_ge t T with lt | ge
      · have wt : w t ≤ 0 := by
          rcases le_or_gt t lo with st | st
          · exact (h.early t ⟨ht, st⟩).le
          · exact no t ⟨st, lt⟩
        exact (mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le wt).trans
          (by unfold A; positivity)
      · calc
          f t ≤ B * Real.exp (-x*t^2) := by
            unfold f; rw [mul_comm]
            exact mul_le_mul_of_nonneg_right ((le_abs_self _).trans (bd t)) (Real.exp_pos _).le
          _ ≤ A * Real.exp (-1*t^2) := by
            unfold A
            rw [mul_assoc, ← Real.exp_add]
            apply mul_le_mul_of_nonneg_left _ bp.le
            apply Real.exp_le_exp.mpr
            linarith only [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ tp.le ge 2)
              (sub_nonneg.mpr hx)]
    apply (setIntegral_mono_on int aux measurableSet_Ioi step).trans
    rw [integral_const_mul, integral_gaussian_Ioi]
    unfold A C
    exact le_of_eq (by ring)
  have ratio : Real.exp (-x * E^2 - (-(x-1)*T^2)) ≤ C := by
    rw [Real.exp_sub]
    exact (div_le_iff₀ (Real.exp_pos _)).mpr (low.trans upper)
  linarith only [(Real.add_one_le_exp _).trans ratio, (div_lt_iff₀ gap).mp big]

private lemma small_amplitudes {p m : ℝ → ℝ} {y : ℝ} (hy : y ≠ 0)
    (pz : p 0 = 0) (mz : m 0 = 0) (pd : HasDerivAt p y 0) (md : HasDerivAt m (-y) 0) :
    ∀ᶠ ε : ℝ in 𝓝[>] 0, p ε * m ε < 0 ∧ ε * |y| / 2 < |p ε| ∧ ε * |y| / 2 < |m ε| := by
  have ps : Tendsto (fun ε => p ε / ε) (𝓝[>] 0) (𝓝 y) := by
    simpa only [smul_eq_mul, zero_add, pz, sub_zero, div_eq_inv_mul] using pd.tendsto_slope_zero_right
  have ms : Tendsto (fun ε => m ε / ε) (𝓝[>] 0) (𝓝 (-y)) := by
    simpa only [smul_eq_mul, zero_add, mz, sub_zero, div_eq_inv_mul] using md.tendsto_slope_zero_right
  have sign := (ps.mul ms).eventually_lt_const (show y * -y < 0 by nlinarith [sq_pos_of_ne_zero hy])
  have gap : |y| / 2 < |y| := by linarith [abs_pos.mpr hy]
  have mg : |y| / 2 < |-y| := by rwa [abs_neg]
  filter_upwards [self_mem_nhdsWithin, sign, ps.abs.eventually_const_lt gap,
    ms.abs.eventually_const_lt mg] with ε he hs hp hm
  have ep : 0 < ε := he
  rw [div_mul_div_comm, div_lt_iff₀ (mul_pos ep ep), zero_mul] at hs
  rw [abs_div, abs_of_pos ep, lt_div_iff₀ ep] at hp hm
  exact ⟨hs, by linarith only [hp], by linarith only [hm]⟩

theorem heat_to_finite_readout (lo d T rate : ℝ) (H w Y : ℝ → ℝ)
    (plus minus clock : ℝ → ℝ → ℝ) (cut : ℝ → ℝ)
    (h : HeatProbe lo d T H w Y) (r : Readout T rate Y plus minus clock cut) :
    ∃ t ∈ Ioo lo T, 0 < w t ∧ Y t ≠ 0 ∧
      ∀ᶠ ε : ℝ in 𝓝[>] 0, 0 < clock t ε ∧ clock t ε < cut ε ∧
        plus t ε * minus t ε < 0 ∧
        ε * |Y t| / 2 < |plus t ε| ∧ ε * |Y t| / 2 < |minus t ε| := by
  obtain ⟨s, hs, ws⟩ := positive_wave h
  have dy := h.primitive s ⟨h.floor.trans_lt hs.1, hs.2⟩
  have near : ∀ᶠ t in 𝓝[≠] s, t ∈ Ioo lo T :=
    (show ∀ᶠ t in 𝓝 s, t ∈ Ioo lo T from Ioo_mem_nhds hs.1 hs.2).filter_mono nhdsWithin_le_nhds
  have good := (h.wave.continuousAt.tendsto.eventually_const_lt ws).filter_mono
    (nhdsWithin_le_nhds (s := {s}ᶜ))
  obtain ⟨t, ht, wt, yt⟩ := (near.and (good.and (dy.eventually_ne (c := 0) ws.ne'))).exists
  refine ⟨t, ht, wt, yt, ?_⟩
  have ti : t ∈ Ioo 0 T := ⟨h.floor.trans_lt ht.1, ht.2⟩
  obtain ⟨p0, m0⟩ := r.start t ti
  obtain ⟨dp, dm⟩ := r.linear t ti
  obtain ⟨stamp, cc⟩ := r.stamp t ti
  have pos : 0 < clock t 0 := by rw [stamp]; exact mul_pos r.rate_pos ti.1
  have before : clock t 0 < cut 0 := by
    rw [stamp]; exact (mul_lt_mul_of_pos_left ti.2 r.rate_pos).trans r.slow
  have sched := (cc.tendsto.eventually_const_lt pos).and
    (cc.tendsto.eventually_lt r.stable.tendsto before)
  filter_upwards [sched.filter_mono nhdsWithin_le_nhds, small_amplitudes yt p0 m0 dp dm]
    with ε tm bits
  exact ⟨tm.1, tm.2, bits⟩

end Detector
