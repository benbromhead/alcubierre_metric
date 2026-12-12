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

theorem angle_time (M R k a b h : ℝ) (q z : ℝ → ℝ)
    (hM : 0 < M) (hR : 2*M < R) (hk : 0 < k) (hmatch : k^2 * R^3 = 2*M)
    (hab : a < b) (hh : h ∈ Ioc (0 : ℝ) 1)
    (hq : AbsolutelyContinuousOnInterval q a b)
    (hz : AbsolutelyContinuousOnInterval z a b)
    (hp : AbsolutelyContinuousOnInterval (projected M R k q z) a b)
    (hqa : q a = R) (hqb : q b = R) (hza : z a = -(R*h)) (hzb : z b = R*h)
    (hv : ∀ᵐ t ∂volume.restrict (Icc a b), opticalJet M R k q z t) :
    2 * arsinh (k * (R*h) / √(1 - 2*M/R)) / k ≤ b-a := by
  sorry

end OpticalCut
