import Mathlib

/-!
# anec-corner-chord (task #655, corner {α = 0, β < 0}, NEC law): null-chord lemma

corner3.md §8. Along a null segment, w := u − u_A has w″ = Hess u(k,k) (u_A is affine on null lines);
in a classical region w″ ≥ 0, in a hyperbolic one w″ ≤ 0. At a point of the AdS_L set with factor u_A,
w = w′ = 0. Clause (1): a chord starting there and ending at a point with u = u_A carries u ≡ u_A.
Clause (2) (shadow bound): along a classical null ray from such a point, w ≥ 0, i.e. u ≥ u_A.
(Hyperbolic: apply to −w.)
-/

namespace Corner3C

/-- Chord and shadow lemma on [0, 1]. -/
theorem chord (w w' w'' : ℝ → ℝ)
    (hw : ∀ x, HasDerivAt w (w' x) x) (hw' : ∀ x, HasDerivAt w' (w'' x) x)
    (hconv : ∀ x, 0 < x → x < 1 → 0 ≤ w'' x) (h0 : w 0 = 0) (h0' : w' 0 = 0) :
    (∀ s, 0 ≤ s → s ≤ 1 → 0 ≤ w s) ∧ (w 1 = 0 → ∀ s, 0 ≤ s → s ≤ 1 → w s = 0) := by
  sorry

end Corner3C
