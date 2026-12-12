import Mathlib

open Real MeasureTheory

noncomputable section
namespace AvgRiccati

/-- **Averaged Riccati kernel for the transversally averaged null energy identity.**
Reading. On a null hyperplane `N` of a conformally flat metric `g = ψ⁻² η` with generators along
`∂_s`, the exact identity of `anec-small-bdd-2` clause (1), multiplied by a transverse weight
`ω(x⊥) ≥ 0` and integrated over the transverse plane (or over a period cell when `ψ` is periodic
across the generators), gives functions of the generator parameter `s` alone:
`U = ∫ ω ψ⁴ f`, `G = ∫ ω ψ³ ψ_s g₁`, `D = ∫ ω ψ² ψ_s²`, `Y = U' - G` (minus the averaged flux),
with `Y' ≤ -δ D` (null energy condition of the classical part along the generators and positivity
`≥ δ` of the weighted coefficient) and `G² ≤ K² U D` (Cauchy-Schwarz, `g₁² ≤ K² f`).
(1) If `K² < 8 δ` and the averaged affine parameter `∫ ds / √U` is onto `ℝ` (averaged null
completeness), then `Y = 0`, `G = 0`, `D = 0` everywhere: `ψ_s = 0` on the support of the weight.
No bound on `U` (growth of `ψ` along the generators is allowed up to averaged completeness) and
no bound on any derivative is assumed.
(2) The hypotheses are satisfiable (Minkowski: `U = 1`, `G = Y = D = 0`).
(3) Averaged completeness cannot be dropped: `U = D = e^{2s}`, `G = 6 e^{2s}`, `Y = -4 e^{2s}`
satisfy every other hypothesis of (1) with `δ = 6`, `K = 6`, and `D ≠ 0`. -/
theorem avg_riccati :
    -- (1) averaged Riccati kernel
    (∀ (δ K : ℝ) (U G Y Y1 D : ℝ → ℝ), 0 < δ → K ^ 2 < 8 * δ →
      (∀ s, 0 < U s) → (∀ s, 0 ≤ D s) →
      (∀ s, HasDerivAt U (Y s + G s) s) →
      (∀ s, HasDerivAt Y (Y1 s) s) →
      (∀ s, Y1 s ≤ -δ * D s) →
      (∀ s, G s ^ 2 ≤ K ^ 2 * U s * D s) →
      (∀ M : ℝ, ∃ s, (∫ t in (0:ℝ)..s, 1 / Real.sqrt (U t)) = M) →
      ∀ s, Y s = 0 ∧ G s = 0 ∧ D s = 0) ∧
    -- (2) satisfiable
    (∃ U G Y Y1 D : ℝ → ℝ, (∀ s, 0 < U s) ∧ (∀ s, 0 ≤ D s) ∧
      (∀ s, HasDerivAt U (Y s + G s) s) ∧ (∀ s, HasDerivAt Y (Y1 s) s) ∧
      (∀ s, Y1 s ≤ -6 * D s) ∧ (∀ s, G s ^ 2 ≤ (6:ℝ) ^ 2 * U s * D s) ∧
      (∀ M : ℝ, ∃ s, (∫ t in (0:ℝ)..s, 1 / Real.sqrt (U t)) = M)) ∧
    -- (3) averaged completeness cannot be dropped
    (∃ U G Y Y1 D : ℝ → ℝ, (∀ s, 0 < U s) ∧ (∀ s, 0 ≤ D s) ∧
      (∀ s, HasDerivAt U (Y s + G s) s) ∧ (∀ s, HasDerivAt Y (Y1 s) s) ∧
      (∀ s, Y1 s ≤ -6 * D s) ∧ (∀ s, G s ^ 2 ≤ (6:ℝ) ^ 2 * U s * D s) ∧ D 0 ≠ 0) := by
  sorry

end AvgRiccati
