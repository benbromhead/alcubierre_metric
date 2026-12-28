import Mathlib

noncomputable section
namespace EchoBudget32
open Real

def within (K M F : ℝ) : Prop :=
  ∃ (n : ℕ) (w x : Fin n → ℝ), (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1 ∧
    (∀ i, 0 ≤ x i ∧ x i ≤ K) ∧ ∑ i, w i * x i ≤ M ∧
    (∑ i, w i * cos (x i))^2 + (∑ i, w i * sin (x i))^2 ≤ F

def pair (K M F : ℝ) : Prop :=
  ∃ p t : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ 0 ≤ t ∧ t ≤ K ∧ p*t ≤ M ∧
    1 - 2*p*(1-p)*(1-cos t) ≤ F

theorem echo_frontier (K M F : ℝ) : within K M F ↔ pair K M F := by
  sorry

end EchoBudget32
