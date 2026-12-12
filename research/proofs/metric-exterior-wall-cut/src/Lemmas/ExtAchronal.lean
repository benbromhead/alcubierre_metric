import Lemmas.ExtTailPhase
import Lemmas.ExtAttach
open MetricExteriorBridge Set Filter Topology MeasureTheory
theorem ExtAchronal {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) (reg : CausalRegularity g U) (T : ℝ) (posT : 0 < T) (slab : ∀ p ∈ K, -T < p.1 ∧ p.1 < T) {n : Space} (hn : ‖n‖ = 1) {a u : ℝ} (least : IsLeast {v | ∃ c, Route g U n a v c} u) {c : ℝ → Event} (hr : Route g U n a u c) (s t : ℝ) : ¬ I g U (c s) (c t) := by

  intro bad
  obtain ⟨l, hl⟩ := eventually_atBot.mp (hr.2.1.eventually (eventually_le_atBot (-T)))
  obtain ⟨r, hr'⟩ := eventually_atTop.mp (hr.2.2.2.2.1.eventually (eventually_ge_atTop T))
  let b := min l s
  let e := max r t
  have before (v : ℝ) (hv : v ≤ b) : (c v).1 ≤ -T := hl v (hv.trans (min_le_left ..))
  have after (v : ℝ) (hv : e ≤ v) : T ≤ (c v).1 := hr' v ((le_max_left ..).trans hv)
  have lo := (ExtTailPhase K met flat hn hr b).1 (fun v hv hk => (not_lt.mpr (before v hv)) (slab _ hk).1)
  have hi := (ExtTailPhase K met flat hn hr e).2 (fun v hv hk => (not_lt.mpr (after v hv)) (slab _ hk).2)
  have ij := reg.pushUp _ _ _ _ ⟨c,b,s,hr.1 _ _ (min_le_right ..),rfl,rfl⟩ bad ⟨c,t,e,hr.1 _ _ (le_max_right ..),rfl,rfl⟩
  let p := fun d : ℝ => ((c e).1, (c e).2 + d • n)
  have hp : Continuous p := continuous_const.prodMk (continuous_const.add (continuous_id.smul continuous_const))
  have h0 : p 0 = c e := by simp [p]
  have nh : ∀ᶠ d in 𝓝 (0 : ℝ), I g U (c b) (p d) := by
    apply hp.continuousAt.eventually
    apply (reg.openI (c b)).mem_nhds
    simpa [h0] using ij
  obtain ⟨d, hd, f, i, j, _, seg, h₁, h₂⟩ := nh.exists_gt
  have hJ : J g U (c b) (p d) := by
    refine ⟨f,i,j,⟨seg.1,seg.2.1,?_⟩,h₁,h₂⟩
    filter_upwards [seg.2.2] with w hw
    obtain ⟨v,hv,hv₁,hv₂⟩ := hw
    exact ⟨v,hv,le_of_lt hv₁,le_of_lt hv₂⟩
  have hnew := ExtAttach K met flat T posT slab hn (before b le_rfl) (y := p d) (after e le_rfl) lo hJ
  have hmin := least.2 hnew
  change u ≤ phase n (p d) at hmin
  simp only [phase, p, inner_add_right, real_inner_smul_right, real_inner_self_eq_norm_sq, hn] at hmin
  unfold phase at hi
  linarith
