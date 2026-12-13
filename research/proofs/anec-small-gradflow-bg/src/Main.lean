import Mathlib

open Set

noncomputable section
namespace GradFlowBG

lemma dot_self_pos' {α : Fin 4 → ℝ} (h : α ≠ 0) : 0 < α ⬝ᵥ α := by
  have h0 : 0 ≤ α ⬝ᵥ α := by
    simp only [dotProduct]; exact Finset.sum_nonneg (fun i _ => mul_self_nonneg (α i))
  rcases h0.lt_or_eq with h1 | h1
  · exact h1
  · exact absurd (dotProduct_self_eq_zero.mp h1.symm) h

/-- **Fat good cone** (bounded-geometry gradient bound, small18 sec. 9). Covectors `α = dψ ≠ 0`
and `β = dn` on `ℝ⁴` (Euclidean dot product). If `β` is never `ε`-close to `t α` with `|t| ≥ L`
(`‖β - t α‖² > ε² ‖α‖²`) and `‖β‖ ≤ K ‖α‖`, then there is a vector `X` with `α X > 0`,
`|β X| < L α X` and `‖X‖ ‖α‖ ≤ (1 + K/ε) α X` (a uniformly fat cone). -/
theorem fat_cone :
    ∀ (α β : Fin 4 → ℝ) (L ε K : ℝ), 0 < L → 0 < ε → 0 ≤ K → α ≠ 0 →
      β ⬝ᵥ β ≤ K ^ 2 * (α ⬝ᵥ α) →
      (∀ t : ℝ, L ≤ |t| → ε ^ 2 * (α ⬝ᵥ α) < (β - t • α) ⬝ᵥ (β - t • α)) →
      ∃ X : Fin 4 → ℝ, 0 < α ⬝ᵥ X ∧ |β ⬝ᵥ X| < L * (α ⬝ᵥ X) ∧
        (X ⬝ᵥ X) * (α ⬝ᵥ α) ≤ (1 + K / ε) ^ 2 * (α ⬝ᵥ X) ^ 2 := by
  intro α β L ε K hL hε hK hα hβK hfar
  have hA := dot_self_pos' hα
  set A := α ⬝ᵥ α with hAdef
  set t := (β ⬝ᵥ α) / A with ht
  set r := β - t • α with hr
  have hαr : α ⬝ᵥ r = 0 := by
    rw [hr, dotProduct_sub, dotProduct_smul, smul_eq_mul, ht, dotProduct_comm α β]
    field_simp; ring
  have hβα : β ⬝ᵥ α = t * A := by rw [ht]; field_simp
  have hββ : β ⬝ᵥ β = t ^ 2 * A + r ⬝ᵥ r := by
    have hb : β = r + t • α := by rw [hr]; abel
    have hrα : r ⬝ᵥ α = 0 := by rw [dotProduct_comm]; exact hαr
    conv_lhs => rw [hb]
    simp only [add_dotProduct, dotProduct_add, smul_dotProduct, dotProduct_smul, smul_eq_mul, hαr, hrα]
    rw [hAdef]; ring
  have hrr0 : 0 ≤ r ⬝ᵥ r := by
    simp only [dotProduct]; exact Finset.sum_nonneg (fun i _ => mul_self_nonneg (r i))
  have ht2 : t ^ 2 ≤ K ^ 2 := by
    have : t ^ 2 * A ≤ K ^ 2 * A := by nlinarith
    exact le_of_mul_le_mul_right this hA
  have hKe : 1 ≤ 1 + K / ε := by have := div_nonneg hK hε.le; linarith
  by_cases hsmall : |t| < L
  · refine ⟨α, hA, ?_, ?_⟩
    · rw [dotProduct_comm β α] at hβα
      rw [show β ⬝ᵥ α = t * A from by rw [dotProduct_comm]; exact hβα.symm ▸ by ring]
      rw [abs_mul, abs_of_pos hA]
      exact mul_lt_mul_of_pos_right hsmall hA
    · have : (1:ℝ) ≤ (1 + K / ε) ^ 2 := by nlinarith
      nlinarith [mul_pos hA hA]
  · push_neg at hsmall
    have hfar' := hfar t hsmall
    have hrr : ε ^ 2 * A < r ⬝ᵥ r := by rw [← hr] at hfar'; exact hfar'
    have hrpos : 0 < r ⬝ᵥ r := lt_of_le_of_lt (by positivity) hrr
    set s := (β ⬝ᵥ α) / (r ⬝ᵥ r) with hs
    have hβr : β ⬝ᵥ r = r ⬝ᵥ r := by
      have hb : β = r + t • α := by rw [hr]; abel
      have hrα : r ⬝ᵥ α = 0 := by rw [dotProduct_comm]; exact hαr
      conv_lhs => rw [hb]
      simp only [add_dotProduct, smul_dotProduct, hαr, smul_eq_mul, mul_zero, add_zero]
    refine ⟨α - s • r, ?_, ?_, ?_⟩
    · rw [dotProduct_sub, dotProduct_smul, hαr, smul_eq_mul, mul_zero, sub_zero]; exact hA
    · have h0 : β ⬝ᵥ (α - s • r) = 0 := by
        rw [dotProduct_sub, dotProduct_smul, hβr, smul_eq_mul, hs]; field_simp; ring
      rw [h0, abs_zero, dotProduct_sub, dotProduct_smul, hαr, smul_eq_mul, mul_zero, sub_zero]
      exact mul_pos hL hA
    · have hXX : (α - s • r) ⬝ᵥ (α - s • r) = A + s ^ 2 * (r ⬝ᵥ r) := by
        have hrα : r ⬝ᵥ α = 0 := by rw [dotProduct_comm]; exact hαr
        simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul, hαr, hrα]
        rw [hAdef]; ring
      have hαX : α ⬝ᵥ (α - s • r) = A := by
        rw [dotProduct_sub, dotProduct_smul, hαr, smul_eq_mul, mul_zero, sub_zero]
      rw [hXX, hαX]
      -- s^2 (r.r) = (t A)^2 / (r.r) <= K^2 A^2 / (eps^2 A) = (K/eps)^2 A
      have hs2 : s ^ 2 * (r ⬝ᵥ r) ≤ (K / ε) ^ 2 * A := by
        have hsr : s ^ 2 * (r ⬝ᵥ r) = (t * A) ^ 2 / (r ⬝ᵥ r) := by
          rw [hs, hβα]; field_simp
        rw [hsr, div_le_iff₀ hrpos]
        have h1 : (t * A) ^ 2 ≤ K ^ 2 * A ^ 2 := by nlinarith [sq_nonneg A]
        have h2 : K ^ 2 * A ^ 2 ≤ (K / ε) ^ 2 * A * (r ⬝ᵥ r) := by
          rw [div_pow]
          have hε2 : 0 < ε ^ 2 := by positivity
          have : K ^ 2 * A ^ 2 = (K ^ 2 / ε ^ 2) * A * (ε ^ 2 * A) := by field_simp
          rw [this]
          apply mul_le_mul_of_nonneg_left hrr.le
          positivity
        linarith
      have : (1 + K / ε) ^ 2 ≥ 1 + (K / ε) ^ 2 := by
        have := div_nonneg hK hε.le; nlinarith
      nlinarith [mul_pos hA hA]

end GradFlowBG
