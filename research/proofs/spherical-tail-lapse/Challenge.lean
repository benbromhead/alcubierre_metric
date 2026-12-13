import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic

open Set

namespace Lapse27

structure Scale (M h c K ε a b : ℝ) : Prop where
  mass : 0 < M
  box : 0 < h
  anomaly : 0 ≤ c
  density : 0 < K
  radius : 0 < a
  interval : a < b
  enclosed : 3 * M ≤ 2 * K * a ^ 3
  cutoff : M ^ 2 < 8 * h * ε / 3
  epsilon : 0 < ε
  curvature : ε ≤ 1 / 16
  densityBox : h * K ≤ 1 / 16
  densityAnomaly : c * K ≤ 1 / 16

structure Tail (M c K ε a b : ℝ) (N v B σ V : ℝ → ℝ) : Prop where
  anchor : a * (v a) ^ 2 = a - 2 * M
  matched : N b = v b
  vacuum : σ b = 0
  bounds : ∀ r ∈ Icc a b, 0 < N r ∧ 0 < v r ∧ v r ≤ 1 ∧
    1 - 4 * c * K / 3 ≤ B r ∧ |σ r| ≤ ε / 2 ∧
    0 ≤ V r ∧ a ^ 3 * V r ≤ 16 * c * M
  slopes : ∀ r ∈ Icc a b, ∃ n' v' b' s' w' : ℝ,
    HasDerivAt N n' r ∧ HasDerivAt v v' r ∧ HasDerivAt B b' r ∧
    HasDerivAt σ s' r ∧ HasDerivAt V w' r ∧ 0 ≤ v' ∧
    B r * n' - N r * s' ≤ v' ∧ |b'| ≤ -w'

theorem tail_lapse_lower_bound (M h c K ε a b : ℝ) (N v B σ V : ℝ → ℝ)
    (scale : Scale M h c K ε a b) (tail : Tail M c K ε a b N v B σ V) :
    2 / 3 < N a := by
  sorry

end Lapse27
