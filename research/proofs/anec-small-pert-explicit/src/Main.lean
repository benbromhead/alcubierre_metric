import Mathlib

namespace PertCoerciveExplicit

theorem pert_core :
    ∀ (F V z0 y dl a b B0 B1 B2 B3 CP Lam : ℝ),
      0 < a → 0 < b → 0 ≤ B0 → 0 ≤ B1 → 0 ≤ B2 → 0 ≤ B3 → 0 < CP →
      0 ≤ z0 → 0 ≤ y → 0 ≤ dl →
      B0 ^ 2 ≤ a * b →
      a * z0 ^ 2 + b * y ^ 2 - B0 * z0 * y - B1 * z0 * dl - B2 * dl * y - B3 * dl ^ 2 ≤ F →
      dl ^ 2 ≤ CP * V →
      CP * (B3 + 2 * B1 ^ 2 / a + 2 * B2 ^ 2 / b + 1) ≤ Lam →
      (a * z0 ^ 2 + b * y ^ 2) / 4 + dl ^ 2 ≤ F + Lam * V := by
  intro F V z0 y dl a b B0 B1 B2 B3 CP Lam ha hb hB0 hB1 hB2 hB3 hCP hz hy hdl hB0ab h1 h2 h3
  -- B0 z0 y <= (a z0^2 + b y^2)/2
  have k0 : B0 * z0 * y ≤ (a * z0 ^ 2 + b * y ^ 2) / 2 := by
    have s1 : (B0 * z0 * y) ^ 2 ≤ (a * z0 ^ 2) * (b * y ^ 2) := by
      have : (B0 * z0 * y) ^ 2 = B0 ^ 2 * (z0 ^ 2 * y ^ 2) := by ring
      rw [this]
      have : (a * z0 ^ 2) * (b * y ^ 2) = (a * b) * (z0 ^ 2 * y ^ 2) := by ring
      rw [this]
      exact mul_le_mul_of_nonneg_right hB0ab (by positivity)
    have hA : 0 ≤ a * z0 ^ 2 := by positivity
    have hB : 0 ≤ b * y ^ 2 := by positivity
    nlinarith [sq_nonneg (a * z0 ^ 2 - b * y ^ 2), sq_nonneg (B0 * z0 * y), mul_nonneg hA hB,
      mul_nonneg (mul_nonneg hB0 hz) hy]
  -- B1 z0 dl <= a/8 z0^2 + 2 B1^2/a dl^2
  have k1 : B1 * z0 * dl ≤ a / 8 * z0 ^ 2 + 2 * B1 ^ 2 / a * dl ^ 2 := by
    have key : a / 8 * z0 ^ 2 + 2 * B1 ^ 2 / a * dl ^ 2 - B1 * z0 * dl = (a * z0 - 4 * B1 * dl) ^ 2 / (8 * a) := by
      field_simp; ring
    have : 0 ≤ (a * z0 - 4 * B1 * dl) ^ 2 / (8 * a) := by positivity
    linarith
  have k2 : B2 * dl * y ≤ b / 8 * y ^ 2 + 2 * B2 ^ 2 / b * dl ^ 2 := by
    have key : b / 8 * y ^ 2 + 2 * B2 ^ 2 / b * dl ^ 2 - B2 * dl * y = (b * y - 4 * B2 * dl) ^ 2 / (8 * b) := by
      field_simp; ring
    have : 0 ≤ (b * y - 4 * B2 * dl) ^ 2 / (8 * b) := by positivity
    linarith
  -- Lam V >= (K+1) dl^2
  set K := B3 + 2 * B1 ^ 2 / a + 2 * B2 ^ 2 / b with hK
  have hK0 : 0 ≤ K := by
    have : 0 ≤ 2 * B1 ^ 2 / a := by positivity
    have : 0 ≤ 2 * B2 ^ 2 / b := by positivity
    linarith
  have hV : 0 ≤ V := by
    have : 0 ≤ CP * V := le_trans (sq_nonneg dl) h2
    exact nonneg_of_mul_nonneg_right (by linarith) hCP
  have k3 : (K + 1) * dl ^ 2 ≤ Lam * V := by
    calc (K + 1) * dl ^ 2 ≤ (K + 1) * (CP * V) := mul_le_mul_of_nonneg_left h2 (by linarith)
      _ = (CP * (K + 1)) * V := by ring
      _ ≤ Lam * V := mul_le_mul_of_nonneg_right h3 hV
  have hA : 0 ≤ a * z0 ^ 2 := by positivity
  have hB : 0 ≤ b * y ^ 2 := by positivity
  nlinarith [k0, k1, k2, k3, h1]

/-- Explicit-constant instance of the perturbative coercivity step (small17 sec. 7.1), abstract reals.
Flat-model constants (eps = 1, centre spread s = 1): locked margin a = 2, b = 3/2, `B0 <= 0.52` (computed 0.5147),
`B1 <= 1.57` (computed 1.5606), `sT = sqrt C_T <= 4.83` (Muckenhoupt bound C_T <= 23.29), B2 = 2 + sT, B3 = 2 + 2 sT,
discrete Poincare constant `CP <= 50` (computed 34-38). Conclusion: every penalty coefficient `Lam >= 4000` gives
`F + Lam V >= (2 z0^2 + (3/2) y^2)/4 + dl^2`. -/
theorem pert_coercive_explicit :
    ∀ (F V z0 y dl B0 B1 sT CP Lam : ℝ),
      0 ≤ z0 → 0 ≤ y → 0 ≤ dl →
      0 ≤ B0 → B0 ≤ 52 / 100 → 0 ≤ B1 → B1 ≤ 157 / 100 → 0 ≤ sT → sT ≤ 483 / 100 → 0 < CP → CP ≤ 50 →
      2 * z0 ^ 2 + 3 / 2 * y ^ 2 - B0 * z0 * y - B1 * z0 * dl - (2 + sT) * dl * y - (2 + 2 * sT) * dl ^ 2 ≤ F →
      dl ^ 2 ≤ CP * V →
      4000 ≤ Lam →
      (2 * z0 ^ 2 + 3 / 2 * y ^ 2) / 4 + dl ^ 2 ≤ F + Lam * V := by
  intro F V z0 y dl B0 B1 sT CP Lam hz hy hdl hB0 hB0' hB1 hB1' hsT hsT' hCP hCP' h1 h2 h3
  have hB0ab : B0 ^ 2 ≤ 2 * (3 / 2) := by nlinarith
  have hK : CP * ((2 + 2 * sT) + 2 * B1 ^ 2 / 2 + 2 * (2 + sT) ^ 2 / (3 / 2) + 1) ≤ Lam := by
    have e1 : 2 * B1 ^ 2 / 2 = B1 ^ 2 := by ring
    have e2 : 2 * (2 + sT) ^ 2 / (3 / 2) = 4 / 3 * (2 + sT) ^ 2 := by ring
    rw [e1, e2]
    have k1 : B1 ^ 2 ≤ (157 / 100) ^ 2 := by nlinarith
    have k2 : (2 + sT) ^ 2 ≤ (2 + 483 / 100) ^ 2 := by nlinarith
    have hS : (2 + 2 * sT) + B1 ^ 2 + 4 / 3 * (2 + sT) ^ 2 + 1 ≤ 78 := by nlinarith
    have hS0 : 0 ≤ (2 + 2 * sT) + B1 ^ 2 + 4 / 3 * (2 + sT) ^ 2 + 1 := by positivity
    calc CP * ((2 + 2 * sT) + B1 ^ 2 + 4 / 3 * (2 + sT) ^ 2 + 1) ≤ 50 * 78 :=
          mul_le_mul hCP' hS hS0 (by norm_num)
      _ ≤ Lam := by linarith
  exact pert_core F V z0 y dl 2 (3 / 2) B0 B1 (2 + sT) (2 + 2 * sT) CP Lam (by norm_num) (by norm_num) hB0 hB1
    (by linarith) (by linarith) hCP hz hy hdl hB0ab h1 h2 hK

end PertCoerciveExplicit
