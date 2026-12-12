import Mathlib

open Set

namespace SliceRiccati

/-- Kernels of the x-integrated generator Riccati for beta > 0 (small12 sec. 5).
(1)-(2) one-sided Landau bound: `G = psi^2 e_x` with `G' <= B` (slice NEC in divergence form), `e' = G/psi^2`,
`0 < psi <= P`, `|e| <= A`, room `h` with `B h^2 = 4 A P^2` on the left gives `G x0 <= B h`, on the right `-B h <= G x0`.
(3) constant chase: interpolation inequality + form bound + remainder bound give `F + T >= (x^2 + y^2)/4`. -/
theorem slice_kernels :
    (∀ (A B P h x0 : ℝ) (G G1 e ψ : ℝ → ℝ), 0 < A → 0 < B → 0 < h → B * h ^ 2 = 4 * A * P ^ 2 →
      (∀ x ∈ Icc (x0 - h) x0, HasDerivAt e (G x / ψ x ^ 2) x) →
      (∀ x ∈ Icc (x0 - h) x0, HasDerivAt G (G1 x) x) →
      (∀ x ∈ Icc (x0 - h) x0, G1 x ≤ B) →
      (∀ x ∈ Icc (x0 - h) x0, 0 < ψ x ∧ ψ x ≤ P) →
      (∀ x ∈ Icc (x0 - h) x0, |e x| ≤ A) →
      G x0 ≤ B * h) ∧
    (∀ (A B P h x0 : ℝ) (G G1 e ψ : ℝ → ℝ), 0 < A → 0 < B → 0 < h → B * h ^ 2 = 4 * A * P ^ 2 →
      (∀ x ∈ Icc x0 (x0 + h), HasDerivAt e (G x / ψ x ^ 2) x) →
      (∀ x ∈ Icc x0 (x0 + h), HasDerivAt G (G1 x) x) →
      (∀ x ∈ Icc x0 (x0 + h), G1 x ≤ B) →
      (∀ x ∈ Icc x0 (x0 + h), 0 < ψ x ∧ ψ x ≤ P) →
      (∀ x ∈ Icc x0 (x0 + h), |e x| ≤ A) →
      -(B * h) ≤ G x0) ∧
    (∀ (x y z E r c s F T ew ew' : ℝ), 0 ≤ x → 0 ≤ y → 0 ≤ z → 0 ≤ E → 0 < r → 0 < c → c ≤ 1 / 200 →
      E ≤ 2 * c → E ^ 2 * r ≤ 49 * c ^ 2 → 0 ≤ s → s ^ 2 = 2 * c / 3 →
      0 ≤ ew → ew ≤ 1 / 40 → 0 ≤ ew' → ew' ≤ 1 / 40 →
      z ^ 2 ≤ r / 2 * x * y + (6 * c + 6 * s * E + ew') * x ^ 2 + 2 * E * x * z →
      (1 - 12 * c) * (x ^ 2 + y ^ 2) ≤ F →
      -((20 * c + 16 * s * E + ew) * x ^ 2) - 8 * E * x * z ≤ T →
      (x ^ 2 + y ^ 2) / 4 ≤ F + T) := by
  sorry

end SliceRiccati
