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
  have hpos : ∀ s ∈ Set.Icc a b, 0 < u' s := by
    intro s hs
    have h1 := htl s hs
    have h2 := hfut s hs
    have h3 : 0 ≤ H (v s) (x s) (y s) * v' s ^ 2 := mul_nonneg (hH _ _ _) (sq_nonneg _)
    have h4 : 0 < u' s * v' s := by nlinarith [sq_nonneg (x' s), sq_nonneg (y' s)]
    by_contra hneg
    have hu0 : u' s ≤ 0 := not_lt.mp hneg
    have hv0 : v' s < 0 := by
      by_contra hv1
      have hv2 : 0 ≤ v' s := not_lt.mp hv1
      nlinarith [mul_nonneg (neg_nonneg.mpr hu0) hv2]
    linarith
  have hcont : ContinuousOn u (Set.Icc a b) := fun s hs => (hu s hs).continuousAt.continuousWithinAt
  have hmono : StrictMonoOn u (Set.Icc a b) := by
    refine strictMonoOn_of_deriv_pos (convex_Icc a b) hcont (fun s hs => ?_)
    have hs' : s ∈ Set.Icc a b := interior_subset hs
    rw [(hu s hs').deriv]
    exact hpos s hs'
  have hlt : u a < u b := hmono (Set.left_mem_Icc.mpr hab.le) (Set.right_mem_Icc.mpr hab.le) hab
  exact ⟨hlt, fun h => by rw [h.1, h.2] at hlt; exact lt_irrefl _ hlt⟩
