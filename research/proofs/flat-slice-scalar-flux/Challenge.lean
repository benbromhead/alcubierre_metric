import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic

namespace Flux30
open Filter MeasureTheory Set Topology

theorem vanishing (b B : ℝ → ℝ) (E : ℝ)
    (hd : ∀ᶠ r in atTop, HasDerivAt b (B r) r)
    (hb : Tendsto b atTop (𝓝 0))
    (hm : IntegrableOn (fun r => r^2 * b r^2) (Ioi 1))
    (hf : Tendsto (fun r => r^2 * B r) atTop (𝓝 (-2*E))) :
    E = 0 ∧ Tendsto (fun r => r * b r) atTop (𝓝 0) := by
  sorry

end Flux30
