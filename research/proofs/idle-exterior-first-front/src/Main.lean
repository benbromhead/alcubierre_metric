import Mathlib

open Set
namespace Front29

private theorem vanish {a b K : ℝ} {f : ℝ → ℝ}
    (hK : 0 ≤ K) (hf : Continuous f) (hn : ∀ t ∈ Icc a b, 0 ≤ f t)
    (he : ∀ t ∈ Icc a b, f t ≤ K * ∫ q in a..t, f q) :
    ∀ t ∈ Icc a b, f t = 0 := by
  let F := fun t => ∫ q in a..t, f q
  let g := fun t => Real.exp (-K * t) * F t
  have hd (t : ℝ) : HasDerivAt g
      (Real.exp (-K * t) * (-K * 1) * F t + Real.exp (-K * t) * f t) t := by
    have hF : HasDerivAt F (f t) t := intervalIntegral.integral_hasDerivAt_right
      (hf.intervalIntegrable a t) hf.aestronglyMeasurable.stronglyMeasurableAtFilter hf.continuousAt
    exact (((hasDerivAt_id' t).const_mul (-K)).exp).mul hF
  have ha : AntitoneOn g (Icc a b) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc a b)
      (fun t _ => (hd t).continuousAt.continuousWithinAt)
      (fun t _ => (hd t).differentiableAt.differentiableWithinAt) ?_
    intro t ht
    rw [(hd t).deriv]
    have h := he t (interior_subset ht)
    change f t ≤ K * F t at h
    linarith only [mul_le_mul_of_nonneg_left h (Real.exp_pos (-K * t)).le]
  intro t ht
  have h := ha (left_mem_Icc.mpr (ht.1.trans ht.2)) ht ht.1
  have hg : g a = 0 := by simp [g, F]
  rw [hg] at h
  have hF : F t ≤ 0 := nonpos_of_mul_nonpos_right h (Real.exp_pos _)
  exact le_antisymm ((he t ht).trans (mul_nonpos_of_nonneg_of_nonpos hK hF)) (hn t ht)

private theorem comparePaths {H L : ℝ} {x s f g : ℝ → ℝ}
    (hL : 0 ≤ L) (hx : Continuous x) (hs : Continuous s) (hf : Continuous f) (hg : Continuous g)
    (hi : x 0 ≤ s 0)
    (hpath : ∀ a d : ℝ, 0 ≤ a → a ≤ d → d ≤ H → x d - x a ≤ ∫ u in a..d, f u)
    (href : ∀ a d : ℝ, 0 ≤ a → a ≤ d → d ≤ H → s d - s a = ∫ u in a..d, g u)
    (hl : ∀ u ∈ Icc 0 H, s u ≤ x u → f u - g u ≤ L * (x u - s u)) :
    ∀ u ∈ Icc 0 H, x u ≤ s u := by
  intro t ht
  by_contra! hpos
  let w := fun q => x q - s q
  have hw : Continuous w := hx.sub hs
  have hp : 0 < w t := sub_pos.mpr hpos
  let S := Icc 0 t ∩ w ⁻¹' ({0} : Set ℝ)
  have hc : IsCompact S := isCompact_Icc.inter_right (isClosed_singleton.preimage hw)
  have hcross (u : ℝ) (hut : u ≤ t) (hu : w u ≤ 0) : ∃ v ∈ Icc u t, w v = 0 :=
    intermediate_value_Icc hut hw.continuousOn ⟨hu, hp.le⟩
  obtain ⟨v, hv, h0⟩ := hcross 0 ht.1 (sub_nonpos.mpr hi)
  obtain ⟨a, ha, hmax⟩ := hc.exists_isMaxOn ⟨v, hv, h0⟩ continuousOn_id
  have hzero : w a = 0 := ha.2
  have hnn : ∀ q ∈ Icc a t, 0 ≤ w q := by
    intro q hq
    by_contra! hn
    obtain ⟨u, hu, hu0⟩ := hcross q hq.2 hn.le
    have hua : u ≤ a := hmax (show u ∈ S from ⟨⟨ha.1.1.trans (hq.1.trans hu.1), hu.2⟩, hu0⟩)
    have hqa : q = a := le_antisymm (hu.1.trans hua) hq.1
    exact hn.ne (hqa ▸ hzero)
  have he : ∀ d ∈ Icc a t, w d ≤ L * ∫ u in a..d, w u := by
    intro d hd
    have hm : (∫ u in a..d, f u - g u) ≤ ∫ u in a..d, L * w u := by
      apply intervalIntegral.integral_mono_on hd.1 ((hf.sub hg).intervalIntegrable _ _)
        ((continuous_const.mul hw).intervalIntegrable _ _)
      intro u hu
      exact hl u ⟨ha.1.1.trans hu.1, hu.2.trans (hd.2.trans ht.2)⟩
        (sub_nonneg.mp (hnn u ⟨hu.1,hu.2.trans hd.2⟩))
    rw [intervalIntegral.integral_sub (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _),
      intervalIntegral.integral_const_mul] at hm
    have hx' := hpath a d ha.1.1 hd.1 (hd.2.trans ht.2)
    have hs' := href a d ha.1.1 hd.1 (hd.2.trans ht.2)
    change x a - s a = 0 at hzero
    change x d - s d ≤ _
    linarith only [hx', hs', hm, hzero]
  exact hp.ne' (vanish hL hw hnn he t (right_mem_Icc.mpr ha.1.2))

private theorem displacement {H : ℝ} {y f : ℝ → ℝ} (hy : Continuous y) (hf : Continuous f)
    (hd : ∀ u ∈ Ioo 0 H, HasDerivAt y (f u) u)
    (a d : ℝ) (ha : 0 ≤ a) (had : a ≤ d) (hdH : d ≤ H) :
    y d - y a = ∫ u in a..d, f u := by
  exact (intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le had hy.continuousOn
    (fun u hu => hd u ⟨ha.trans_lt hu.1, hu.2.trans_le hdH⟩) (hf.intervalIntegrable _ _)).symm

theorem exterior_front
    {H T t b K L r : ℝ} {E s z x B R v : ℝ → ℝ} {c : ℝ → ℝ → ℝ}
    (hT : T ∈ Ioc 0 H) (ht : t ∈ Icc 0 H) (hK : 0 ≤ K) (hL : 0 ≤ L)
    (hE : Continuous E) (hn : ∀ u ∈ Icc 0 H, 0 ≤ E u)
    (he : ∀ u ∈ Icc 0 H, E u ≤ K * ∫ q in (0 : ℝ)..u, E q)
    (hc : ∀ u ∈ Icc 0 H, ∀ y ≥ s u, (c u y - v y)^2 ≤ K * E u)
    (hv : Continuous v) (hl : ∀ a d : ℝ, a ≤ d → v d - v a ≤ L * (d - a))
    (hs : Continuous s) (hz : Continuous z) (hx : Continuous x)
    (hcs : Continuous (fun u => c u (s u))) (hcx : Continuous (fun u => c u (x u)))
    (hsd : ∀ u ∈ Ioo 0 H, HasDerivAt s (c u (s u)) u)
    (hzd : ∀ u ∈ Ioo 0 H, HasDerivAt z (v (z u)) u)
    (hp : ∀ u ∈ Ioo 0 H, 0 < v (z u))
    (hstart : s 0 = z 0) (hinit : x 0 ≤ s 0) (href : z T = b)
    (hpath : ∀ a d : ℝ, 0 ≤ a → a ≤ d → d ≤ t →
      x d - x a ≤ ∫ u in a..d, c u (x u))
    (hR : Continuous R) (hr : ∀ u ∈ Icc 0 H, 0 ≤ R u)
    (hstation : ∀ u ∈ Icc 0 H, s u ≤ b → (B u - b)^2 + (R u - r)^2 ≤ K * E u)
    (harrive : B t ≤ x t) :
    (∀ u ∈ Icc 0 H, E u = 0 ∧ s u = z u ∧ ∀ y ≥ s u, c u y = v y) ∧
    (∀ u ∈ Icc 0 t, x u ≤ s u) ∧
    (∀ u ∈ Icc 0 T, B u = b ∧ R u = r) ∧
    T ≤ t ∧ r * T ≤ ∫ u in (0 : ℝ)..t, R u := by
  have ez := vanish hK hE hn he
  have cv (u : ℝ) (hu : u ∈ Icc 0 H) (y : ℝ) (hy : s u ≤ y) : c u y = v y := by
    have h := hc u hu y hy
    rw [ez u hu, mul_zero] at h
    nlinarith
  have ds (u : ℝ) (hu : u ∈ Ioo 0 H) : HasDerivAt s (v (s u)) u := by
    rw [← cv u (Ioo_subset_Icc_self hu) (s u) le_rfl]
    exact hsd u hu
  have is := displacement hs (hv.comp hs) ds
  have iz := displacement hz (hv.comp hz) hzd
  have sz (u : ℝ) (hu : u ∈ Icc 0 H) : s u = z u := by
    apply le_antisymm
    · exact comparePaths hL hs hz (hv.comp hs) (hv.comp hz) hstart.le
        (fun a d ha had hd => (is a d ha had hd).le) iz (fun q _ => hl (z q) (s q)) u hu
    · exact comparePaths hL hz hs (hv.comp hz) (hv.comp hs) hstart.ge
        (fun a d ha had hd => (iz a d ha had hd).le) is (fun q _ => hl (s q) (z q)) u hu
  have xs : ∀ u ∈ Icc 0 t, x u ≤ s u := by
    refine comparePaths hL hx hs hcx hcs hinit hpath ?_ ?_
    · exact fun a d ha had hd => displacement hs hcs hsd a d ha had (hd.trans ht.2)
    · intro u hu hux
      have h : u ∈ Icc 0 H := ⟨hu.1, hu.2.trans ht.2⟩
      rw [cv u h (x u) hux, cv u h (s u) le_rfl]
      exact hl _ _ hux
  have hm : StrictMonoOn z (Icc 0 H) := by
    refine strictMonoOn_of_deriv_pos (convex_Icc _ _) hz.continuousOn ?_
    intro u hu
    rw [interior_Icc] at hu
    rw [(hzd u hu).deriv]
    exact hp u hu
  have hTi : T ∈ Icc 0 H := ⟨hT.1.le, hT.2⟩
  have station (u : ℝ) (hu : u ∈ Icc 0 T) : B u = b ∧ R u = r := by
    have h : u ∈ Icc 0 H := ⟨hu.1,hu.2.trans hT.2⟩
    have hub : s u ≤ b := (sz u h).le.trans ((hm.monotoneOn h hTi hu.2).trans href.le)
    have e := hstation u h hub
    rw [ez u h, mul_zero] at e
    constructor <;> nlinarith [sq_nonneg (B u - b), sq_nonneg (R u - r)]
  have htT : T ≤ t := by
    by_contra! h
    have hb := (station t ⟨ht.1,h.le⟩).1
    have hy := xs t (right_mem_Icc.mpr ht.1)
    rw [sz t ht] at hy
    exact (hm ht hTi h).not_ge (href.le.trans (hb.ge.trans (harrive.trans hy)))
  refine ⟨fun u hu => ⟨ez u hu,sz u hu,cv u hu⟩,xs,station,htT,?_⟩
  have first : (∫ u in (0 : ℝ)..T, R u) = r * T := by
    have heq : EqOn R (fun _ => r) (uIcc 0 T) := by
      rw [uIcc_of_le hT.1.le]
      exact fun u hu => (station u hu).2
    rw [intervalIntegral.integral_congr heq, intervalIntegral.integral_const]
    simp [mul_comm]
  have rest : 0 ≤ ∫ u in T..t, R u := intervalIntegral.integral_nonneg htT
    (fun u hu => hr u ⟨hT.1.le.trans hu.1,hu.2.trans ht.2⟩)
  rw [← intervalIntegral.integral_add_adjacent_intervals (hR.intervalIntegrable 0 T)
    (hR.intervalIntegrable T t), first]
  exact le_add_of_nonneg_right rest

end Front29
