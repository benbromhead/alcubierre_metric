import Mathlib

noncomputable section
namespace Opt29
open Real MeasureTheory

def E (m r : ℝ) := exp (-m * (r - 1))
def U (r : ℝ) := (1 - 100 * E 20 r + 130 * E 200 r) / r
def I : ℝ := ∫ r in (1:ℝ)..2, U r
def H : ℝ := ∫ r in (1:ℝ)..2, 1 / r

theorem exterior : I < 0 ∧ I - U 1 < 0 ∧ I - U 2 < 0 ∧
    2 * H + 2 * U 2 - U 1 - I < 0 ∧
    deriv (deriv (fun r => r * U r)) (3 / 2) / (3 / 2) < 0 := by
  sorry

end Opt29
