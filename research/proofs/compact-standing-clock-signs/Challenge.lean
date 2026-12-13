import Mathlib

noncomputable section
namespace Osc30
open Real MeasureTheory

def ω : ℝ := 20 * π
def k : ℝ := √(ω ^ 2 - 20 ^ 2)
def U (r : ℝ) := sin (k * r) / r
def D : ℝ := sin (k * 4) - sin (k * 3)
def I : ℝ := ∫ r in (3:ℝ)..4, U r

theorem oscillation : k ^ 2 + 20 ^ 2 = ω ^ 2 ∧ D < -1 / 2 ∧ D < I ∧
    -1 / 40 < I ∧ I < -1 / 200 ∧ sin (k * (7 / 2)) > 0 ∧
    deriv (deriv (fun r => r * U r)) (7 / 2) / (7 / 2) < 0 ∧
    ∀ n : ℕ, cos (ω * n) = 1 ∧ (∫ t in (0:ℝ)..n, cos (ω * t)) = 0 ∧
      (∫ t in (0:ℝ)..n, (n - t) * cos (ω * t)) = 0 := by
  sorry

end Osc30
