import Mathlib

/-!
Corner {α = 0, β < 0}, WEC law, plane-symmetric and H²-symmetric classes
(task #439, corner2.md).  Kernel of Theorem P / Theorem H.

(1) Pointwise lemma.  At a point of a negative-type chart (g = u⁻² g₀, g₀ = η
(κ = 0, plane symmetry) or g₀ = dS₂ × H² (κ = 1)), u depending only on the
2D factor, in a null frame k, l of that factor with g₀(k,l) = -1:
ukk = K(k,k), ull = K(l,l), ukl = K(k,l) (K = g₀-Hessian of u),
uk = du(k), ul = du(l), b = -β > 0.  Hypotheses (for every s > 0):
R_nn ≤ 0 for the null vectors n = t̂ + e (e transverse),
G(t̂,t̂) ≤ -3/b (negative type) in the 2D frames t̂, and NEC along k.
Conclusion: uk * ul ≤ -1/(4b) + κ u²/2.
(2) End lemma: if φ > 0, φ → 0 at 0⁺ and φ φ' ≥ c > 0 on (0,1),
then φ φ'' is not integrable on (0,1).
(3) Algebra combining (1) with concavity along l (ul ≥ -u/δ).
-/

namespace CornerPlane

theorem corner_plane :
    (∀ b u ukk ull ukl uk ul κ : ℝ, 0 < b → 0 < u → 0 ≤ κ → ukk ≤ 0 → ull ≤ 0 →
      (∀ s : ℝ, 0 < s → s * ukk + 2 * ukl + ull / s ≤ 2 * κ * u) →
      (∀ s : ℝ, 0 < s → u * (s * ukk - 2 * ukl + ull / s) + 6 * uk * ul - κ * u ^ 2 ≤ -3 / b) →
      0 ≤ ukk * (1 / (2 * b) + 2 * uk * ul - κ * u ^ 2) →
      uk * ul ≤ -1 / (4 * b) + κ * u ^ 2 / 2) ∧
    (∀ (φ φ' φ'' : ℝ → ℝ) (c : ℝ), 0 < c →
      (∀ x ∈ Set.Ioo (0:ℝ) 1, HasDerivAt φ (φ' x) x) →
      (∀ x ∈ Set.Ioo (0:ℝ) 1, HasDerivAt φ' (φ'' x) x) →
      ContinuousOn φ'' (Set.Ioo 0 1) →
      (∀ x ∈ Set.Ioo (0:ℝ) 1, 0 < φ x) →
      Filter.Tendsto φ (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) →
      (∀ x ∈ Set.Ioo (0:ℝ) 1, c ≤ φ x * φ' x) →
      ¬ MeasureTheory.IntegrableOn (fun x => φ x * φ'' x) (Set.Ioo 0 1)) ∧
    (∀ b δ u x y : ℝ, 0 < b → 0 < δ → 0 < u → x * y ≤ -1 / (8 * b) → -u / δ ≤ y → y < 0 →
      δ / (8 * b) ≤ u * x ∧ δ / (8 * b) - u ^ 2 / δ ≤ u * (x + y)) := by
  sorry

end CornerPlane
