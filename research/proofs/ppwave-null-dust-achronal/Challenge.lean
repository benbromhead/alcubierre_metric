import Mathlib

/-- Achronality kernel for the exact pp-wave `g = -2 du dv + dx² + dy² + H(v,x,y) dv²` with `H ≥ 0`
(a negative null dust when `ΔH > 0`). Let `s ↦ (u, v, x, y)(s)` be a differentiable curve on
`[a, b]` (derivatives `u', v', x', y'`) that is timelike, `g(ċ,ċ) < 0`, and future directed with
respect to the timelike vector field `T = ∂_v + (1 + H) ∂_u`, i.e. `g(ċ,T) = -(u' + v') < 0`.
Then the coordinate `u` is strictly larger at the end than at the start; in particular the curve
does not join two points of the null geodesic `γ = {u = 0, x = y = 0}`. -/
theorem ppwave_no_timelike_shortcut (H : ℝ → ℝ → ℝ → ℝ) (hH : ∀ v x y, 0 ≤ H v x y)
    (u v x y u' v' x' y' : ℝ → ℝ) (a b : ℝ) (hab : a < b)
    (hu : ∀ s ∈ Set.Icc a b, HasDerivAt u (u' s) s)
    (hv : ∀ s ∈ Set.Icc a b, HasDerivAt v (v' s) s)
    (hx : ∀ s ∈ Set.Icc a b, HasDerivAt x (x' s) s)
    (hy : ∀ s ∈ Set.Icc a b, HasDerivAt y (y' s) s)
    (htl : ∀ s ∈ Set.Icc a b,
      -2 * u' s * v' s + x' s ^ 2 + y' s ^ 2 + H (v s) (x s) (y s) * v' s ^ 2 < 0)
    (hfut : ∀ s ∈ Set.Icc a b, 0 < u' s + v' s) :
    u a < u b ∧ ¬ (u a = 0 ∧ u b = 0) := by
  sorry
