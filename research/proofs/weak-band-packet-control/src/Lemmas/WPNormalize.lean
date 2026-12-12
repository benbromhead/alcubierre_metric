import Lemmas.WPRegular

open Filter Set Topology MeasureTheory WeakPackets
open scoped RealInnerProductSpace ContDiff ComplexConjugate
noncomputable section

private theorem compact_amplitude {X : Type*} [TopologicalSpace X] [CompactSpace X] (D C F : X → ℝ)
    (hD : Continuous D) (hC : Continuous C) (hF : Continuous F) (ε N : ℝ)
    (h : ∀ x, |(-C x / Real.sqrt 2) / (2 * Real.pi)^3 - F x| < ε) :
    ∃ a₀ > (0:ℝ), ∀ a : ℝ, 0 < a → a < a₀ → ∀ x, |(a^2 * D x - a / Real.sqrt 2 * C x) / ((2 * Real.pi)^3 * (1 + a^2 * N)) - a * F x| < a * ε := by
  let g : ℝ × X → ℝ := fun z => (z.1 * D z.2 - C z.2 / Real.sqrt 2) / ((2 * Real.pi)^3 * (1 + z.1^2 * N))
  have hloc : ∀ x ∈ (Set.univ : Set X), ∀ᶠ z in 𝓝 ((0:ℝ),x), |g z - F z.2| < ε := by
    intro x _
    have hcont : ContinuousAt (fun z : ℝ × X => |g z - F z.2|) ((0:ℝ), x) := by
      apply ContinuousAt.abs
      apply ContinuousAt.sub _ (hF.comp continuous_snd).continuousAt
      unfold g
      apply ContinuousAt.div
      · fun_prop
      · fun_prop
      · simp [Real.pi_ne_zero]
    apply hcont.eventually (gt_mem_nhds _)
    simpa [g,neg_div] using h x
  have huni : ∀ᶠ a in 𝓝 (0 : ℝ), ∀ x ∈ (Set.univ : Set X), |g (a,x) - F x| < ε := by
    apply isCompact_univ.eventually_forall_of_forall_eventually
    exact hloc
  obtain ⟨δ,hδ,had⟩ := Metric.eventually_nhds_iff.mp huni
  refine ⟨δ,hδ,?_⟩
  intro a ha hadelta x
  have hx := had (y := a) (by simpa [Real.dist_eq,abs_of_pos ha] using hadelta) x (Set.mem_univ x)
  convert mul_lt_mul_of_pos_left hx ha using 1
  rw [← abs_of_pos ha, ← abs_mul, abs_of_pos ha]
  congr 1
  unfold g
  dsimp
  ring

theorem wpNormalize (K S : Set Event) (hK : IsCompact K) (ψ : Packet) (hr : Regular ψ S)
    (F : Event → ℝ) (hf : ContinuousOn F K) (ε : ℝ)
    (he : ∀ x ∈ K, |(-(∫ z, cross ψ x z).re / Real.sqrt 2) / (2 * Real.pi)^3 - F x| < ε) :
    Admissible ψ S ∧ ∃ a₀ > 0, ∀ a : ℝ, 0 < a → a < a₀ →
      ∀ x ∈ K, |rho ψ a x - a * F x| < a * ε := by
  obtain ⟨hadm, hc, hd⟩ := wpRegular S ψ hr
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  obtain ⟨δ, hδ, hb⟩ := compact_amplitude
    (fun x : K => (∫ z, diagonal ψ x.val z).re)
    (fun x : K => (∫ z, cross ψ x.val z).re) (fun x : K => F x.val)
    (Complex.continuous_re.comp (hd.comp continuous_subtype_val))
    (Complex.continuous_re.comp (hc.comp continuous_subtype_val))
    (continuousOn_iff_continuous_domRestrict.mp hf) ε (normSq ψ) (fun x => he x.val x.property)
  exact ⟨hadm, δ, hδ, fun a ha haδ x hx => hb a ha haδ ⟨x, hx⟩⟩

end
