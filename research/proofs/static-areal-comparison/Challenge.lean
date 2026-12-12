import Mathlib

/-- Quasiglobal static spherical data on [0,S]. v=r', a=v', J=r⁴W', j=J'.
The inverse optical coordinate X and W=N²/r² are only used off center. -/
structure ArealData (S R M : ℝ) (r v a X W J j : ℝ → ℝ) : Prop where
  hS : 0 < S
  hM : 0 < M
  outside : 2 * M < R
  center : r 0 = 0
  fluxCenter : J 0 = 0
  radius : r S = R
  slope : v S = 1
  anchor : X S = 1 / R
  potential : W S = 1 / R ^ 2 - 2 * M / R ^ 3
  dr : ∀ s ∈ Set.Icc 0 S, HasDerivAt r (v s) s
  dv : ∀ s ∈ Set.Icc 0 S, HasDerivAt v (a s) s
  dJ : ∀ s ∈ Set.Icc 0 S, HasDerivAt J (j s) s
  dX : ∀ s ∈ Set.Ioc 0 S, HasDerivAt X (-1 / r s ^ 2) s
  dW : ∀ s ∈ Set.Ioc 0 S, HasDerivAt W (J s / r s ^ 4) s

theorem staticArealComparison (S R M : ℝ) (r v a X W J j : ℝ → ℝ)
    (h : ArealData S R M r v a X W J j)
    (radial : ∀ s ∈ Set.Ioo 0 S, a s ≤ 0)
    (angular : ∀ s ∈ Set.Ioo 0 S, -2 ≤ j s)
    (flux : J S = -2 * R + 6 * M) :
    (∀ s ∈ Set.Icc 0 S, 1 ≤ v s ∧ s * v s ≤ r s ∧ 0 ≤ J s + 2 * s) ∧
    AntitoneOn (fun s => X s - (r s * v s)⁻¹) (Set.Ioc 0 S) ∧
    MonotoneOn (fun s => W s - X s ^ 2) (Set.Ioc 0 S) ∧
    (∀ s ∈ Set.Ioc 0 S, 1 ≤ X s * r s * v s ∧
      W s ≤ X s ^ 2 - 2 * M / R ^ 3 ∧
      (s < S → W s < X s ^ 2 - 2 * M / R ^ 3)) := by sorry
