import Lemmas.ExtPair
import Lemmas.ExtAttach
open MetricExteriorBridge Set Filter Topology MeasureTheory
theorem ExtMinimum {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) (reg : CausalRegularity g U) (compactK : IsCompact K) (T : ℝ) (posT : 0 < T) (slab : ∀ p ∈ K, -T < p.1 ∧ p.1 < T) {n : Space} (hn : ‖n‖ = 1) {a u₀ : ℝ} (hu₀ : u₀ < a) (hr₀ : ∃ c, Route g U n a u₀ c) : ∃ u, IsLeast {v | ∃ c, Route g U n a v c} u := by

  obtain ⟨R,hR⟩ := compactK.exists_bound_of_continuousOn (f := fun p : Event => p.2) continuous_snd.continuousOn
  let x := fun z : Space × Space => ((-T,z.1) : Event)
  let y := fun z : Space × Space => ((T,z.2) : Event)
  let B := Metric.closedBall (0 : Space) (R+2*T)
  let F := (B ×ˢ B) ∩ {z : Space × Space | a ≤ phase n (x z) ∧ J g U (x z) (y z)}
  have cx : Continuous x := continuous_const.prodMk continuous_fst
  have cy : Continuous y := continuous_const.prodMk continuous_snd
  have cp : Continuous (phase n) := continuous_fst.sub (continuous_const.inner (𝕜 := ℝ) continuous_snd)
  have hF : IsCompact F := by
    apply ((isCompact_closedBall (0 : Space) (R+2*T)).prod (isCompact_closedBall _ _)).inter_right
    exact (isClosed_le continuous_const (cp.comp cx)).inter (reg.closedJ.preimage (cx.prodMk cy))
  have embed {u : ℝ} (hu : u < a) (hr : ∃ c, Route g U n a u c) : ∃ z ∈ F, phase n (y z) ≤ u := by
    obtain ⟨c,hc⟩ := hr
    obtain ⟨⟨p,X⟩,⟨q,Y⟩,hp,hq,hX,hY,hlo,hhi,hj⟩ := ExtPair K met flat compactK T posT slab hn hR hc hu
    dsimp at hp hq; subst p; subst q
    refine ⟨(X,Y), ⟨⟨?_,?_⟩,hlo,hj⟩,hhi⟩
    · simpa [B, Metric.mem_closedBall] using hX
    · simpa [B, Metric.mem_closedBall] using hY
  obtain ⟨w,hw,hw₀⟩ := embed hu₀ hr₀
  obtain ⟨z,hz,hm⟩ := hF.exists_isMinOn ⟨w,hw⟩ (cp.comp cy).continuousOn
  refine ⟨phase n (y z), ExtAttach K met flat T posT slab hn (x := x z) (y := y z) le_rfl le_rfl hz.2.1 hz.2.2, ?_⟩
  intro v hv
  by_cases h : v < a
  · obtain ⟨q,hq,hqv⟩ := embed h hv
    exact (hm hq).trans hqv
  · exact (hm hw).trans (hw₀.trans (hu₀.le.trans (le_of_not_gt h)))
