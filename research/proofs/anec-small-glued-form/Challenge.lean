import Mathlib

noncomputable section
namespace GluedForm

/-- Constant bookkeeping of the glued quadratic form (small14 sec. 12.2). `p = sqrt P_T`, `x = sqrt V`, `z = sqrt Vs`. -/
theorem glued_form :
    ∀ (a k ε η κ0 m0 d0 N1 G τ g p x z Q : ℝ),
      0 < a → 0 < k → k ≤ 1 / 4 → 0 ≤ ε → 0 ≤ η → 0 ≤ κ0 → 0 ≤ m0 → 0 ≤ d0 → 0 ≤ N1 → 0 ≤ G →
      0 ≤ τ → τ ≤ 1 / 8 → 0 ≤ g → g ≤ k / 4 →
      16 * a * N1 ^ 2 * ε ^ 2 ≤ k → 32 * a * η ^ 2 ≤ 1 → 1568 * a * κ0 ^ 2 ≤ 1 →
      4 * d0 ^ 2 + 16 * a ^ 2 * m0 ^ 2 ≤ k / 4 → 4 * G ^ 2 * κ0 ^ 2 ≤ a * k →
      0 ≤ p → 0 ≤ x → 0 ≤ z →
      p ^ 2 + (2 * k - g) * x ^ 2 + 2 * a * (3 - k) * z ^ 2
        - (2 * a * N1 * ε * x * z + τ * p ^ 2 + d0 * p * x + 2 * a * η * p * z + 14 * a * κ0 * p * z
          + 2 * a * m0 * p * x + G * κ0 * x * z) ≤ Q →
      p ^ 2 / 2 + k / 2 * x ^ 2 + a * z ^ 2 ≤ Q := by
  sorry

end GluedForm
