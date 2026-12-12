import Mathlib

open MeasureTheory Filter Topology

namespace EffCouplingRipple

/-- Linearised `N = ρ + p` of the classical part about closed de Sitter space `a = cosh(ht)/h`
(divided by 2): `𝓛y = α (ÿ + 3h tanh(ht) ẏ + 4h² (1 - 2 tanh²(ht)) y) - F₀ y`, where `y` is the
first-order `Y = Ḣ - 1/a²` and `F₀ = 1 - (2β + 4α) h²` the effective coupling of de Sitter. -/
noncomputable def Lin (α F0 h : ℝ) (y y1 y2 : ℝ → ℝ) (t : ℝ) : ℝ :=
  α * (y2 t + 3 * h * Real.tanh (h * t) * y1 t + 4 * h ^ 2 * (1 - 2 * Real.tanh (h * t) ^ 2) * y t)
    - F0 * y t

/-- **Kernel of the closed-FRW ripple counterexample to the effective-coupling rescue.**
(I) Exact identity. Along an affinely parametrised null geodesic let `r = R_kk`, `F` the effective
coupling and `f1 = d/dl (1 - (α/3)R)`. If the classical part has `S_cl,kk ≡ 0` on the geodesic
(null-null field equation `F·r = f''`), `f1 → 0` at both ends and the integrals converge, then
`∫ F r = 0`, hence `F₀ ∫ r = -∫ (F - F₀) r` for every constant `F₀`: the ANEC integral is of second
order in the deviation from a solution with constant `F`.
(II) First order about closed de Sitter. For every perturbation `y` whose boundary term vanishes,
`∫ sech(ht)·𝓛y dt = -F₀ ∫ sech(ht)·y dt`; so if `𝓛y ≥ 0` (null energy condition at first order) and
`F₀ > 0` then `∫ sech(ht)·y dt ≤ 0`.
(III) With `y = ξ̈ + 2h² sech²(ht) ξ` (the first-order `Y` of `a = (cosh(ht)/h)(1 + ξ)`),
`∫ sech(ht)·y dt = h² ∫ sech(ht)·ξ dt`; the first-order change of the conformal diameter
`L = ∫ dt/a` is `-h ∫ sech(ht) ξ dt`, so by (II) it is non-negative: no first-order violation. -/
theorem ripple_kernel :
    (∀ (F f1 r : ℝ → ℝ) (F0 : ℝ), (∀ l, HasDerivAt f1 (F l * r l) l) →
      Tendsto f1 atTop (𝓝 0) → Tendsto f1 atBot (𝓝 0) →
      Integrable (fun l => F l * r l) → Integrable r →
      (∫ l, F l * r l) = 0 ∧ F0 * ∫ l, r l = -∫ l, (F l - F0) * r l) ∧
    (∀ (α F0 h : ℝ) (y y1 y2 : ℝ → ℝ), (∀ t, HasDerivAt y (y1 t) t) →
      (∀ t, HasDerivAt y1 (y2 t) t) →
      Tendsto (fun t => (y1 t + 4 * h * (Real.tanh (h * t) * y t)) / Real.cosh (h * t))
        atTop (𝓝 0) →
      Tendsto (fun t => (y1 t + 4 * h * (Real.tanh (h * t) * y t)) / Real.cosh (h * t))
        atBot (𝓝 0) →
      Integrable (fun t => y t / Real.cosh (h * t)) →
      Integrable (fun t => (y2 t + 3 * h * Real.tanh (h * t) * y1 t
        + 4 * h ^ 2 * (1 - 2 * Real.tanh (h * t) ^ 2) * y t) / Real.cosh (h * t)) →
      (∫ t, Lin α F0 h y y1 y2 t / Real.cosh (h * t)) = -F0 * ∫ t, y t / Real.cosh (h * t) ∧
      ((∀ t, 0 ≤ Lin α F0 h y y1 y2 t) → 0 < F0 → ∫ t, y t / Real.cosh (h * t) ≤ 0)) ∧
    (∀ (h : ℝ) (ξ ξ1 ξ2 : ℝ → ℝ), (∀ t, HasDerivAt ξ (ξ1 t) t) → (∀ t, HasDerivAt ξ1 (ξ2 t) t) →
      Tendsto (fun t => (ξ1 t + h * (Real.tanh (h * t) * ξ t)) / Real.cosh (h * t)) atTop (𝓝 0) →
      Tendsto (fun t => (ξ1 t + h * (Real.tanh (h * t) * ξ t)) / Real.cosh (h * t)) atBot (𝓝 0) →
      Integrable (fun t => ξ t / Real.cosh (h * t)) →
      Integrable (fun t => (ξ2 t + 2 * h ^ 2 / Real.cosh (h * t) ^ 2 * ξ t) / Real.cosh (h * t)) →
      (∫ t, (ξ2 t + 2 * h ^ 2 / Real.cosh (h * t) ^ 2 * ξ t) / Real.cosh (h * t))
        = h ^ 2 * ∫ t, ξ t / Real.cosh (h * t)) := by
  sorry

end EffCouplingRipple
