import Mathlib
open Set Filter Topology
namespace Match29

private lemma down {f : ℝ → ℝ} {a : ℝ} (hz : f 0 = 0)
    (hd : HasDerivWithinAt f a (Ioi 0) 0) (ha : a < 0) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), f t < 0 := by
  have eq : Ioi (0 : ℝ) \ {0} = Ioi 0 := by
    ext x
    simp only [Set.mem_sdiff, mem_Ioi, mem_singleton_iff]
    exact ⟨And.left, fun hx => ⟨hx, hx.ne'⟩⟩
  have hs := hasDerivWithinAt_iff_tendsto_slope.mp hd
  rw [eq] at hs
  filter_upwards [hs.eventually (eventually_lt_nhds ha), self_mem_nhdsWithin] with t ht hp
  rwa [slope_def_field, sub_zero, hz, sub_zero, div_lt_iff₀ (show 0 < t from hp), zero_mul] at ht

private lemma attain {M : ℝ → ℝ} {a h : ℝ} (hh : 0 < h) (hc : ContinuousOn M (Icc 0 h))
    (hz : M 0 = 0) (hd : HasDerivWithinAt M a (Ioi 0) 0) (ha : 0 < a)
    {P : ℝ → Prop} (hp : ∀ᶠ t in 𝓝[>] (0 : ℝ), P t) :
    ∀ᶠ m in 𝓝[>] (0 : ℝ), ∃ t ∈ Ioo 0 h, M t = m ∧ P t := by
  have hm : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < M t := by
    simpa using down (by simp [hz] : (-M) 0 = 0) hd.neg (neg_lt_zero.mpr ha)
  obtain ⟨u, hu, hsub⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp hp
  have right : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < t := self_mem_nhdsWithin
  obtain ⟨b,hb,hbu,hbh,hmb⟩ := (right.and
    (((eventually_lt_nhds (show 0 < u from hu)).filter_mono nhdsWithin_le_nhds).and
    (((eventually_lt_nhds hh).filter_mono nhdsWithin_le_nhds).and hm))).exists
  have hb' : 0 < b := hb
  filter_upwards [self_mem_nhdsWithin, (eventually_lt_nhds hmb).filter_mono nhdsWithin_le_nhds] with m hm0 hmb'
  obtain ⟨t,ht,he⟩ := intermediate_value_Icc hb'.le (hc.mono (Icc_subset_Icc_right hbh.le))
    (show m ∈ Icc (M 0) (M b) from ⟨hz.symm ▸ (show 0 < m from hm0).le, hmb'.le⟩)
  have ht' : 0 < t := ht.1.lt_of_ne (by rintro rfl; exact (show 0 < m from hm0).ne (hz.symm.trans he))
  exact ⟨t, ⟨ht', ht.2.trans_lt hbh⟩, he, hsub ⟨ht', ht.2.trans_lt hbu⟩⟩

theorem equal_mass (A B Q S : ℝ → ℝ) (D : Fin 4 → ℝ → ℝ)
    (a b q s h : ℝ) (d : Fin 4 → ℝ) (hh : 0 < h)
    (ca : ContinuousOn A (Icc 0 h)) (cb : ContinuousOn B (Icc 0 h))
    (az : A 0 = 0) (bz : B 0 = 0) (qz : Q 0 = 0) (sz : S 0 = 0) (dz : ∀ i, D i 0 = 0)
    (da : HasDerivWithinAt A a (Ioi 0) 0) (db : HasDerivWithinAt B b (Ioi 0) 0)
    (dq : HasDerivWithinAt Q q (Ioi 0) 0) (ds : HasDerivWithinAt S s (Ioi 0) 0)
    (dd : ∀ i, HasDerivWithinAt (D i) (d i) (Ioi 0) 0)
    (ha : 0 < a) (hb : 0 < b) (hq : q < 0) (hs : 0 < s) (hd : ∀ i, d i < 0) :
    (∃ k > (0 : ℝ), ∀ i, d i + k * a < 0) ∧
    ∀ k > (0 : ℝ), (∀ i, d i + k * a < 0) →
      ∀ᶠ m in 𝓝[>] (0 : ℝ), ∃ t ∈ Ioo 0 h, ∃ u ∈ Ioo 0 h,
        A t = m ∧ B u = m ∧ Q t < 0 ∧ 0 < S u ∧ ∀ i, D i t + k * m < 0 := by
  constructor
  · have hk : ∀ᶠ k in 𝓝[>] (0 : ℝ), ∀ i, d i + k * a < 0 := by
      refine eventually_all.mpr fun i => ?_
      exact ((show ContinuousAt (fun k => d i + k * a) (0 : ℝ) by fun_prop).eventually
        (eventually_lt_nhds (by simpa using hd i))).filter_mono nhdsWithin_le_nhds
    have right : ∀ᶠ k in 𝓝[>] (0 : ℝ), 0 < k := self_mem_nhdsWithin
    exact (right.and hk).exists
  intro k _ hk
  have hd' : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ i, D i t + k * A t < 0 := by
    refine eventually_all.mpr fun i => ?_
    exact down (by simp [dz, az]) ((dd i).add (da.const_mul k)) (hk i)
  have hs' : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < S t := by
    simpa using down (by simp [sz] : (-S) 0 = 0) ds.neg (neg_lt_zero.mpr hs)
  filter_upwards [attain hh ca az da ha ((down qz dq hq).and hd'), attain hh cb bz db hb hs'] with m ma mb
  obtain ⟨t,ht,ea,hqt,hdt⟩ := ma
  obtain ⟨u,hu,eb,hsu⟩ := mb
  exact ⟨t,ht,u,hu,ea,eb,hqt,hsu,ea ▸ hdt⟩

end Match29
