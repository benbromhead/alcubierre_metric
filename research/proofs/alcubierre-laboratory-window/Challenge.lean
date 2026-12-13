import Mathlib

noncomputable section
open Set
namespace LabWindow

-- Dimensionless variables x = mL, t = T/L. R z y is L² Ric(K,K) at normal
-- displacement Ly. The index input is on the clipped chord, not an extension.
def taperSq (x z : ℝ) := (1 - x * z / 2) ^ 2

def Index (R : ℝ → ℝ → ℝ) (x t : ℝ) : Prop :=
  0 < x ∧ 0 < t ∧ x * t ≤ 2 ∧ ContinuousOn (fun z => R z 0) (Icc 0 t) ∧
  x ≤ ∫ z in (0 : ℝ)..t, taperSq x z * (-R z 0)

-- Only the density w = χ² on [-1,1] is used. No truncated moments are assumed.
def Density (w : ℝ → ℝ) : Prop :=
  ContinuousOn w (Icc (-1) 1) ∧ (∀ r ∈ Icc (-1) 1, 0 ≤ w r) ∧
  (∫ r in (-1 : ℝ)..1, w r) = 1

def Centered (w : ℝ → ℝ) : Prop := (∫ r in (-1 : ℝ)..1, w r * r) = 0

def moment (w : ℝ → ℝ) := ∫ r in (-1 : ℝ)..1, w r * r ^ 2

def UpperSecond (f : ℝ → ℝ) (d B : ℝ) : Prop :=
  ∀ s ∈ Icc (-d) d, DifferentiableAt ℝ f s ∧ DifferentiableAt ℝ (deriv f) s ∧
    deriv (deriv f) s ≤ B

-- U z s is the point sampler's dimensionless Ricci projection at proper time Ls.
def Points (w : ℝ → ℝ) (R U : ℝ → ℝ → ℝ) (t q h A : ℝ) : Prop :=
  ∀ z ∈ Icc 0 t, U z 0 = R z 0 ∧ UpperSecond (U z) 1 A ∧
    ∀ ρ ∈ Ioc (0 : ℝ) 1,
      (∫ r in (-1 : ℝ)..1, w r * (-U z (ρ * r))) ≤ h + q / ρ ^ 4

def Normal (R : ℝ → ℝ → ℝ) (t δ D₁ D₂ : ℝ) : Prop :=
  ContinuousOn (Function.uncurry R) (Icc 0 t ×ˢ Icc (-δ) δ) ∧
  ContinuousOn (fun z => deriv (R z) 0) (Icc 0 t) ∧
  ∀ z ∈ Icc 0 t, |deriv (R z) 0| ≤ D₁ ∧ UpperSecond (R z) δ D₂

def Windows (w : ℝ → ℝ) (R : ℝ → ℝ → ℝ) (x t q h δ : ℝ) : Prop :=
  ∀ ε ∈ Ioc (0 : ℝ) δ, ∀ c ∈ Icc 1 (t - 1),
    (∫ r in (-1 : ℝ)..1, w r * taperSq x (c + r) * (-R (c + r) (ε * r))) ≤
      q / ε + h * (∫ r in (-1 : ℝ)..1, w r * taperSq x (c + r))

-- Positive small-q arm of (8), δ = ε₀, a₀ = moment w * A / 2. No upper bound
-- on h. Conditional only: no derivation of the optical index, either timelike
-- sampling inequality, or the geometric constants. No windows for t ≤ 2.
def SlidingWindowBound : Prop :=
  ∀ (w : ℝ → ℝ) (R U : ℝ → ℝ → ℝ) (x t q h δ A D₁ D₂ : ℝ),
    0 < δ → δ ≤ 1 → 0 < q → q ≤ δ ^ 3 → 0 ≤ h → 0 ≤ A → 0 ≤ D₁ → 0 ≤ D₂ →
    Density w → Centered w → Index R x t → Points w R U t q h A →
    (2 < t → Normal R t δ D₁ D₂ ∧ Windows w R x t q h δ) →
    x ≤ (2 * (1 + moment w * A / 2 + D₁) + Real.sqrt (2 + moment w * D₂ / 3)) *
      q ^ (1 / 3 : ℝ) + Real.sqrt (2 * h / 3)

theorem sliding_window_bound : SlidingWindowBound := by
  sorry

end LabWindow
end
