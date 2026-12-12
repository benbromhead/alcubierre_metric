import Lemmas.ExtContacts
import Lemmas.ExtCrossings
import Lemmas.ExtSplice
import Lemmas.ExtBypass
import Lemmas.ExtMinimum
import Lemmas.ExtAchronal
open Set Filter Topology MeasureTheory
namespace MetricExteriorBridge
theorem compact_flat_metric_exterior_bridge
    (g : Tensor) (U : Event → Event) (metric : Lorentz g U) (reg : CausalRegularity g U)
    (K : Set Event) (compactK : IsCompact K) (T : ℝ) (posT : 0 < T)
    (slab : ∀ p ∈ K, -T < p.1 ∧ p.1 < T)
    (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) :
    Contacts g U K ∧ Crossings g U K T ∧
    ∀ (emit recv : Event) (n : Space) (L : ℝ), ‖n‖ = 1 → 0 < L →
      recv.2 = emit.2 + L • n →
      (∀ t : ℝ, (t,emit.2) ∉ K ∧ (t,recv.2) ∉ K) →
      (∀ t ≤ emit.1, ray n emit t ∉ K) → (∀ t ≥ recv.1, ray n recv t ∉ K) →
      J g U emit recv → recv.1 < emit.1 + L →
      let a := phase n emit
      let δ := emit.1 + L - recv.1
      let reaches := fun u => ∃ c, Route g U n a u c
      let bypasses := fun u => ∃ c, Route g U n a u c ∧ ∀ r, c r ∉ K
      0 < δ ∧ reaches (a - δ) ∧ IsLeast {v | bypasses v} a ∧
        ∃ u : ℝ, IsLeast {v | reaches v} u ∧ δ ≤ a - u ∧
          ∀ c, Route g U n a u c → ∀ s t, ¬ I g U (c s) (c t) := by
  refine ⟨ExtContacts K metric flat compactK, ExtCrossings K metric flat T posT slab, ?_⟩
  intro emit recv n L hn hL hsep hworld hin hout hj hfast
  dsimp only
  have hp : phase n recv = phase n emit - (emit.1 + L - recv.1) := by
    simp only [phase, hsep, inner_add_right, real_inner_smul_right, real_inner_self_eq_norm_sq, hn]
    ring
  have hfin := ExtSplice K metric flat hn hj hin hout
  rw [hp] at hfin
  have hdelta : 0 < emit.1 + L - recv.1 := by linarith
  obtain ⟨u, hu⟩ := ExtMinimum K metric flat reg compactK T posT slab hn (sub_lt_self _ hdelta) hfin
  refine ⟨hdelta, hfin, ExtBypass K metric flat compactK hn _, u, hu, ?_, ?_⟩
  · have := hu.2 hfin
    linarith
  · exact fun c hr s t => ExtAchronal K metric flat reg T posT slab hn hu hr s t

end MetricExteriorBridge
