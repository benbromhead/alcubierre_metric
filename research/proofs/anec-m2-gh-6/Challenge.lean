import Mathlib

open Real Filter Topology Set

noncomputable section
namespace ClosedRigid

/-! Closed (`k = +1`) FRW universe `-dt² + a(t)² dΩ₃²` in conformal time `η` (`dη = dt/a`), with
`v = 1/a` and jets `v1 = v'`, `v2 = v''`, `v3 = v'''` (`' = d/dη`). Then `H = ȧ/a = -v'`. -/

/-- `Y = Ḣ - 1/a² = -v (v'' + v)`. On a radial null geodesic `R_kk = -2 Y (k^t)²`. -/
def Yc (v v2 : ℝ → ℝ) (η : ℝ) : ℝ := -(v η * (v2 η + v η))

/-- `X = H² + 1/a² = v'² + v²`. -/
def Xc (v v1 : ℝ → ℝ) (η : ℝ) : ℝ := v1 η ^ 2 + v η ^ 2

/-- `r = (Ẏ + 4 H Y)/a = v² Y' - 4 v v' Y`, with `Y' = -v' (v'' + v) - v (v''' + v')`. -/
def rc (v v1 v2 v3 : ℝ → ℝ) (η : ℝ) : ℝ :=
  v η ^ 2 * (-(v1 η * (v2 η + v η)) - v η * (v3 η + v1 η)) - 4 * v η * v1 η * Yc v v2 η

/-- `N = (ρ + p)` of the classical part `S_cl = Ein - T^Q[α, β]` of the anomaly model on closed FRW:
`N = -2 F Y + 2 α r'`, `F = 1 - (2β + 4α) X - 2α Y`. NEC of `S_cl` is `N ≥ 0`. -/
def Nc (α β : ℝ) (v v1 v2 v3 : ℝ → ℝ) (η : ℝ) : ℝ :=
  -2 * (1 - (2 * β + 4 * α) * Xc v v1 η - 2 * α * Yc v v2 η) * Yc v v2 η
    + 2 * α * deriv (rc v v1 v2 v3) η

/-- The monotone quantity `𝔅 = 2α r + 2 (v v' + tan η · v²)
+ 2 (2β + 4α) (-(1/3) v v'³ - v³ v' - (tan³ η / 3 + tan η) v⁴)`. -/
def Bc (α β : ℝ) (v v1 v2 v3 : ℝ → ℝ) (η : ℝ) : ℝ :=
  2 * α * rc v v1 v2 v3 η + 2 * (v η * v1 η + tan η * v η ^ 2)
    + 2 * (2 * β + 4 * α) *
      (-(1 / 3) * v η * v1 η ^ 3 - v η ^ 3 * v1 η - (tan η ^ 3 / 3 + tan η) * v η ^ 4)

/-- **Closed-FRW rigidity for `α ≤ 0` (every `β ≤ -2α`; larger `β` under a curvature bound).**
Let `(p, q) ⊆ (-π/2, π/2)` be the conformal-time interval of a closed FRW universe (conformal
height `L = q - p ≤ π`), `v = 1/a` with jets `v1, v2, v3` on it, `v3` differentiable. Assume `α ≤ 0`,
the pointwise bound `(2β + 4α) Ξ < 3` with `Ξ = (v' - v tan η)² + 2 v² tan² η + 6 v²`
(automatic when `2β + 4α ≤ 0`: clause (5); on de Sitter space `Ξ = 6 h²`), the null energy
condition for the classical part (`N ≥ 0` on `(p, q)`), and that the boundary quantity `𝔅` tends to
`0` at both ends (true when `a → ∞` with `H`, `Y`, `Ẏ` bounded). Then
(1) `v' + v tan η = 0` and `Y = 0` on `(p, q)` (so `R_kk = 0` on every radial null geodesic: the
ANEC integral is `0`);
(2) `v = h cos η` on `(p, q)` for a constant `h` (de Sitter space, `a = 1/(h cos η)`);
(3), (4) if `q < π/2` and `v → 0` at `q` (as it must when `a → ∞`), then `v = 0` on `(p, q)`: no
such universe exists; likewise at `p` if `-π/2 < p`. In particular none exists with `L < π`.
Second conjunct, non-vacuity: closed de Sitter space `v = h cos η` has `N = 0` everywhere and
`𝔅 = 0` wherever `cos η ≠ 0`.
Third conjunct (5): for `2β + 4α ≤ 0` the bound `(2β + 4α) Ξ < 3` holds for all values. -/
theorem closed_rigid :
    (∀ (α β p q : ℝ) (v v1 v2 v3 : ℝ → ℝ), α ≤ 0 →
      -(π / 2) ≤ p → p < q → q ≤ π / 2 →
      (∀ η ∈ Ioo p q, (2 * β + 4 * α) *
        ((v1 η - v η * tan η) ^ 2 + 2 * v η ^ 2 * tan η ^ 2 + 6 * v η ^ 2) < 3) →
      (∀ η ∈ Ioo p q, HasDerivAt v (v1 η) η) →
      (∀ η ∈ Ioo p q, HasDerivAt v1 (v2 η) η) →
      (∀ η ∈ Ioo p q, HasDerivAt v2 (v3 η) η) →
      (∀ η ∈ Ioo p q, DifferentiableAt ℝ v3 η) →
      (∀ η ∈ Ioo p q, 0 ≤ Nc α β v v1 v2 v3 η) →
      Tendsto (Bc α β v v1 v2 v3) (𝓝[>] p) (𝓝 0) →
      Tendsto (Bc α β v v1 v2 v3) (𝓝[<] q) (𝓝 0) →
      (∀ η ∈ Ioo p q, v1 η + v η * tan η = 0 ∧ Yc v v2 η = 0) ∧
      (∃ h : ℝ, ∀ η ∈ Ioo p q, v η = h * cos η) ∧
      (q < π / 2 → Tendsto v (𝓝[<] q) (𝓝 0) → ∀ η ∈ Ioo p q, v η = 0) ∧
      (-(π / 2) < p → Tendsto v (𝓝[>] p) (𝓝 0) → ∀ η ∈ Ioo p q, v η = 0)) ∧
    (∀ (α β h η : ℝ),
      Nc α β (fun s => h * cos s) (fun s => -(h * sin s)) (fun s => -(h * cos s))
        (fun s => h * sin s) η = 0 ∧
      (cos η ≠ 0 →
        Bc α β (fun s => h * cos s) (fun s => -(h * sin s)) (fun s => -(h * cos s))
          (fun s => h * sin s) η = 0)) ∧
    (∀ (α β a b t : ℝ), 2 * β + 4 * α ≤ 0 →
      (2 * β + 4 * α) * ((b - a * t) ^ 2 + 2 * a ^ 2 * t ^ 2 + 6 * a ^ 2) < 3) := by
  sorry

end ClosedRigid
