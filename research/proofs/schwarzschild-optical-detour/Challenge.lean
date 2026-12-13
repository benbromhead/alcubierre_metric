import Mathlib

open Filter MeasureTheory Set
open scoped InnerProductSpace

namespace ExteriorBypass

noncomputable section

abbrev V := EuclideanSpace ℝ (Fin 3)

def impact (M S : ℝ) := Real.sqrt (M * S)

def leg (M S : ℝ) (e n : V) (t : ℝ) := (S * t) • e + (impact M S * (1 - t)) • n

def velocity (M S : ℝ) (e n : V) := S • e - impact M S • n

def speed (M : ℝ) (x v : V) :=
  let f := 1 - 2 * M / ‖x‖
  Real.sqrt (f * ‖v‖ ^ 2 + (1 - f) * (⟪x, v⟫_ℝ / ‖x‖) ^ 2) / f

def charge (M S : ℝ) (e n : V) (t : ℝ) := speed M (leg M S e n t) (velocity M S e n)

def cost (M S : ℝ) (e n : V) := ∫ t in (0 : ℝ)..1, charge M S e n t

def upper (M S : ℝ) := S + 13 / 2 * M + 3 / 2 * M * (Real.log S - Real.log M)

def LegBound (M S : ℝ) (e n : V) :=
  leg M S e n 0 = impact M S • n ∧ leg M S e n 1 = S • e ∧
  (∀ t ∈ Icc (0 : ℝ) 1,
    HasDerivAt (leg M S e n) (velocity M S e n) t ∧
    ‖leg M S e n t‖ ^ 2 = (S * t) ^ 2 + (impact M S * (1 - t)) ^ 2 ∧
    impact M S / 2 ≤ ‖leg M S e n t‖ ∧
    charge M S e n t ≤ ‖velocity M S e n‖ / (1 - 2 * M / ‖leg M S e n t‖)) ∧
  IntervalIntegrable (charge M S e n) volume 0 1 ∧ cost M S e n ≤ upper M S

theorem escapingTailBypass (M R C : ℝ) (hM : 0 < M) (hR : 2 * M < R) :
    ∀ᶠ S : ℝ in atTop,
      R < S ∧ R < impact M S / 2 ∧
      (∀ r ∈ Icc R S, 1 + 2 * M / r ≤ 1 / (1 - 2 * M / r)) ∧
      2 * upper M S + C < 2 * (∫ r in R..S, 1 + 2 * M / r) ∧
      ∀ e f : V, ‖e‖ = 1 → ‖f‖ = 1 → ∃ n : V, ‖n‖ = 1 ∧
        ⟪e, n⟫_ℝ = 0 ∧ ⟪f, n⟫_ℝ = 0 ∧ LegBound M S e n ∧ LegBound M S f n ∧
        cost M S e n + cost M S f n + C < 2 * (∫ r in R..S, 1 + 2 * M / r) := by sorry

end

end ExteriorBypass
