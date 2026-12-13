import Mathlib

/-- Areal parametrization of the spherical optical equations: L=ds/dr, b=dm/dr,
u=dL/dr, W=N²/r², X=1/q, J=r⁴ dW/ds and j=dJ/dr. -/
structure DecArealData (R M : ℝ) (m b L u X W J j : ℝ → ℝ) : Prop where
  hM : 0 < M
  outside : 2 * M < R
  center : m 0 = 0
  fluxCenter : J 0 = 0
  mass : m R = M
  slope : L R = 1
  anchor : X R = 1 / R
  potential : W R = 1 / R ^ 2 - 2 * M / R ^ 3
  flux : J R = -2 * R + 6 * M
  positive : ∀ r ∈ Set.Icc 0 R, 0 < L r
  dm : ∀ r ∈ Set.Icc 0 R, HasDerivAt m (b r) r
  dL : ∀ r ∈ Set.Icc 0 R, HasDerivAt L (u r) r
  dJ : ∀ r ∈ Set.Icc 0 R, HasDerivAt J (j r) r
  dX : ∀ r ∈ Set.Ioc 0 R, HasDerivAt X (-L r / r ^ 2) r
  dW : ∀ r ∈ Set.Ioc 0 R, HasDerivAt W (L r * J r / r ^ 4) r
  closure : ∀ r ∈ Set.Ioo 0 R,
    J r = 2 * L r * (3 * m r - r) + 2 * r * (r - 2 * m r) * u r - 2 * r * L r * b r
  density : ∀ r ∈ Set.Ioo 0 R, 0 ≤ b r
  radial : ∀ r ∈ Set.Ioo 0 R, 0 ≤ u r
  angular : ∀ r ∈ Set.Ioo 0 R, -2 * L r ≤ j r

theorem staticDecOpticalDeficit (R M : ℝ) (m b L u X W J j : ℝ → ℝ)
    (h : DecArealData R M m b L u X W J j)
    (tangentialUpper : ∀ r ∈ Set.Ioo 0 R, j r ≤ L r * (8 * b r - 2)) :
    (∃ r ∈ Set.Ioc 0 R, 7 ≤ 6 * R * X r) ∧
    (∀ r ∈ Set.Ioc 0 R, 1 / R ≤ X r ∧
      (7 ≤ 6 * R * X r → 2 * M / (77 * R ^ 3) ≤ X r ^ 2 - 2 * M / R ^ 3 - W r)) := by sorry
