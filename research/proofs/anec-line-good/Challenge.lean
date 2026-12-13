import Mathlib

open MeasureTheory Set Filter

/-- ANEC on one complete null line of g = psi^-2 eta (growth.md sec. 7, good-line criterion).
f = psi along the line in the flat chart parameter, f1 = psi', f2 = psi''; the ANEC integral of the line is
2 * (integral of psi psi'') and affine completeness in both directions is non-integrability of psi^-2 on each
half-line. Conclusion: psi'^2 is integrable, the integral of psi psi'' equals minus the integral of psi'^2
(so ANEC <= 0), and it vanishes only if psi is constant on the line. -/
theorem line_anec (f f1 f2 : ℝ → ℝ)
    (hf : ∀ t, HasDerivAt f (f1 t) t) (hf1 : ∀ t, HasDerivAt f1 (f2 t) t) (hf2 : Continuous f2)
    (hpos : ∀ t, 0 < f t)
    (hint : Integrable (fun t => f t * f2 t))
    (hcf : ¬ IntegrableOn (fun t => (f t ^ 2)⁻¹) (Ici 0))
    (hcp : ¬ IntegrableOn (fun t => (f t ^ 2)⁻¹) (Iic 0)) :
    Integrable (fun t => f1 t ^ 2) ∧ (∫ t, f t * f2 t) = -∫ t, f1 t ^ 2 ∧
      ((∫ t, f t * f2 t) = 0 → ∀ t, f1 t = 0) := by sorry
