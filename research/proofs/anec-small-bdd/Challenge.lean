import Mathlib

open Real

noncomputable section
namespace CutoffLiouville

/-- Cut-off energy kernel: a monotone non-negative `W` with linear growth and
`W L ≤ a / L + b * √(W (2L) / L)` for all `L > 0` vanishes on `(0, ∞)`. -/
theorem cutoff_liouville (W : ℝ → ℝ) (a b C : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hmono : ∀ L L' : ℝ, 0 < L → L ≤ L' → W L ≤ W L')
    (hnn : ∀ L : ℝ, 0 < L → 0 ≤ W L)
    (hlin : ∀ L : ℝ, 0 < L → W L ≤ C * L)
    (hrec : ∀ L : ℝ, 0 < L → W L ≤ a / L + b * Real.sqrt (W (2 * L) / L)) :
    ∀ L : ℝ, 0 < L → W L = 0 := by
  sorry

end CutoffLiouville
