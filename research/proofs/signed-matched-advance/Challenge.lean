import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Tactic

open Filter MeasureTheory Set Topology

namespace SignedShell

/-- At zero amplitude, x = δm/r, j = δm'/r, q = δP,
    z = r δ(u-U+z_radial-T)/3. -/
structure Jet (a R : ℝ) (x j q z : ℝ → ℝ) : Prop where
  left : x a = 0
  lapse : q R = 0
  massDer : ∀ r ∈ Ioo a R, HasDerivAt x (j r - x r / r) r
  lapseDer : ∀ r ∈ Ioo a R, HasDerivAt q (j r + x r / r) r
  weyl : ∀ r ∈ Ioo a R, z r = j r - 3 * x r / r

/-- The profiles are scaled by amplitude; joint continuity may use extensions
    off the physical rectangle. M is the exterior mass and rho the half-time. -/
structure Matched (a R c : ℝ) (x j q z : ℝ → ℝ → ℝ) (M rho : ℝ → ℝ) : Prop where
  cx : Continuous (Function.uncurry x)
  cj : Continuous (Function.uncurry j)
  cq : Continuous (Function.uncurry q)
  cz : Continuous (Function.uncurry z)
  cp : ∀ e r, 0 < 1 + e * q e r
  cf : ∀ e r, 0 < 1 - 2 * e * x e r
  jet : Jet a R (x 0) (j 0) (q 0) (z 0)
  exactData : ∀ᶠ e in 𝓝[>] (0 : ℝ),
    x e a = 0 ∧ q e R = 0 ∧ M e = e * R * x e R ∧
    (∀ r ∈ Ioo a R, HasDerivAt (x e) (j e r - x e r / r) r) ∧
    M e / e^2 = -8 * c * (x e R)^2 / R +
      (∫ r in a..R, -2 * q e r * r * j e r - 6 * c * (1 + e * q e r) * (z e r)^2) ∧
    (rho e - R) / e = -a * q e a / (1 + e * q e a) +
      (∫ r in a..R, (2 * (1 + e * q e r) * x e r - q e r) /
        ((1 + e * q e r) * (1 - 2 * e * x e r)))

/-- Limits do not require a shape sign. The strict branch compares the
    full diameter time against 2R - 2M in infinity-normalized coordinates. -/
theorem signedAdvance (a R c : ℝ) (ha : 0 < a) (hR : a < R) (hc : 0 < c)
    (x j q z : ℝ → ℝ → ℝ) (M rho : ℝ → ℝ) (h : Matched a R c x j q z M rho) :
    x 0 R = 0 ∧
    Tendsto (fun e => M e / e^2) (𝓝[>] 0)
      (𝓝 (3 * (∫ r in a..R, (x 0 r)^2) - 6 * c * (∫ r in a..R, (j 0 r)^2))) ∧
    Tendsto (fun e => (rho e - R) / e) (𝓝[>] 0) (𝓝 (3 * ∫ r in a..R, x 0 r)) ∧
    ((∀ r ∈ Icc a R, x 0 r ≤ 0) → (∃ r ∈ Ioo a R, x 0 r < 0) →
      2 * c * (∫ r in a..R, (j 0 r)^2) < (∫ r in a..R, (x 0 r)^2) →
      ∀ᶠ e in 𝓝[>] (0 : ℝ), 0 < M e ∧ 2 * rho e < 2 * R - 2 * M e) := by
  sorry

end SignedShell
