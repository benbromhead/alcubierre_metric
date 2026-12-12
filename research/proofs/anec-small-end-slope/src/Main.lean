import Mathlib

namespace EndSlope

/-- Slope lemma for fast-growth slice ends (small12 sec. 6). If the end coefficient `a(u)` of `psi ~ a(u)|x|^theta`
satisfies `a'' >= -k a'^2` with `k >= 0` (the leading order of `M_uu >= 0`), then `a` does not drop below `a 0` on one
of the two half-lines `u >= 0` or `u <= 0`. -/
theorem end_slope :
    ∀ (k : ℝ) (a a1 a2 : ℝ → ℝ), 0 ≤ k →
      (∀ u, HasDerivAt a (a1 u) u) → (∀ u, HasDerivAt a1 (a2 u) u) →
      (∀ u, -k * a1 u ^ 2 ≤ a2 u) →
      (∀ u, 0 ≤ u → a 0 ≤ a u) ∨ (∀ u, u ≤ 0 → a 0 ≤ a u) := by
  intro k a a1 a2 hk ha ha1 hineq
  set K : ℝ := k + 1 with hK
  have hKpos : 0 < K := by rw [hK]; linarith
  -- b = exp(K a), b1 = K a1 exp(K a), b1' = K exp(K a) (a2 + K a1^2) >= 0
  have hb : ∀ u, HasDerivAt (fun u => Real.exp (K * a u)) (K * a1 u * Real.exp (K * a u)) u := by
    intro u
    have := ((ha u).const_mul K).exp
    convert this using 1; ring
  have hb1 : ∀ u, HasDerivAt (fun u => K * a1 u * Real.exp (K * a u))
      (K * Real.exp (K * a u) * (a2 u + K * a1 u ^ 2)) u := by
    intro u
    have := ((ha1 u).const_mul K).mul (hb u)
    convert this using 1; ring
  have hb1nn : ∀ u, 0 ≤ K * Real.exp (K * a u) * (a2 u + K * a1 u ^ 2) := by
    intro u
    have h1 := hineq u
    have h2 : 0 ≤ a2 u + K * a1 u ^ 2 := by
      have : k * a1 u ^ 2 ≤ K * a1 u ^ 2 := by
        apply mul_le_mul_of_nonneg_right _ (sq_nonneg _); rw [hK]; linarith
      linarith
    positivity
  have hmono1 : Monotone (fun u => K * a1 u * Real.exp (K * a u)) :=
    monotone_of_hasDerivAt_nonneg hb1 hb1nn
  have hexp_mono : ∀ u v, Real.exp (K * a u) ≤ Real.exp (K * a v) → a u ≤ a v := by
    intro u v h
    have := Real.exp_le_exp.mp h
    exact le_of_mul_le_mul_left this hKpos
  rcases le_or_gt 0 (K * a1 0 * Real.exp (K * a 0)) with h0 | h0
  · left
    intro u hu
    have hmon : MonotoneOn (fun u => Real.exp (K * a u)) (Set.Ici 0) := by
      apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici 0)
        (fun x _ => (hb x).continuousAt.continuousWithinAt)
        (fun x _ => (hb x).hasDerivWithinAt)
      intro x hx
      have hx' : 0 ≤ x := Set.mem_Ici.mp (interior_subset hx)
      exact le_trans h0 (hmono1 hx')
    exact hexp_mono 0 u (hmon (Set.mem_Ici.mpr (le_refl 0)) (Set.mem_Ici.mpr hu) hu)
  · right
    intro u hu
    have hanti : AntitoneOn (fun u => Real.exp (K * a u)) (Set.Iic 0) := by
      apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Iic 0)
        (fun x _ => (hb x).continuousAt.continuousWithinAt)
        (fun x _ => (hb x).hasDerivWithinAt)
      intro x hx
      have hx' : x ≤ 0 := Set.mem_Iic.mp (interior_subset hx)
      exact le_trans (hmono1 hx') h0.le
    exact hexp_mono 0 u (hanti (Set.mem_Iic.mpr hu) (Set.mem_Iic.mpr (le_refl 0)) hu)

end EndSlope
