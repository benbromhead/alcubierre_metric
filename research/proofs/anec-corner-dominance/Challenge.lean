import Mathlib

/-!
# anec-corner-dominance (task #643, corner {α = 0, β < 0}, NEC law): dominance lemma for departures

corner3.md §7. A departure w = f(ρ) from an AdS_L 2-jet across a hypersurface (f(0) = f′(0) = 0, f″ of
one sign on (0, δ), any order of contact, flat included) has N_E = 2u f″f′·geom + O(f′² + |f f″|).
The lemma gives points ξ → 0 where f′² + f f″ ≤ 2ρ f″ f′, so the remainder is negligible there and
NEC forces geom ≥ 0. Stated for f″ > 0 (the case f″ < 0 is the same lemma applied to −f).
-/

namespace Corner3D

/-- For f with f(0) = f′(0) = 0 and f″ > 0 on (0, δ): for every ρ ∈ (0, δ) there is ξ ∈ (0, ρ) with
0 < f′(ξ), f′(ξ) ≤ ρ f″(ξ), f(ξ) ≤ ρ f′(ξ), and hence f′(ξ)² + f(ξ) f″(ξ) ≤ 2ρ f″(ξ) f′(ξ). -/
theorem dominance (f f' f'' : ℝ → ℝ) (δ : ℝ)
    (hf : ∀ x, HasDerivAt f (f' x) x) (hf' : ∀ x, HasDerivAt f' (f'' x) x)
    (h0 : f 0 = 0) (h1 : f' 0 = 0) (hpos : ∀ x, 0 < x → x < δ → 0 < f'' x) :
    ∀ ρ, 0 < ρ → ρ < δ → ∃ ξ, 0 < ξ ∧ ξ < ρ ∧ 0 < f' ξ ∧ f' ξ ≤ ρ * f'' ξ ∧ f ξ ≤ ρ * f' ξ ∧
      f' ξ ^ 2 + f ξ * f'' ξ ≤ 2 * ρ * (f'' ξ * f' ξ) := by
  sorry

end Corner3D
