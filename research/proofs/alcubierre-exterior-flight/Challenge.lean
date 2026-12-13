import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped ContDiff
namespace Plane

abbrev E := Fin 4 → ℝ
abbrev P := Fin 2 → ℝ
abbrev Shift := E → P

def pt (t : ℝ) (u : P) (z : ℝ) : E := ![t, u 0, u 1, z]
def g (b : Shift) (p v w : E) : ℝ :=
  -(v 0 * w 0) + (v 1 - b p 0 * v 0) * (w 1 - b p 0 * w 0) +
  (v 2 - b p 1 * v 0) * (w 2 - b p 1 * w 0) + v 3 * w 3

def normal (b : Shift) (p : E) : E := pt 1 (b p) 0

end Plane

namespace Lens
open Plane

def stationary (p : E) (t : ℝ) : E := ![t,p 1,p 2,p 3]

def ExteriorClock (b : Shift) (p : E) : Prop :=
  stationary p (p 0) = p ∧ ∀ t, stationary p t ∉ tsupport b ∧
    HasDerivAt (stationary p) ![1,0,0,0] t ∧
    g b (stationary p t) ![1,0,0,0] ![1,0,0,0] = -1

theorem spacelike_flights (b : Shift) (hb : ContDiff ℝ ∞ b)
    (hc : HasCompactSupport b) (hne : b ≠ 0) :
    (∀ a c : ℝ, a < c → (∀ p, b p ≠ 0 → p 0 ∈ Ioo a c) →
      ∃ γ : ℝ → E, ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧
        (∀ t, HasDerivAt γ (deriv γ t) t ∧ deriv γ t 0 = 1 ∧
          g b (γ t) (deriv γ t) (deriv γ t) = 0 ∧
          g b (γ t) (deriv γ t) (normal b (γ t)) < 0) ∧
        b (γ a) = 0 ∧ b (γ c) = 0 ∧
        0 < g 0 (γ a) (γ c - γ a) (γ c - γ a) ∧
        (c-a)^2 < (γ c 1 - γ a 1)^2 + (γ c 2 - γ a 2)^2 + (γ c 3 - γ a 3)^2) ∧
    ∀ R : ℝ, ∃ (a c : ℝ) (γ : ℝ → E), a < c ∧ ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧
      (∀ t ∈ Icc a c, HasDerivAt γ (deriv γ t) t ∧ deriv γ t 0 = 1 ∧
        g b (γ t) (deriv γ t) (deriv γ t) < 0 ∧
        g b (γ t) (deriv γ t) (normal b (γ t)) < 0) ∧
      (∀ q ∈ tsupport b, q 0 ∈ Ioo a c ∧ q 3 ∈ Ioo (γ a 3) (γ c 3)) ∧
      γ a 3 < -R ∧ R < γ c 3 ∧ ExteriorClock b (γ a) ∧ ExteriorClock b (γ c) ∧
      0 < g 0 (γ a) (γ c - γ a) (γ c - γ a) ∧
      (c-a)^2 < (γ c 1 - γ a 1)^2 + (γ c 2 - γ a 2)^2 + (γ c 3 - γ a 3)^2 := by
  sorry

end Lens
end
