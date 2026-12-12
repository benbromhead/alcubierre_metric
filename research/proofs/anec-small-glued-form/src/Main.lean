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
  intro a k ε η κ0 m0 d0 N1 G τ g p x z Q ha hk hk4 hε hη hκ hm hd hN hG hτ0 hτ hg0 hg c1 c2 c3 c4 c5
    hp hx hz hQ
  -- (1) 2 a N1 eps x z <= k/8 x^2 + a/2 z^2
  have e1 : 2 * a * N1 * ε * x * z ≤ k / 8 * x ^ 2 + a / 2 * z ^ 2 := by
    have h0 : 0 ≤ (k * x - 8 * a * N1 * ε * z) ^ 2 + 4 * a * z ^ 2 * (k - 16 * a * N1 ^ 2 * ε ^ 2) := by
      have : 0 ≤ 4 * a * z ^ 2 * (k - 16 * a * N1 ^ 2 * ε ^ 2) :=
        mul_nonneg (by positivity) (by linarith)
      positivity
    have e : (k * x - 8 * a * N1 * ε * z) ^ 2 + 4 * a * z ^ 2 * (k - 16 * a * N1 ^ 2 * ε ^ 2)
        = 8 * k * (k / 8 * x ^ 2 + a / 2 * z ^ 2 - 2 * a * N1 * ε * x * z) := by ring
    rw [e] at h0
    have := nonneg_of_mul_nonneg_right h0 (by positivity : (0:ℝ) < 8 * k)
    linarith
  -- (2) d0 p x <= p^2/16 + 4 d0^2 x^2
  have e2 : d0 * p * x ≤ p ^ 2 / 16 + 4 * d0 ^ 2 * x ^ 2 := by
    have := sq_nonneg (p / 4 - 2 * d0 * x)
    have e : (p / 4 - 2 * d0 * x) ^ 2 = p ^ 2 / 16 + 4 * d0 ^ 2 * x ^ 2 - d0 * p * x := by ring
    linarith
  -- (3) 2 a eta p z <= p^2/16 + a/2 z^2
  have e3 : 2 * a * η * p * z ≤ p ^ 2 / 16 + a / 2 * z ^ 2 := by
    have h1 := sq_nonneg (p - 16 * a * η * z)
    have h2 : 0 ≤ 8 * a * z ^ 2 * (1 - 32 * a * η ^ 2) := mul_nonneg (by positivity) (by linarith)
    have e : (p - 16 * a * η * z) ^ 2 + 8 * a * z ^ 2 * (1 - 32 * a * η ^ 2)
        = 16 * (p ^ 2 / 16 + a / 2 * z ^ 2 - 2 * a * η * p * z) := by ring
    linarith
  -- (4) 14 a kappa0 p z <= p^2/16 + a/2 z^2
  have e4 : 14 * a * κ0 * p * z ≤ p ^ 2 / 16 + a / 2 * z ^ 2 := by
    have h1 := sq_nonneg (p - 112 * a * κ0 * z)
    have h2 : 0 ≤ 8 * a * z ^ 2 * (1 - 1568 * a * κ0 ^ 2) := mul_nonneg (by positivity) (by linarith)
    have e : (p - 112 * a * κ0 * z) ^ 2 + 8 * a * z ^ 2 * (1 - 1568 * a * κ0 ^ 2)
        = 16 * (p ^ 2 / 16 + a / 2 * z ^ 2 - 14 * a * κ0 * p * z) := by ring
    linarith
  -- (5) 2 a m0 p x <= p^2/16 + 16 a^2 m0^2 x^2
  have e5 : 2 * a * m0 * p * x ≤ p ^ 2 / 16 + 16 * a ^ 2 * m0 ^ 2 * x ^ 2 := by
    have := sq_nonneg (p / 4 - 4 * a * m0 * x)
    have e : (p / 4 - 4 * a * m0 * x) ^ 2 = p ^ 2 / 16 + 16 * a ^ 2 * m0 ^ 2 * x ^ 2 - 2 * a * m0 * p * x := by ring
    linarith
  -- (6) G kappa0 x z <= k/8 x^2 + a/2 z^2
  have e6 : G * κ0 * x * z ≤ k / 8 * x ^ 2 + a / 2 * z ^ 2 := by
    have h1 := sq_nonneg (k * x - 4 * G * κ0 * z)
    have h2 : 0 ≤ z ^ 2 * (4 * a * k - 16 * G ^ 2 * κ0 ^ 2) := mul_nonneg (by positivity) (by linarith)
    have e : (k * x - 4 * G * κ0 * z) ^ 2 + z ^ 2 * (4 * a * k - 16 * G ^ 2 * κ0 ^ 2)
        = 8 * k * (k / 8 * x ^ 2 + a / 2 * z ^ 2 - G * κ0 * x * z) := by ring
    have h3 : 0 ≤ 8 * k * (k / 8 * x ^ 2 + a / 2 * z ^ 2 - G * κ0 * x * z) := by rw [← e]; positivity
    have h4 := nonneg_of_mul_nonneg_right h3 (by positivity : (0:ℝ) < 8 * k)
    linarith
  -- assemble
  have hx2 : 0 ≤ x ^ 2 := sq_nonneg x
  have hz2 : 0 ≤ z ^ 2 := sq_nonneg z
  have hp2 : 0 ≤ p ^ 2 := sq_nonneg p
  have t1 : τ * p ^ 2 ≤ 1 / 8 * p ^ 2 := mul_le_mul_of_nonneg_right hτ hp2
  have t2 : g * x ^ 2 ≤ k / 4 * x ^ 2 := mul_le_mul_of_nonneg_right hg hx2
  have t3 : (4 * d0 ^ 2 + 16 * a ^ 2 * m0 ^ 2) * x ^ 2 ≤ k / 4 * x ^ 2 := mul_le_mul_of_nonneg_right c4 hx2
  have t4 : k * z ^ 2 ≤ 1 / 4 * z ^ 2 := mul_le_mul_of_nonneg_right hk4 hz2
  have t5 : a * (k * z ^ 2) ≤ a * (1 / 4 * z ^ 2) := mul_le_mul_of_nonneg_left t4 ha.le
  have t6 : 0 ≤ k * x ^ 2 := mul_nonneg hk.le hx2
  have t7 : 0 ≤ a * z ^ 2 := mul_nonneg ha.le hz2
  linarith
