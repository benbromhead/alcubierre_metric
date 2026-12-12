import Lemmas.WPLinear
import Lemmas.WPNormalize

open WeakPackets
namespace WeakPackets

theorem compact_profile_control (K S : Set Event) (hK : IsCompact K) (hne : K.Nonempty)
    (hS : IsOpen S) (hs : S.Nonempty) (hb : S ⊆ band)
    (F : Event → ℝ) (hf : ContinuousOn F K) (ε : ℝ) (hε : 0 < ε) :
    ∃ ψ : Packet, Admissible ψ S ∧ ∃ a₀ > 0, ∀ a : ℝ, 0 < a → a < a₀ →
      ∀ x ∈ K, |rho ψ a x - a * F x| < a * ε := by
  obtain ⟨ψ, hr, he⟩ := wpLinear K S hK hS hs hb F hf ε hε
  exact ⟨ψ, wpNormalize K S hK ψ hr F hf ε he⟩

end WeakPackets
