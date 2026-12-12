import Mathlib

open Real

noncomputable section
namespace SmallComplete

/-- **Small curvature on a full null hyperplane: Riccati–Hamilton–Jacobi rigidity, and achronal ANEC
for the conformal-anomaly model with `α = 0`.**
Setting (bridge by hand + computer algebra, not certified here): `g = ψ⁻² η` with
`η = -2 ds du + dx² + dy²` on all of `ℝ⁴`, the null hyperplane `u = const` with coordinates
`(s, x, y)`, its generators `x, y = const` with affinely parametrised tangent `k = ψ² ∂_s`.
For every conformally flat metric of this form and every `α, β` the exact identity
`S_cl(k, k) = (f - 2βτ) κ - f'' + 4 β ψ⁴ (ψ_sx² + ψ_sy²)` holds, where `S_cl = G - T^Q[α, β]`,
`κ = R_kk = 2 ψ³ ψ_ss`, `f = 1 - (α/3) R`, `' = ψ² ∂_s`, `τ` the screen trace of the Schouten
tensor. For `α = 0` the null energy condition of the classical part in the direction `k` reads
`0 ≤ 2 F ψ³ ψ_ss + 4 β ψ⁴ (ψ_sx² + ψ_sy²)` with `F = 1 - 2βτ` (the hypothesis of (2)).
(1) Rigidity: a bounded, jointly continuous function `χ` on `ℝ × ℝ²` with partial derivatives
`χs, χx, χy` that satisfies `χs ≤ -c χ² + C (χx² + χy²)` everywhere (`c > 0`, `C ≥ 0`) vanishes
identically.
(2) `α = 0`, every `β`: if `m ≤ ψ ≤ M` (`m > 0`), `|ψ_s|, |ψ_x|, |ψ_y| ≤ K`, `F ≥ F0 > 0` and the
null energy condition of the classical part holds in the direction `k` at every point of the
hyperplane, then `ψ_s = ψ_ss = 0` on the whole hyperplane: `R_kk = 0` on every generator, so the
ANEC integral of every generator vanishes.
(3) The boundedness in (1) cannot be dropped: `χ = eˣ` satisfies the inequality with `c = 1`,
`C = 2` (transverse exponential growth, the mechanism of the tube and pinched-region witnesses). -/
theorem small_complete_alpha_zero :
    -- (1) Riccati–Hamilton–Jacobi rigidity on a full null hyperplane
    (∀ (c C B : ℝ) (χ χs χx χy : ℝ → ℝ → ℝ → ℝ), 0 < c → 0 ≤ C →
      Continuous (fun p : ℝ × ℝ × ℝ => χ p.1 p.2.1 p.2.2) →
      (∀ s x y, HasDerivAt (fun t => χ t x y) (χs s x y) s) →
      (∀ s x y, HasDerivAt (fun t => χ s t y) (χx s x y) x) →
      (∀ s x y, HasDerivAt (fun t => χ s x t) (χy s x y) y) →
      (∀ s x y, |χ s x y| ≤ B) →
      (∀ s x y, χs s x y ≤ -c * χ s x y ^ 2 + C * (χx s x y ^ 2 + χy s x y ^ 2)) →
      ∀ s x y, χ s x y = 0) ∧
    -- (2) α = 0: the conformal factor is constant along every generator of the hyperplane
    (∀ (β m M K F0 : ℝ) (ψ ψs ψss ψx ψy ψsx ψsy F : ℝ → ℝ → ℝ → ℝ), 0 < m → 0 < F0 →
      Continuous (fun p : ℝ × ℝ × ℝ => ψ p.1 p.2.1 p.2.2) →
      Continuous (fun p : ℝ × ℝ × ℝ => ψs p.1 p.2.1 p.2.2) →
      (∀ s x y, HasDerivAt (fun t => ψ t x y) (ψs s x y) s) →
      (∀ s x y, HasDerivAt (fun t => ψs t x y) (ψss s x y) s) →
      (∀ s x y, HasDerivAt (fun t => ψ s t y) (ψx s x y) x) →
      (∀ s x y, HasDerivAt (fun t => ψ s x t) (ψy s x y) y) →
      (∀ s x y, HasDerivAt (fun t => ψs s t y) (ψsx s x y) x) →
      (∀ s x y, HasDerivAt (fun t => ψs s x t) (ψsy s x y) y) →
      (∀ s x y, m ≤ ψ s x y ∧ ψ s x y ≤ M) →
      (∀ s x y, |ψs s x y| ≤ K ∧ |ψx s x y| ≤ K ∧ |ψy s x y| ≤ K) →
      (∀ s x y, F0 ≤ F s x y) →
      (∀ s x y, 0 ≤ 2 * F s x y * ψ s x y ^ 3 * ψss s x y
          + 4 * β * ψ s x y ^ 4 * (ψsx s x y ^ 2 + ψsy s x y ^ 2)) →
      ∀ s x y, ψs s x y = 0 ∧ ψss s x y = 0) ∧
    -- (3) boundedness is necessary in (1)
    (∃ χ χs χx χy : ℝ → ℝ → ℝ → ℝ,
      Continuous (fun p : ℝ × ℝ × ℝ => χ p.1 p.2.1 p.2.2) ∧
      (∀ s x y, HasDerivAt (fun t => χ t x y) (χs s x y) s) ∧
      (∀ s x y, HasDerivAt (fun t => χ s t y) (χx s x y) x) ∧
      (∀ s x y, HasDerivAt (fun t => χ s x t) (χy s x y) y) ∧
      (∀ s x y, χs s x y ≤ -1 * χ s x y ^ 2 + 2 * (χx s x y ^ 2 + χy s x y ^ 2)) ∧
      χ 0 0 0 ≠ 0) := by
  sorry

end SmallComplete
