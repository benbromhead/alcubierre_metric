import Mathlib

open Real Filter Topology Set

noncomputable section
namespace ClosedRigid2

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

/-- `w = v' + v tan η` in jet variables `a = v`, `b = v'`, `t = tan η`. -/
def wj (a b t : ℝ) : ℝ := b + a * t

/-- The bracket `Q_s` (with `A = -α`, `c = 2β + 4α`):
`Q_s = 1 - (2c - 2As) v² - (2c - 2As(1-s)) v² tan² η + (4c/3 + 4As) v w tan η - (c/3) w²`. -/
def Qs (α β s a b t : ℝ) : ℝ :=
  1 - (2 * (2 * β + 4 * α) + 2 * α * s) * a ^ 2
    - (2 * (2 * β + 4 * α) + 2 * α * s * (1 - s)) * a ^ 2 * t ^ 2
    + (4 * (2 * β + 4 * α) / 3 - 4 * α * s) * a * wj a b t * t
    - (2 * β + 4 * α) / 3 * wj a b t ^ 2

/-- The Hardy-improved monotone quantity `𝔅_s = 𝔅 + 4 A s v² w² tan η` (`A = -α`). -/
def B2 (α β s : ℝ) (v v1 v2 v3 : ℝ → ℝ) (η : ℝ) : ℝ :=
  Bc α β v v1 v2 v3 η - 4 * α * s * (v η ^ 2 * (v1 η + v η * tan η) ^ 2 * tan η)

/-- **Closed-FRW rigidity with the Hardy-improved monotone quantity** (extends `anec-m2-gh-6`).
Closed FRW universe in conformal time `η`, `v = 1/a` with jets `v1, v2, v3` on `(p, q) ⊆ [-π/2, π/2]`
(conformal height `≤ π`), `A = -α ≥ 0`, `c = 2β + 4α`, `w = v' + v tan η`, `s` any real parameter.
Exact identity behind clause (1): `𝔅_s' = N + 2 w² Q_s + 4A (Y - s v w tan η)²`.
(1) If `α ≤ 0`, `Q_s > 0` on `(p, q)`, the classical part obeys the null energy condition (`N ≥ 0`)
and `𝔅_s → 0` at both ends, then `w = 0` and `Y = 0` on `(p, q)`, `v = h cos η` (de Sitter), and if
`q < π/2` (or `-π/2 < p`) and `v → 0` there, then `v = 0`: no such universe.
(2) Non-vacuity: de Sitter `v = h cos η` has `N = 0`, and `𝔅_s = 0` wherever `cos η ≠ 0`.
(3) `s = 0` is the bracket of `anec-m2-gh-6`: `Q_0 = 1 - (c/3) Ξ`, `Ξ = (v' - v tan η)² + 2 v² tan² η + 6 v²`.
(4) Sufficient condition from a bound on `X = v'² + v²` alone: if `d = 6As - 2As² - c > 0`,
`2c - 2As ≤ K`, `(c/3) d + (c/3 + 2As)² ≤ K d` and `K X < 1`, then `Q_s > 0`.
(5) Sufficient condition from bounds on `X` and `σ² = v² (1 + tan² η)` (`s = 1/2`): if `α ≤ 0`,
`c ≥ (9/8) A`, `X ≤ S`, `σ² ≤ S` and `(2c - A/2) S < 1`, then `Q_{1/2} > 0`. -/
theorem closed_rigid2 :
    (∀ (α β s p q : ℝ) (v v1 v2 v3 : ℝ → ℝ), α ≤ 0 →
      -(π / 2) ≤ p → p < q → q ≤ π / 2 →
      (∀ η ∈ Ioo p q, 0 < Qs α β s (v η) (v1 η) (tan η)) →
      (∀ η ∈ Ioo p q, HasDerivAt v (v1 η) η) →
      (∀ η ∈ Ioo p q, HasDerivAt v1 (v2 η) η) →
      (∀ η ∈ Ioo p q, HasDerivAt v2 (v3 η) η) →
      (∀ η ∈ Ioo p q, DifferentiableAt ℝ v3 η) →
      (∀ η ∈ Ioo p q, 0 ≤ Nc α β v v1 v2 v3 η) →
      Tendsto (B2 α β s v v1 v2 v3) (𝓝[>] p) (𝓝 0) →
      Tendsto (B2 α β s v v1 v2 v3) (𝓝[<] q) (𝓝 0) →
      (∀ η ∈ Ioo p q, v1 η + v η * tan η = 0 ∧ Yc v v2 η = 0) ∧
      (∃ h : ℝ, ∀ η ∈ Ioo p q, v η = h * cos η) ∧
      (q < π / 2 → Tendsto v (𝓝[<] q) (𝓝 0) → ∀ η ∈ Ioo p q, v η = 0) ∧
      (-(π / 2) < p → Tendsto v (𝓝[>] p) (𝓝 0) → ∀ η ∈ Ioo p q, v η = 0)) ∧
    (∀ (α β s h η : ℝ),
      Nc α β (fun x => h * cos x) (fun x => -(h * sin x)) (fun x => -(h * cos x))
        (fun x => h * sin x) η = 0 ∧
      (cos η ≠ 0 →
        B2 α β s (fun x => h * cos x) (fun x => -(h * sin x)) (fun x => -(h * cos x))
          (fun x => h * sin x) η = 0)) ∧
    (∀ (α β a b t : ℝ), Qs α β 0 a b t =
      1 - (2 * β + 4 * α) / 3 * ((b - a * t) ^ 2 + 2 * a ^ 2 * t ^ 2 + 6 * a ^ 2)) ∧
    (∀ (α β s K a b t : ℝ),
      0 < -6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α) →
      2 * (2 * β + 4 * α) + 2 * α * s ≤ K →
      (2 * β + 4 * α) / 3 * (-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α))
        + ((2 * β + 4 * α) / 3 - 2 * α * s) ^ 2 ≤
        K * (-6 * α * s + 2 * α * s ^ 2 - (2 * β + 4 * α)) →
      K * (b ^ 2 + a ^ 2) < 1 → 0 < Qs α β s a b t) ∧
    (∀ (α β S a b t : ℝ), α ≤ 0 → 9 / 8 * (-α) ≤ 2 * β + 4 * α →
      b ^ 2 + a ^ 2 ≤ S → a ^ 2 * (1 + t ^ 2) ≤ S →
      (2 * (2 * β + 4 * α) + α / 2) * S < 1 → 0 < Qs α β (1 / 2) a b t) := by
  sorry

end ClosedRigid2
