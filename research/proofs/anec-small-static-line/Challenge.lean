import Mathlib

open Real Filter Topology Set

noncomputable section
namespace StaticLineRigid

theorem static_line_rigid :
    ∀ (α β c : ℝ) (ψ ψ1 ψ2 e e1 e2 q r mm : ℝ → ℝ),
      α ≠ 0 → β < 0 → 0 < 3 + 2 * β / α → 0 ≤ c →
      60 * c * (4 + 2 * β / α) ≤ 3 + 2 * β / α → 60 * c * (4 + 2 * β / α) ≤ 1 →
      (∀ t, HasDerivAt ψ (ψ1 t) t) → (∀ t, HasDerivAt ψ1 (ψ2 t) t) →
      (∀ t, HasDerivAt e (e1 t) t) → (∀ t, HasDerivAt e1 (e2 t) t) →
      (∀ t, HasDerivAt q (r t) t) → (∀ t, 0 < ψ t) →
      (∀ t, e t = -2 * α * (mm t - 2 * (q t ^ 2 + ψ1 t ^ 2))) →
      (∀ t, |α| * |6 * mm t - 12 * (q t ^ 2 + ψ1 t ^ 2)| ≤ c) →
      (∀ t, |β| * |mm t - 3 * (q t ^ 2 + ψ1 t ^ 2)| ≤ c) →
      (∀ t, |β| * |2 * ψ t * ψ2 t + mm t - 3 * (q t ^ 2 + ψ1 t ^ 2)| ≤ c) →
      (∀ t, |β| * |2 * (mm t - ψ t * ψ2 t) + mm t - 3 * (q t ^ 2 + ψ1 t ^ 2)| ≤ c) →
      (∀ t, 0 ≤ (2 + (2 + 2 * β / α) * e t - 4 * β * (q t ^ 2 + ψ1 t ^ 2)) * ψ2 t
          - 2 * ψ1 t * e1 t - ψ t * e2 t + 4 * β * ψ t * ψ2 t ^ 2 + 4 * β * ψ t * r t ^ 2) →
      Tendsto (fun T => ∫ t in (0:ℝ)..T, 1 / ψ t ^ 2) atTop atTop →
      Tendsto (fun T => ∫ t in T..(0:ℝ), 1 / ψ t ^ 2) atBot atTop →
      ∀ t, ψ1 t = 0 := by
  sorry

end StaticLineRigid
