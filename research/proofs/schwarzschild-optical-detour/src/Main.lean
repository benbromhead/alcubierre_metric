import Mathlib

open Filter MeasureTheory Set
open scoped InnerProductSpace

namespace ExteriorBypass

noncomputable section

abbrev V := EuclideanSpace ℝ (Fin 3)

def impact (M S : ℝ) := Real.sqrt (M * S)

def leg (M S : ℝ) (e n : V) (t : ℝ) := (S * t) • e + (impact M S * (1 - t)) • n

def velocity (M S : ℝ) (e n : V) := S • e - impact M S • n

def speed (M : ℝ) (x v : V) :=
  let f := 1 - 2 * M / ‖x‖
  Real.sqrt (f * ‖v‖ ^ 2 + (1 - f) * (⟪x, v⟫_ℝ / ‖x‖) ^ 2) / f

def charge (M S : ℝ) (e n : V) (t : ℝ) := speed M (leg M S e n t) (velocity M S e n)

def cost (M S : ℝ) (e n : V) := ∫ t in (0 : ℝ)..1, charge M S e n t

def upper (M S : ℝ) := S + 13 / 2 * M + 3 / 2 * M * (Real.log S - Real.log M)

def LegBound (M S : ℝ) (e n : V) :=
  leg M S e n 0 = impact M S • n ∧ leg M S e n 1 = S • e ∧
  (∀ t ∈ Icc (0 : ℝ) 1,
    HasDerivAt (leg M S e n) (velocity M S e n) t ∧
    ‖leg M S e n t‖ ^ 2 = (S * t) ^ 2 + (impact M S * (1 - t)) ^ 2 ∧
    impact M S / 2 ≤ ‖leg M S e n t‖ ∧
    charge M S e n t ≤ ‖velocity M S e n‖ / (1 - 2 * M / ‖leg M S e n t‖)) ∧
  IntervalIntegrable (charge M S e n) volume 0 1 ∧ cost M S e n ≤ upper M S

-- Dimension, not a normalized cross product: this also handles parallel endpoints.
private lemma normal (e f : V) : ∃ n : V, ‖n‖ = 1 ∧ ⟪e, n⟫_ℝ = 0 ∧ ⟪f, n⟫_ℝ = 0 := by
  classical
  let K := Submodule.span ℝ ({e,f} : Set V)
  have hk : K ≠ ⊤ := by
    intro hh
    have h : Module.finrank ℝ K ≤ ({e,f} : Set V).toFinset.card := finrank_span_le_card _
    rw [hh, finrank_top, finrank_euclideanSpace_fin, Set.toFinset_insert] at h
    have hc := h.trans (Finset.card_insert_le _ _)
    simp at hc
  obtain ⟨w, hw, hw0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (mt Submodule.orthogonal_eq_bot_iff.mp hk)
  refine ⟨‖w‖⁻¹ • w, ?_, ?_, ?_⟩
  · rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity), inv_mul_cancel₀ (norm_ne_zero_iff.mpr hw0)]
  · rw [real_inner_smul_right, (K.mem_orthogonal w).mp hw e (Submodule.subset_span (by simp)), mul_zero]
  · rw [real_inner_smul_right, (K.mem_orthogonal w).mp hw f (Submodule.subset_span (by simp)), mul_zero]

private lemma geometry (M S t : ℝ) {e n : V} (he : ‖e‖ = 1) (hn : ‖n‖ = 1) (ho : ⟪e, n⟫_ℝ = 0) :
    HasDerivAt (leg M S e n) (velocity M S e n) t ∧
    ‖leg M S e n t‖ ^ 2 = (S * t) ^ 2 + (impact M S * (1 - t)) ^ 2 ∧
    ‖velocity M S e n‖ ^ 2 = S ^ 2 + impact M S ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · have x := hasDerivAt_id' t
    refine (((x.const_mul S).smul_const e).add
      ((((hasDerivAt_const t (1:ℝ)).sub x).const_mul (impact M S)).smul_const n)).congr_deriv ?_
    simp [velocity, sub_eq_add_neg]
  · unfold leg
    rw [norm_add_sq_real, real_inner_smul_left, real_inner_smul_right, ho]
    simp [norm_smul, he, hn, Real.norm_eq_abs, mul_pow, sq_abs]
  · unfold velocity
    rw [norm_sub_sq_real, real_inner_smul_left, real_inner_smul_right, ho]
    simp [norm_smul, he, hn, Real.norm_eq_abs, sq_abs]

private lemma speed_le {M : ℝ} {x : V} (v : V) (hm : 0 < M) (hr : 2*M < ‖x‖) :
    speed M x v ≤ ‖v‖ / (1 - 2 * M / ‖x‖) := by
  have hx : 0 < ‖x‖ := by linarith
  have hf : 0 < 1 - 2*M/‖x‖ := sub_pos.mpr ((div_lt_one hx).2 hr)
  have hi : |⟪x, v⟫_ℝ / ‖x‖| ≤ ‖v‖ := by
    rw [abs_div, abs_of_pos hx, div_le_iff₀ hx, mul_comm]
    exact abs_real_inner_le_norm x v
  have hs : (⟪x, v⟫_ℝ / ‖x‖)^2 ≤ ‖v‖ ^ 2 := by
    simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) hi 2
  apply div_le_div_of_nonneg_right _ hf.le
  apply Real.sqrt_le_iff.2
  refine ⟨norm_nonneg _, ?_⟩
  linarith only [mul_le_mul_of_nonneg_left hs (by positivity : 0 ≤ 2*M/‖x‖)]

private lemma affine_log (A B : ℝ) {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    (∫ t in a..b, A + B / t) = (b-a)*A + B * (Real.log b - Real.log a) := by
  have hz : (0 : ℝ) ∉ uIcc a b := by
    rw [uIcc_of_le hab]
    exact fun h => ha.not_ge h.1
  have hb := ha.trans_le hab
  have hi : IntervalIntegrable (fun t : ℝ => B * t⁻¹) volume a b := by
    apply ContinuousOn.intervalIntegrable
    exact continuousOn_const.mul (continuousOn_id.inv₀ (by intro t ht h; exact hz (h ▸ ht)))
  simp_rw [div_eq_mul_inv]
  rw [intervalIntegral.integral_add intervalIntegrable_const hi, intervalIntegral.integral_const,
    intervalIntegral.integral_const_mul, integral_inv hz, Real.log_div hb.ne' ha.ne', smul_eq_mul]

private lemma majorant {M S r d : ℝ} (hm : 0 < M) (hs : 4*M < S) (hr : 8*M < r)
    (hd : d ≤ S + M/2) : d / (1 - 2*M/r) ≤ S + M/2 + 3*M*S/r := by
  have hp : 0 < r := by linarith
  have hq : 0 < r - 2*M := by linarith
  have hS : 0 < S := by linarith
  have hf : 0 < 1 - 2*M/r := sub_pos.mpr ((div_lt_one hp).2 (by linarith))
  calc
    d / (1 - 2*M/r) = d + 2*M*d/(r-2*M) := by field_simp; ring
    _ ≤ _ := by
      apply add_le_add hd
      apply (div_le_div_iff₀ hq hp).2
      have hl : 2*d*r ≤ 3*S*(r-2*M) := by
        linarith only [mul_le_mul_of_nonneg_right (show d ≤ 9/8*S by linarith) hp.le,
          mul_le_mul_of_nonneg_left hr.le hS.le]
      linarith only [mul_le_mul_of_nonneg_left hl hm.le]

-- Separate the small interval nearest the common offset before integrating 1/t.
private lemma split_cost {M S : ℝ} {F : ℝ → ℝ} (hm : 0 < M) (hs : 0 < S)
    (hb : impact M S ≤ S) (hc : ContinuousOn F (Icc 0 1))
    (hnear : ∀ t ∈ Icc (0:ℝ) 1, F t ≤ S + M/2 + 6*M*S/impact M S)
    (hfar : ∀ t ∈ Ioc (0:ℝ) 1, F t ≤ S + M/2 + 3*M/t) :
    (∫ t in (0:ℝ)..1, F t) ≤ upper M S := by
  let a := impact M S / S
  have hp : 0 < impact M S := by unfold impact; positivity
  have ha : 0 < a := div_pos hp hs
  have ha1 : a ≤ 1 := (div_le_one hs).2 hb
  have i0 : IntervalIntegrable F volume 0 a := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le ha.le]
    exact hc.mono (Icc_subset_Icc le_rfl ha1)
  have i1 : IntervalIntegrable F volume a 1 := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le ha1]
    exact hc.mono (Icc_subset_Icc ha.le le_rfl)
  have ip : IntervalIntegrable (fun t : ℝ => S + M/2 + 3*M/t) volume a 1 := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le ha1]
    exact continuousOn_const.add (continuousOn_const.div continuousOn_id
      (fun t ht => (ha.trans_le ht.1).ne'))
  have h0 : (∫ t in (0:ℝ)..a, F t) ≤ ∫ _t in (0:ℝ)..a, S + M/2 + 6*M*S/impact M S :=
    intervalIntegral.integral_mono_on ha.le i0 intervalIntegrable_const
      (fun t ht => hnear t ⟨ht.1, ht.2.trans ha1⟩)
  have h1 : (∫ t in a..1, F t) ≤ ∫ t in a..1, S + M/2 + 3*M/t :=
    intervalIntegral.integral_mono_on ha1 i1 ip (fun t ht => hfar t ⟨ha.trans_le ht.1,ht.2⟩)
  rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at h0
  rw [affine_log _ _ ha ha1, Real.log_one] at h1
  have hlog : Real.log a = (Real.log M - Real.log S)/2 := by
    unfold a
    rw [Real.log_div hp.ne' hs.ne']
    unfold impact
    rw [Real.log_sqrt (by positivity), Real.log_mul hm.ne' hs.ne']
    ring
  have he : a * (6*M*S/impact M S) = 6*M := by unfold a; field_simp
  rw [hlog] at h1
  rw [← intervalIntegral.integral_add_adjacent_intervals i0 i1]
  unfold upper
  linarith only [he, h0, h1]

private lemma clearance {r S b t : ℝ} (hr : 0 ≤ r) (hb : 0 < b) (hbs : b ≤ S)
    (he : r ^ 2 = (S*t)^2 + (b*(1-t))^2) : b/2 ≤ r ∧ S*t ≤ r := by
  have hx : S*t ≤ r := by nlinarith only [hr, he, sq_nonneg (b*(1-t))]
  have hy : b*(1-t) ≤ r := by nlinarith only [hr, he, sq_nonneg (S*t)]
  refine ⟨?_, hx⟩
  rcases le_total t (1/2 : ℝ) with h | h
  · linarith only [hy, mul_le_mul_of_nonneg_left h hb.le]
  · linarith only [hx, hbs, mul_le_mul_of_nonneg_left h (hb.le.trans hbs)]

set_option maxHeartbeats 700000 in
private lemma leg_bound {M S : ℝ} {e n : V} (hm : 0 < M) (hs : 4*M < S)
    (hb : 16*M < impact M S) (he : ‖e‖ = 1) (hn : ‖n‖ = 1) (ho : ⟪e,n⟫_ℝ = 0) :
    LegBound M S e n := by
  have hS : 0 < S := by linarith
  have hp : 0 < impact M S := by linarith
  have hsq : impact M S ^ 2 = M * S := Real.sq_sqrt (by positivity)
  have hbs : impact M S ≤ S := by nlinarith
  have hd : ‖velocity M S e n‖ ≤ S + M/2 := by
    have hv := (geometry M S 0 he hn ho).2.2
    nlinarith only [hv, hsq, hS, hm, sq_nonneg M]
  have near (t : ℝ) := clearance (norm_nonneg _) hp hbs (geometry M S t he hn ho).2.1
  have h8 (t : ℝ) : 8*M < ‖leg M S e n t‖ := by linarith only [hb, (near t).1]
  have hr (t : ℝ) : 2*M < ‖leg M S e n t‖ := by linarith only [hm, h8 t]
  have hq (t : ℝ) : charge M S e n t ≤ S + M/2 + 3*M*S/‖leg M S e n t‖ :=
    (speed_le (velocity M S e n) hm (hr t)).trans (majorant hm hs (h8 t) hd)
  have hc : ContinuousOn (charge M S e n) (Icc 0 1) := by
    intro t _
    have hx : 0 < ‖leg M S e n t‖ := by linarith only [hm, hr t]
    have hf : 0 < 1 - 2*M/‖leg M S e n t‖ := sub_pos.mpr ((div_lt_one hx).2 (hr t))
    have hl := (geometry M S t he hn ho).1.continuousAt
    apply ContinuousAt.continuousWithinAt
    unfold charge speed
    fun_prop (disch := first | exact hx.ne' | exact hf.ne')
  refine ⟨by simp [leg], by simp [leg], ?_, ?_, ?_⟩
  · intro t _
    obtain ⟨ht, hs', _⟩ := geometry M S t he hn ho
    exact ⟨ht, hs', (near t).1, speed_le _ hm (hr t)⟩
  · apply ContinuousOn.intervalIntegrable
    rwa [uIcc_of_le zero_le_one]
  · apply split_cost hm hS hbs hc
    · intro t _
      have ht : 0 < ‖leg M S e n t‖ := by linarith only [hm, hr t]
      apply (hq t).trans
      apply add_le_add_right
      apply (div_le_div_iff₀ ht hp).2
      linarith only [mul_le_mul_of_nonneg_left (near t).1 (by positivity : 0 ≤ M*S)]
    · intro t ht
      have hx : 0 < ‖leg M S e n t‖ := by linarith only [hm, hr t]
      apply (hq t).trans
      apply add_le_add_right
      apply (div_le_div_iff₀ hx ht.1).2
      linarith only [mul_le_mul_of_nonneg_left (near t).2 hm.le]

theorem escapingTailBypass (M R C : ℝ) (hM : 0 < M) (hR : 2 * M < R) :
    ∀ᶠ S : ℝ in atTop,
      R < S ∧ R < impact M S / 2 ∧
      (∀ r ∈ Icc R S, 1 + 2 * M / r ≤ 1 / (1 - 2 * M / r)) ∧
      2 * upper M S + C < 2 * (∫ r in R..S, 1 + 2 * M / r) ∧
      ∀ e f : V, ‖e‖ = 1 → ‖f‖ = 1 → ∃ n : V, ‖n‖ = 1 ∧
        ⟪e, n⟫_ℝ = 0 ∧ ⟪f, n⟫_ℝ = 0 ∧ LegBound M S e n ∧ LegBound M S f n ∧
        cost M S e n + cost M S f n + C < 2 * (∫ r in R..S, 1 + 2 * M / r) := by
  have hr : 0 < R := by linarith
  filter_upwards [eventually_gt_atTop R, eventually_gt_atTop (256*M),
    eventually_gt_atTop ((2*R)^2/M), Real.tendsto_log_atTop.eventually
      (eventually_gt_atTop ((2*R+13*M+C-3*M*Real.log M+4*M*Real.log R)/M))]
    with S hs hs' hclear hgap
  have hp : 0 < S := hr.trans hs
  have h4 : 4*M < S := by linarith
  have h16 : 16*M < impact M S := by
    unfold impact
    rw [Real.lt_sqrt (by positivity)]
    nlinarith only [mul_lt_mul_of_pos_left hs' hM]
  have hbig : R < impact M S / 2 := by
    apply (lt_div_iff₀ (by norm_num : (0:ℝ)<2)).2
    unfold impact
    rw [Real.lt_sqrt (by positivity)]
    linarith only [(div_lt_iff₀ hM).1 hclear]
  have hcost : 2 * upper M S + C < 2 * (∫ r in R..S, 1 + 2 * M / r) := by
    rw [affine_log _ _ hr hs.le]
    unfold upper
    linarith only [(div_lt_iff₀ hM).1 hgap]
  refine ⟨hs, hbig, ?_, hcost, ?_⟩
  · intro r h
    have hpos := hr.trans_le h.1
    have hf := sub_pos.mpr ((div_lt_one hpos).2 (hR.trans_le h.1))
    apply (le_div_iff₀ hf).2
    nlinarith only [sq_nonneg (2*M/r)]
  · intro e f he hf
    obtain ⟨n, hn, hen, hfn⟩ := normal e f
    have h1 := leg_bound hM h4 h16 he hn hen
    have h2 := leg_bound hM h4 h16 hf hn hfn
    refine ⟨n, hn, hen, hfn, h1, h2, ?_⟩
    linarith only [hcost, h1.2.2.2.2, h2.2.2.2.2]

end

end ExteriorBypass
