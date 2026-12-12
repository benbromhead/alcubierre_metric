import Mathlib

open Real Filter Topology Set

noncomputable section
namespace LorentzRigid

/-- One-dimensional monotone-flux rigidity (the decisive step for Lorentz-invariant members
`psi = F(eta(x - x0, x - x0))`). On the whole line: `F > 0`, `F ≤ M`, `|e| ≤ E`, `|g| ≤ G`,
`|F F'| ≤ B`, the flux `Φ = F^3((2 + g)F' - F e')` satisfies `Φ' ≥ κ F^2 F'^2` with `κ > 0`, and
`∫ F⁻²` diverges at both ends. Then `F' ≡ 0`. -/
theorem lorentz_rigid :
    ∀ (κ G E M B : ℝ) (F F1 e e1 g Φ Φ1 : ℝ → ℝ),
      0 < κ → 0 < M → 0 ≤ G →
      (∀ σ, HasDerivAt F (F1 σ) σ) → (∀ σ, HasDerivAt e (e1 σ) σ) →
      (∀ σ, HasDerivAt Φ (Φ1 σ) σ) →
      (∀ σ, 0 < F σ) → (∀ σ, F σ ≤ M) → (∀ σ, |e σ| ≤ E) → (∀ σ, |g σ| ≤ G) →
      (∀ σ, |F σ * F1 σ| ≤ B) →
      (∀ σ, Φ σ = F σ ^ 3 * ((2 + g σ) * F1 σ - F σ * e1 σ)) →
      (∀ σ, κ * F σ ^ 2 * F1 σ ^ 2 ≤ Φ1 σ) →
      Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / F u ^ 2) atTop atTop →
      Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / F u ^ 2) atBot atTop →
      ∀ σ, F1 σ = 0 := by
  sorry

end LorentzRigid
