import Mathlib

/-!
Corner {α = 0, β < 0}, WEC law: symmetric classes g = u⁻²(M₂ × N₂), M₂ of
curvature κ, N₂ of curvature -κ (κ = 1: dS₂ × H²; κ = 0: plane; κ = -1:
AdS₂ × S², i.e. spherical symmetry), task #518 (corner2.md sec. 7).
(1) Lemma 1 for every real κ (same variables as anec-corner-plane clause 1).
(2) Trapping lemma: if φ > 0 on [0,∞) and φ φ' ≤ -c < 0 wherever φ² < ε,
    then φ² ≥ ε on [0,∞).
(3) dS₂-end algebra: with e = φ', d = du(x̂), Lemma 1 (|du|² ≥ 1/(2b) - φ²)
    and backward concavity along both past null directions over affine
    length s, smallness of φ forces e < 0 and φ (-e) ≥ s/(8b).
-/

namespace CornerSym

theorem corner_sym :
    (∀ b u ukk ull ukl uk ul κ : ℝ, 0 < b → 0 < u → ukk ≤ 0 → ull ≤ 0 →
      (∀ s : ℝ, 0 < s → s * ukk + 2 * ukl + ull / s ≤ 2 * κ * u) →
      (∀ s : ℝ, 0 < s → u * (s * ukk - 2 * ukl + ull / s) + 6 * uk * ul - κ * u ^ 2 ≤ -3 / b) →
      0 ≤ ukk * (1 / (2 * b) + 2 * uk * ul - κ * u ^ 2) →
      uk * ul ≤ -1 / (4 * b) + κ * u ^ 2 / 2) ∧
    (∀ (φ φ' : ℝ → ℝ) (ε c : ℝ), 0 < c →
      (∀ x : ℝ, 0 ≤ x → HasDerivAt φ (φ' x) x) →
      (∀ x : ℝ, 0 ≤ x → 0 < φ x) →
      (∀ x : ℝ, 0 ≤ x → φ x ^ 2 < ε → φ x * φ' x ≤ -c) →
      ∀ x : ℝ, 0 ≤ x → ε ≤ φ x ^ 2) ∧
    (∀ b s φ e d : ℝ, 0 < b → 0 < s → 0 < φ →
      1 / (2 * b) - φ ^ 2 ≤ d ^ 2 - e ^ 2 →
      s * (e + d) ≤ φ → s * (e - d) ≤ φ →
      φ ^ 2 * (1 + 1 / s ^ 2) < 1 / (4 * b) →
      e < 0 ∧ s / (8 * b) ≤ φ * (-e)) := by
  sorry

end CornerSym
