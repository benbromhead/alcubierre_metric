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
  sorry

end EndSlope
