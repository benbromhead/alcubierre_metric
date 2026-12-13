import Mathlib

namespace Corner3O

/-- A(σ) of the O(3,1)-invariant class u = F(σ), σ = η(X,X): NEC ⇔ F''·A ≥ 0. -/
noncomputable def Aon (L F F1 σ : ℝ) : ℝ := 2*F*F1 - 2*σ*F1^2 + 1/(2*L^2)

theorem onion :
    (∀ L F F1 σ : ℝ, 0 < L → 0 < F → 0 ≤ F1 → 4*σ*L^2*F1^2 < 1 → 0 < Aon L F F1 σ) ∧
    (∀ L F F1 σ : ℝ, 0 < L → 0 < F → 0 ≤ F1 → σ ≤ 0 → 0 < Aon L F F1 σ) ∧
    (∀ L M F F1 σ : ℝ, 0 < L → 0 < F → F ≤ M → F1 < 0 → σ < -4*L^2*M^2 → 0 < Aon L F F1 σ) ∧
    (∀ L F σ : ℝ, Aon L F 0 σ = 1/(2*L^2)) ∧
    (∀ L F F1 σ : ℝ, 0 < L → 0 < F → 0 < F1 → Aon L F F1 σ ≤ 0 → F < σ*F1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro L F F1 σ hL hF hF1 h
    unfold Aon
    have hL2 : 0 < L^2 := by positivity
    have key : 1/(2*L^2) - 2*σ*F1^2 = (1 - 4*σ*L^2*F1^2)/(2*L^2) := by field_simp; ring
    have : 0 < (1 - 4*σ*L^2*F1^2)/(2*L^2) := by apply div_pos <;> nlinarith
    nlinarith [mul_nonneg hF.le hF1]
  · intro L F F1 σ hL hF hF1 h
    unfold Aon
    have hL2 : 0 < 1/(2*L^2) := by positivity
    nlinarith [mul_nonneg hF.le hF1, mul_nonneg (neg_nonneg.mpr h) (sq_nonneg F1)]
  · intro L M F F1 σ hL hF hFM hF1 hσ
    unfold Aon
    set a := -F1 with ha
    have hapos : 0 < a := by linarith
    set S := -σ with hS
    have hM : 0 < M := lt_of_lt_of_le hF hFM
    have hL2 : 0 < L^2 := by positivity
    have hSpos : 0 < S := by nlinarith [mul_pos hL2 (mul_pos hM hM)]
    -- A = 2 S a^2 - 2 F a + 1/(2L^2), discriminant negative
    have hA : 2*F*F1 - 2*σ*F1^2 + 1/(2*L^2) = 2*S*a^2 - 2*F*a + 1/(2*L^2) := by
      rw [ha, hS]; ring
    rw [hA]
    have h1 : 1/(2*L^2) * (2*L^2) = 1 := by field_simp
    have hS4 : 4*L^2*M^2 < S := by linarith
    have hF2 : F^2 ≤ M^2 := by nlinarith
    -- 4 S * (2 S a^2 - 2 F a + c) = (4 S a - 2F)^2/2 ... use: 2 S a^2 - 2 F a + c ≥ c - F^2/(2S)
    have hc : F^2 < 2*S*(1/(2*L^2)) := by
      have : 2*S*(1/(2*L^2)) = S/L^2 := by field_simp
      rw [this, lt_div_iff₀ hL2]; nlinarith
    nlinarith [sq_nonneg (2*S*a - F), hSpos]
  · intro L F σ; unfold Aon; ring
  · intro L F F1 σ hL hF hF1 h
    unfold Aon at h
    have hc : 0 < 1/(2*L^2) := by positivity
    nlinarith [mul_pos hF hF1]

end Corner3O
