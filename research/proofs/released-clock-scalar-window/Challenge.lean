import Mathlib

noncomputable section
namespace Free30
open Real MeasureTheory

def E (m r : ℝ) := exp (-m * (r - 3))
def F (q r : ℝ) := -100 * E 20 r + (130 + q) * E 200 r - q * E 400 r
def U (q r : ℝ) := F q r / r
def I (q : ℝ) := ∫ r in (3:ℝ)..4, U q r
def P (q : ℝ) := 4 * U q 4 - 3 * U q 3 - I q
def A (q : ℝ) := I q - U q 3 + deriv (U q) 4 / 2 - deriv (U q) 3
def B (q : ℝ) := I q - U q 4 + deriv (U q) 4 - deriv (U q) 3 / 2
def Q : ℝ := 120 + 1 / 20

theorem released : deriv (U Q) 3 = 0 ∧ 0 < deriv (U Q) 4 ∧ deriv (U Q) 4 < 1 / 100 ∧
    P Q < 0 ∧ A Q < 0 ∧ B Q < 0 ∧
    deriv (U 0) 3 < -8000 ∧ 0 < deriv (U 0) 4 ∧ P 0 < 0 ∧
    0 < A 0 + P 0 ∧ 0 < B 0 + P 0 ∧
    ∀ q ∈ Set.Icc (0:ℝ) 121, I q < 0 ∧ I q - U q 3 < 0 ∧ I q - U q 4 < 0 ∧
      P q < 0 ∧ (Q ≤ q → A q < 0 ∧ B q < 0) := by
  sorry

end Free30
