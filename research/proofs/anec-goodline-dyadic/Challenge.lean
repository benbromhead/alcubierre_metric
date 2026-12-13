import Mathlib

open Filter

/-- Dyadic box iteration with a constant absorption ratio (growth.md sec. 8, Theorem GL).
a j = integral of psi^2 psi_k^2 over the j-th box around a slowly growing null line (nested, so a is
monotone), theta = absorption ratio of the transverse b-flux (O(c)), G j = gauge/end flux of box j,
r = a-priori growth ratio of a, q = decay ratio of G. If theta * r < 1, q < 1 and r >= 1, every a j vanishes. -/
theorem dyadic_const (a G : ℕ → ℝ) (θ r q C : ℝ) (hθ : 0 ≤ θ) (hr : 1 ≤ r) (hθr : θ * r < 1)
    (hq0 : 0 ≤ q) (hq : q < 1) (ha0 : ∀ j, 0 ≤ a j) (hmono : Monotone a)
    (hstep : ∀ j, a j ≤ θ * a (j + 1) + G j) (hG : ∀ j, G j ≤ C * q ^ j)
    (hgrow : ∀ j, a j ≤ C * r ^ j) : ∀ j, a j = 0 := by sorry
