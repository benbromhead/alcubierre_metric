import Mathlib

namespace FastShell
open scoped ContDiff
open MeasureTheory
noncomputable section

/- P=N B where g=−N²dt²+B²dr²+r²σ.  The quotient χ(r)/r at 0
   has the removable value zero since χ vanishes throughout the core. -/
def P (C : ℝ) (χ : ℝ → ℝ) (r : ℝ) : ℝ := C - (C-1) * χ r
def invP (C : ℝ) (χ : ℝ → ℝ) (r : ℝ) : ℝ := 1 / P C χ r
def F (M : ℝ) (χ : ℝ → ℝ) (r : ℝ) : ℝ := 1 - 2*M*χ r / r
def optical (M C : ℝ) (χ : ℝ → ℝ) (r : ℝ) : ℝ := invP C χ r / F M χ r
def flight (M R C : ℝ) (χ : ℝ → ℝ) : ℝ := 2 * ∫ r in (0 : ℝ)..R, optical M C χ r

/- s is signed radial distance in the coordinate chart, not affine time.
   This is the radial null curvature with affine Jacobian included. -/
def radialWeight (E C : ℝ) (χ : ℝ → ℝ) (s : ℝ) : ℝ :=
  -2 * E * (deriv (invP C χ) |s| / |s|)

def admissible (M R a b C : ℝ) (χ : ℝ → ℝ) : Prop :=
  2*M < a ∧ a < b ∧ b < R ∧ 1 < C ∧ ContDiff ℝ ∞ χ ∧
  (∀ r, 0 ≤ χ r ∧ χ r ≤ 1) ∧ (∀ r ≤ a, χ r = 0) ∧ (∀ r ≥ b, χ r = 1)

def step (a b r : ℝ) : ℝ := Real.smoothTransition ((r-a)/(b-a))
def width (M R ε : ℝ) : ℝ := min ((R-2*M)/8) (ε*(R-2*M)/(16*R))

def estimates (M R a b C : ℝ) (χ : ℝ → ℝ) : Prop :=
  (∀ r : ℝ, 0 < F M χ r ∧ 1 ≤ P C χ r ∧ 0 < optical M C χ r) ∧
  Continuous (optical M C χ) ∧
  0 < flight M R C χ ∧
  flight M R C χ ≤ 2*a/C + 2*(R-a)*a/(a-2*M) ∧
  ∀ E : ℝ, 0 < E →
    Integrable (radialWeight E C χ) ∧
    (∀ s : ℝ, |s| < a ∨ b < |s| → radialWeight E C χ s = 0) ∧
    (∫ s : ℝ, radialWeight E C χ s) =
      -4*E * (∫ r in a..b, deriv (invP C χ) r / r) ∧
    (∫ s : ℝ, radialWeight E C χ s) ≤ -4*E*(1-1/C)/b ∧
    -4*E*(1-1/C)/b < 0

/- No monotonicity is needed for the curvature deficit. This theorem
   concerns the optical and affine integrals, not global achronality. -/
theorem arbitrarily_short (M R : ℝ) (hM : 0 < M) (hR : 2*M < R) :
    (∀ a b C χ, admissible M R a b C χ → estimates M R a b C χ) ∧
    (∀ ε : ℝ, 0 < ε →
      let a := R - width M R ε
      let b := R - width M R ε / 2
      let C := 2 + 8*R/ε
      admissible M R a b C (step a b) ∧ Monotone (step a b) ∧
      estimates M R a b C (step a b) ∧
      flight M R C (step a b) < min ε (2*R)) := by
  sorry

end
end FastShell
