import Mathlib

open Real Filter Topology

noncomputable section
namespace ClosedComplete

/-! ### Closed FRW universes `g = −dt² + a(t)² dΩ₃²` on `ℝ × S³`
`S³ = {y ∈ ℝ⁴ : |y| = 1}` with the round metric induced from `ℝ⁴`; `t` is cosmic time and `a` is
any differentiable scale factor. Curves are written `l ↦ (t l, y l)` with `y l ∈ S³`. -/

/-- `p` lies on the unit sphere `S³ ⊂ ℝ⁴`. -/
def OnS3 (p : Fin 4 → ℝ) : Prop := ∑ k, p k ^ 2 = 1

/-- `l ↦ (t l, y l)` is an affinely parametrised geodesic of `−dt² + a(t)² dΩ₃²` defined for every
real value of the affine parameter `l` (complete in both directions). Geodesic equations in ambient
form: `ẗ = −a a′(t) |ẏ|²` (from `Γ^t_ij = a a′ h_ij`) and, for the `S³` part,
`ÿ = −2 (a′/a)(t) ṫ ẏ − |ẏ|² y` (the term `−|ẏ|² y` is the normal part of `ÿ` for a curve on the
unit sphere, so the tangential acceleration is `−2 (a′/a) ṫ ẏ`, i.e. `Γ^i_{tj} = (a′/a) δ^i_j`
plus the Levi-Civita connection of the round sphere). -/
def IsCompleteGeodS3 (a : ℝ → ℝ) (t : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ) : Prop :=
  ∀ l : ℝ, OnS3 (y l) ∧ DifferentiableAt ℝ t l ∧ (∀ k, DifferentiableAt ℝ (fun s => y s k) l) ∧
    HasDerivAt (deriv t) (-(a (t l) * deriv a (t l) * ∑ k, deriv (fun s => y s k) l ^ 2)) l ∧
    ∀ k, HasDerivAt (fun s => deriv (fun s => y s k) s)
      (-(2 * (deriv a (t l) / a (t l)) * deriv t l * deriv (fun s => y s k) l)
        - (∑ j, deriv (fun s => y s j) l ^ 2) * y l k) l

/-- **Causal geodesic completeness** of `−dt² + a(t)² dΩ₃²` on `ℝ × S³`: through every point
`(t₀, p)` and every non-zero causal tangent vector `(τ₀, v)` (`v` tangent to `S³` at `p`,
`a(t₀)² |v|² ≤ τ₀²`, `τ₀ ≠ 0`; equality = null) there is a geodesic defined on all of `ℝ`. -/
def CausallyComplete (a : ℝ → ℝ) : Prop :=
  ∀ (t₀ τ₀ : ℝ) (p v : Fin 4 → ℝ), OnS3 p → ∑ k, p k * v k = 0 → τ₀ ≠ 0 →
    a t₀ ^ 2 * ∑ k, v k ^ 2 ≤ τ₀ ^ 2 →
    ∃ (t : ℝ → ℝ) (y : ℝ → Fin 4 → ℝ), IsCompleteGeodS3 a t y ∧ t 0 = t₀ ∧ y 0 = p ∧
      deriv t 0 = τ₀ ∧ ∀ k, deriv (fun s => y s k) 0 = v k

/-- `tanh (h t)`, written as in the FEFF2 projects. -/
def Th (h t : ℝ) : ℝ := Real.sinh (h * t) / Real.cosh (h * t)

/-- `q(T) = 50 − 18T² + 4T⁴ − 3T⁶` (the polynomial `qP` of `anec-effective-coupling-counterexample`). -/
def qW (T : ℝ) : ℝ := 50 - 18 * T ^ 2 + 4 * T ^ 4 - 3 * T ^ 6

/-- The scale factor of the FEFF2 witness `a(t) = (125/(3c)) cosh(ct) / q(tanh ct)` (`aW` of
`anec-effective-coupling-counterexample`, with `qP.eval` written out). -/
def aW (c : ℝ) : ℝ → ℝ := fun t => 125 / (3 * c) * Real.cosh (c * t) / qW (Th c t)

/-- **Closed universes with a scale factor bounded away from zero are causally geodesically
complete; in particular the FEFF2 universe is.**
(1) For every differentiable `a` with `a ≥ m₀ > 0` on `ℝ`, the closed FRW universe
`−dt² + a(t)² dΩ₃²` on `ℝ × S³` is causally (null and timelike) geodesically complete.
(2) The FEFF2 scale factor `aW c` (`c > 0`) is differentiable and `aW c t ≥ 5/(6c)` for all `t`.
(3) Hence the FEFF2 universe `−dt² + (aW c)(t)² dΩ₃²` is causally geodesically complete. -/
theorem closed_complete :
    (∀ (a : ℝ → ℝ) (m₀ : ℝ), Differentiable ℝ a → 0 < m₀ → (∀ t, m₀ ≤ a t) →
      CausallyComplete a) ∧
    (∀ c : ℝ, 0 < c → Differentiable ℝ (aW c) ∧ ∀ t, 5 / (6 * c) ≤ aW c t) ∧
    (∀ c : ℝ, 0 < c → CausallyComplete (aW c)) := by
  sorry

end ClosedComplete
