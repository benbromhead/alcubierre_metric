import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
namespace Shadow

abbrev E := Fin 4 → ℝ

def shape (σ R r : ℝ) :=
  (Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R))

def shift (V X : ℝ → ℝ) (σ R : ℝ) (p : E) :=
  V (p 0) * shape σ R (Real.sqrt ((p 1 - X (p 0))^2 + (p 2)^2 + (p 3)^2))

-- Future cone for −dt² + (dx − b dt)² + dy² + dz², including pauses.
def Link (b : E → ℝ) (p q : E) : Prop :=
  ∃ (c : ℝ → E) (a d : ℝ), a ≤ d ∧ c a = p ∧ c d = q ∧
    AbsolutelyContinuousOnInterval c a d ∧
    ∀ᵐ w ∂volume.restrict (Ioc a d), ∃ v : E, HasDerivAt c v w ∧ 0 ≤ v 0 ∧
      (v 1 - b (c w) * v 0)^2 + (v 2)^2 + (v 3)^2 ≤ (v 0)^2

theorem remote_shadow {V X : ℝ → ℝ} {T σ R : ℝ}
    (hT : 0 < T) (hσ : 0 < σ) (hR : 0 < R)
    (hV : ContinuousOn V (Icc 0 T)) (hX : ContinuousOn X (Icc 0 T))
    (hne : ∃ t ∈ Icc 0 T, V t ≠ 0) :
    ∃ s ∈ Ioo (0 : ℝ) 1, ∃ z : ℝ, 0 < z ∧ s^2 + z^2 = 1 ∧
      ∀ᶠ L : ℝ in atTop,
        let p : E := ![0, 0, L, 0]
        let q : E := ![T, 0, L + s*T, z*T]
        Link 0 p q ∧ ¬ Link (shift V X σ R) p q := by
  sorry

end Shadow
end
