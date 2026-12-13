import Mathlib

noncomputable section
namespace Collar30
open Real MeasureTheory Filter Topology

def E (m r : ℝ) := exp (-m * (r - 3))
def U (r : ℝ) := (-100 * E 20 r + 130 * E 200 r) / r
def I : ℝ := ∫ r in (3:ℝ)..4, U r
def D : ℝ := 4 * U 4 - 3 * U 3
def K : ℝ := deriv (deriv (fun r => r * U r)) (7 / 2) / (7 / 2)

def Jet (f : ℝ → ℝ) (a b : ℝ) : Prop := f 0 = a ∧
  Tendsto (fun e => (f e - a) / e) (𝓝[>] (0 : ℝ)) (𝓝 b)

theorem collar : I < 0 ∧ I - U 3 < 0 ∧ I - U 4 < 0 ∧ D - I < 0 ∧ K < 0 ∧
    ∀ (s : ℝ), s ≠ 0 → ∀ P A B T₃ T₄ R : ℝ → ℝ,
      Jet P 1 (s * (D - I)) → Jet A 1 (s * (D - U 3)) → Jet B 1 (s * (D - U 4)) →
      Jet T₃ 1 (s * D) → Jet T₄ 1 (s * D) → Jet R 0 (s * K) →
      ∀ᶠ e in 𝓝[>] (0 : ℝ), s * A e < s * P e ∧ s * B e < s * P e ∧
        s * T₃ e < s * P e ∧ s * T₄ e < s * P e ∧ s * P e < s ∧ s * R e < 0 := by
  sorry

end Collar30
