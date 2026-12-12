import Mathlib

open Set Filter MeasureTheory
open scoped Topology

namespace SchwarzschildEscape
noncomputable section

def V (M r : ℝ) : ℝ := (r - 2*M) / r^3

def gap (M R E J : ℝ) : ℝ := E^2 - J^2 * V M (max R (3*M))

def L (m c : ℝ) : ℝ := 1 + c + 15 / 16 * m * (1 - c)

def D (m c : ℝ) : ℝ := c + m * (2 + c) * (1 - c) / L m c

def z (ε c : ℝ) : ℝ := Real.sqrt (ε ^ 2 + (1 - ε ^ 2) * c ^ 2)

def profile (m ε δ c : ℝ) : ℝ := D m (z ε c) + δ

def contact (m R E J ε δ c : ℝ) : Prop :=
  J^2 / E^2 = R^2 * (1-c^2) / (profile m ε δ c ^ 2 + (1-2*m)*(1-c^2))

/- u increases away from the device on either end. E is the positive energy
   magnitude, σ its time orientation, and J the signed angular momentum. -/
def Arm (M R E J σ : ℝ) : Prop :=
  ∃ r t φ : ℝ → ℝ, r 0 = R ∧ t 0 = 0 ∧ φ 0 = 0 ∧ Tendsto r atTop atTop ∧
    ∀ u : ℝ, 0 ≤ u →
      R + Real.sqrt (gap M R E J) * u ≤ r u ∧ r u ≤ R + E*u ∧
      Real.sqrt (gap M R E J) ≤ deriv r u ∧ deriv r u ≤ E ∧
      HasDerivAt r (Real.sqrt (E^2 - J^2 * V M (r u))) u ∧
      HasDerivAt t (σ * E / (1 - 2*M / r u)) u ∧
      HasDerivAt φ (J / r u ^ 2) u ∧
      -(1 - 2*M / r u) * (deriv t u)^2 + (deriv r u)^2 / (1 - 2*M / r u) +
        r u ^ 2 * (deriv φ u)^2 = 0 ∧
      (0 < u → HasDerivAt (deriv r) (J^2 * (r u - 3*M) / r u ^ 4) u)

theorem completeExterior (M R : ℝ) (hM : 0 < M) (hR : 2*M < R) :
    let m := M/R
    (∀ r : ℝ, R ≤ r → HasDerivAt (V M) (2*(3*M-r)/r^4) r ∧
      0 < V M r ∧ V M r ≤ V M (max R (3*M))) ∧
    (∀ E J : ℝ, 0 < E →
      (0 < gap M R E J → ∀ σ : ℝ, σ^2 = 1 → Arm M R E J σ) ∧
      ∀ ε δ c : ℝ, ε ∈ Icc (0 : ℝ) 1 → ε ≤ δ → c ∈ Icc (0 : ℝ) 1 →
        m ≤ profile m ε δ c ∧
        (contact m R E J ε δ c →
          |J| / E ≤ R / (1-m) ∧ (m*E)^2 ≤ gap M R E J ∧
          (R ≤ 3*M → E^2 / 4 ≤ gap M R E J))) ∧
    (∀ (q : ℝ → ℝ) (a b : ℝ), a < b → Continuous q →
      (∀ x ∉ Icc a b, q x = 0) → (∫ x in a..b, q x) < 0 →
      Integrable q ∧ (∫ x, q x) = (∫ x in a..b, q x) ∧ (∫ x, q x) < 0) := by
  sorry

end
end SchwarzschildEscape
