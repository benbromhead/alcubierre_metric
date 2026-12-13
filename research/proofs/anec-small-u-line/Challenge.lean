import Mathlib

open MeasureTheory Set Filter

/-- Line rigidity in the scalaron-dressed variable u (growth.md sec. 6, Theorem U-LINE).
Along a null line t ↦ x0 + t k of g = psi^-2 eta: u = psi (1+e)^(-1/2) with u1 = u', u2 = u'';
by Theorem U, NEC and a non-positive b-pump give u'' ≥ beta * w^2 with w = sqrt(psi) e';
1 + e ≥ kappa^2 gives psi ≥ kappa * u; affine completeness of the line in both directions is
non-integrability of psi^-2 on each half-line. Conclusion: u' ≡ 0 and w ≡ 0. -/
theorem u_line_rigid (u u1 u2 psi w : ℝ → ℝ) (kappa beta : ℝ) (hkappa : 0 < kappa)
    (hbeta : 0 < beta)
    (hu : ∀ t, HasDerivAt u (u1 t) t) (hu1 : ∀ t, HasDerivAt u1 (u2 t) t)
    (hpos : ∀ t, 0 < u t) (hpsi_cont : Continuous psi) (hpsi : ∀ t, kappa * u t ≤ psi t)
    (hconv : ∀ t, beta * w t ^ 2 ≤ u2 t)
    (hcomp_fut : ¬ IntegrableOn (fun t => (psi t ^ 2)⁻¹) (Ici 0))
    (hcomp_past : ¬ IntegrableOn (fun t => (psi t ^ 2)⁻¹) (Iic 0)) :
    (∀ t, u1 t = 0) ∧ (∀ t, w t = 0) := by sorry
