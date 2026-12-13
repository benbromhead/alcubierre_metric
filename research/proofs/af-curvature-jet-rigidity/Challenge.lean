import Mathlib

open MeasureTheory FourierTransform Set

abbrev NullSpace28 := EuclideanSpace ℝ (Fin 3)
noncomputable abbrev NullField28 := Lp ℂ 2 (volume : Measure NullSpace28)

def traceSymbol28 (h s : ℝ) : ℝ := 1 - h * s
noncomputable def spinSymbol28 (b a s : ℝ) : ℝ := 1 + b * s * (Real.log s - a)

/-- Homogeneous static channel equations, with arbitrary trace coupling. Frequencies
use Mathlib's Fourier convention; constants absorb the conversion to angular units. -/
theorem staticFourierRigidity28 (h b a : ℝ) (C : NullSpace28 → ℂ)
    (T X : NullField28)
    (ht : ∀ᵐ k : NullSpace28, (traceSymbol28 h (‖k‖ ^ 2) : ℂ) * (𝓕 T) k = 0)
    (hx : ∀ᵐ k : NullSpace28,
      (spinSymbol28 b a (‖k‖ ^ 2) : ℂ) * (𝓕 X) k = C k * (𝓕 T) k) :
    T = 0 ∧ X = 0 ∧
      ∀ g d : ℝ → ℝ, g 0 = 0 → ContinuousOn g (Ici 0) → ContinuousOn d (Ici 0) →
        (∀ r > 0, HasDerivAt g (d r) r) →
        (∀ᵐ x : NullSpace28, (‖x‖ : ℂ) ^ 2 * X x = 2 * (d ‖x‖ : ℂ)) →
        ∀ r ≥ 0, g r = 0 := by sorry
