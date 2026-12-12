import Mathlib

open Set MeasureTheory

namespace DelayProfile

noncomputable section

def L (m c : ℝ) : ℝ := 1 + c + 15 / 16 * m * (1 - c)

def D (m c : ℝ) : ℝ := c + m * (2 + c) * (1 - c) / L m c

def slope (m c : ℝ) : ℝ := 1 + m * (1 - c) / L m c - 2 * m * (2 + c) / L m c ^ 2

def z (ε c : ℝ) : ℝ := Real.sqrt (ε ^ 2 + (1 - ε ^ 2) * c ^ 2)

def profile (m ε δ c : ℝ) : ℝ := D m (z ε c) + δ

def rate (m ε c : ℝ) : ℝ := slope m (z ε c) * ((1 - ε ^ 2) * c / z ε c)

def G (m c : ℝ) : ℝ := D m c ^ 2 + (1 - 2 * m) * (1 - c ^ 2)

def optical (m c : ℝ) : ℝ := 1 / Real.sqrt (G m c)

theorem calibratedProfile (M R : ℝ) (hM : 0 < M) (hR : 2 * M < R) :
    let m := M / R
    (∀ c ∈ Icc (0 : ℝ) 1,
      0 < L m c ∧ 0 < D m c ∧ c ≤ D m c ∧
      HasDerivAt (D m) (slope m c) c ∧ 0 < slope m c ∧
      2 * c * D m c + (1 - c ^ 2) * slope m c ≤
        2 * D m c ^ 2 + (1 - 3 * m) * (1 - c ^ 2) ∧
      0 < G m c ∧ (c < 1 → 1 + 9 / 10 * (m * (1 - c) / (1 + c)) < optical m c)) ∧
    optical m 1 = 1 ∧
    (∀ ε δ : ℝ, 0 < ε → ε < 1 → ε ≤ δ →
      StrictMonoOn (profile m ε δ) (Icc 0 1) ∧
      ∀ c ∈ Icc (0 : ℝ) 1,
        0 < z ε c ∧ c ≤ z ε c ∧ z ε c ≤ 1 ∧ c < profile m ε δ c ∧
        HasDerivAt (profile m ε δ) (rate m ε c) c ∧ 0 ≤ rate m ε c ∧
        |2 * c * profile m ε δ c + (1 - c ^ 2) * rate m ε c| <
          2 * profile m ε δ c ^ 2 + (1 - 3 * m) * (1 - c ^ 2)) ∧
    IntervalIntegrable (optical m) volume 0 1 ∧
    2 * R < 2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M ∧
    2 * R + 9 / 5 * (2 * Real.log 2 - 1) * M <
      2 * R * (∫ c in (0 : ℝ)..1, optical m c) := by sorry

end

end DelayProfile
