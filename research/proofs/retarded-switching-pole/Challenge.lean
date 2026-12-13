import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.Linear
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

open Filter Set Topology

theorem compact_launch_pole_endpoint
    (D : ℂ × ℂ → ℂ) (hD : AnalyticOnNhd ℂ D univ)
    (z : ℂ) (hz : z ≠ 0) (p : ℝ → ℂ) (x₀ : ℝ) (hp : ContinuousAt p x₀)
    (hband : ∀ᶠ x in 𝓝 x₀, p x ^ 2 + (x : ℂ) ^ 2 = z ∧ D (p x, (x : ℂ)) = 0) :
    (∀ a b : ℂ, a ^ 2 + b ^ 2 = z → D (a, b) = 0) ∧
    (∀ r : ℂ, r ^ 2 = z → D (0, r) = 0) := by
  sorry
