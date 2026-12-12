import Mathlib

/-- Scalar Raychaudhuri/Riccati focusing kernel. `θ` is the expansion of a null congruence along a
complete null geodesic (affine parameter `t ∈ ℝ`), `q = R_ab k^a k^b`, `n = d - 2`. A globally defined
differentiable `θ` with `θ' ≤ -θ²/n - q` is incompatible with symmetric partial integrals of `q`
that are eventually bounded below by a positive constant. -/
theorem riccati_focusing (n : ℝ) (hn : 0 < n) (q θ : ℝ → ℝ)
    (hq : Continuous q) (hθ : Differentiable ℝ θ)
    (hric : ∀ t : ℝ, deriv θ t ≤ -(θ t) ^ 2 / n - q t) :
    ¬ ∃ c : ℝ, 0 < c ∧ ∃ T₀ : ℝ, ∀ T : ℝ, T₀ ≤ T → c ≤ ∫ t in (-T)..T, q t := by
  sorry
