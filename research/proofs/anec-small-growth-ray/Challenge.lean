import Mathlib

/-- Ray comparison lemma for the U1 growth window (swarm s-596ae8, task #703).
Along a null ray, f = H = psi (2 - e) obeys H'' >= -G (1 + t)^(-p) with p > 2 (NEC with decaying anomaly forcing)
and grows sublinearly from above; then f is bounded on the ray by f 0 + G / ((p - 1) (p - 2)). -/
theorem ray_bound (f f1 f2 : ℝ → ℝ) (G p : ℝ)
    (hp : 2 < p) (hG : 0 ≤ G)
    (hf : ∀ t, HasDerivAt f (f1 t) t) (hf1 : ∀ t, HasDerivAt f1 (f2 t) t)
    (hlow : ∀ t, 0 ≤ t → -G * (1 + t) ^ (-p) ≤ f2 t)
    (hsub : ∀ ε > 0, ∃ T, ∀ t ≥ T, f t ≤ ε * t) :
    ∀ t, 0 ≤ t → f t ≤ f 0 + G / ((p - 1) * (p - 2)) := by sorry
