import Mathlib

open MeasureTheory Set Real

namespace OpticalCut

noncomputable def factor (M R k u : ℝ) : ℝ :=
  if u ≤ R then 1 - k^2 * u^2 else 1 - 2*M/u

noncomputable def projected (M R k : ℝ) (q z : ℝ → ℝ) (t : ℝ) : ℝ :=
  z t / √(factor M R k (q t))

def opticalJet (M R k : ℝ) (q z : ℝ → ℝ) (t : ℝ) : Prop :=
  ∃ c s p G : ℝ, 0 ≤ q t ∧ z t = q t * c ∧ c^2 + s^2 = 1 ∧
    deriv z t = c * deriv q t + s * p ∧ 0 < G ∧
    ((q t ≤ R ∧ G ≤ 1 - k^2 * (q t)^2) ∨ (R ≤ q t ∧ G = 1 - 2*M/q t)) ∧
    (deriv q t)^2 + G * p^2 ≤ G^2

noncomputable def axisSquared (M z : ℝ) : ℝ :=
  (1 / (1 - 2*M*z^2))^2 + M/117 * ((1-z^2) * (-66 + 329*z^2))

noncomputable def axisTime (M R : ℝ) : ℝ :=
  (∫ z in (-1:ℝ)..1, √(axisSquared M z)) + 2 * ∫ r in (1:ℝ)..R, (1 - 2*M/r)⁻¹

theorem finite_axis_clock (M R k : ℝ) (hM : M ∈ Ioc (0:ℝ) (1/4))
    (hR : R ∈ Ioc (1:ℝ) (1+1/3510)) (hk : 0 < k) (hm : k^2 * R^3 = 2*M) :
    (∀ z ∈ Icc (-1:ℝ) 1, 0 < axisSquared M z) ∧
    IntervalIntegrable (fun z => √(axisSquared M z)) volume (-1:ℝ) 1 ∧
    IntervalIntegrable (fun r => (1 - 2*M/r)⁻¹) volume 1 R ∧
    axisTime M R + M^2/8 < 2 * arsinh (k*R / √(1 - 2*M/R)) / k ∧
    ∀ (a b : ℝ) (q z : ℝ → ℝ), a < b →
      AbsolutelyContinuousOnInterval q a b → AbsolutelyContinuousOnInterval z a b →
      AbsolutelyContinuousOnInterval (projected M R k q z) a b →
      q a = R → q b = R → z a = -R → z b = R →
      (∀ᵐ t ∂volume.restrict (Icc a b), opticalJet M R k q z t) →
      2 * arsinh (k*R / √(1 - 2*M/R)) / k ≤ b-a := by sorry

end OpticalCut
