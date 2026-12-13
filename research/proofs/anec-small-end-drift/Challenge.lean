import Mathlib

namespace EndDrift

/-- One-ended Riccati with a drift term (small14 sec. 14). `F` = psi0^-k F_k (normalised k-functional on
the slices u >= u1 where H_phys holds), `F1` its derivative, `P` = psi0^-k times the positive form,
`v0` = psi_u on the generator x0, `psi0` = psi on that generator. Hypotheses: the drift form of the
derivative (h1), the critical Cauchy-Schwarz bound (h2), the pointwise bound on v0 (h3), the smallness
4 k^2 K K0 <= theta^2, and affine completeness of the generator at +infinity (hcomp). Conclusion: F u1 <= 0. -/
theorem end_drift_riccati (F F1 P v0 psi0 : ℝ → ℝ) (θ K K0 k u1 : ℝ)
    (hθ : 0 < θ) (hK : 0 < K) (hK0 : 0 ≤ K0) (hk : 0 ≤ k) (hsmall : 4 * k ^ 2 * K * K0 ≤ θ ^ 2)
    (hψc : Continuous psi0) (hψpos : ∀ t, 0 < psi0 t)
    (hF : ∀ t, u1 ≤ t → HasDerivAt F (F1 t) t)
    (hP : ∀ t, u1 ≤ t → 0 ≤ P t)
    (h1 : ∀ t, u1 ≤ t → θ * P t - k * (|v0 t| / psi0 t) * |F t| ≤ F1 t)
    (h2 : ∀ t, u1 ≤ t → F t ^ 2 ≤ K * psi0 t ^ 2 * P t)
    (h3 : ∀ t, u1 ≤ t → v0 t ^ 2 ≤ K0 * P t)
    (hcomp : ∀ M : ℝ, ∃ t, u1 ≤ t ∧ M ≤ ∫ s in u1..t, 1 / psi0 s ^ 2) :
    F u1 ≤ 0 := by
  sorry

end EndDrift
