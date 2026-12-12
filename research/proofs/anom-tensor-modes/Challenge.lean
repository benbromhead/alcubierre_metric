import Mathlib

open Set Filter Topology

namespace AnomTensorModes

/-! FRW metric `g = -dt² + a(t)² γ_K` (spatial curvature `K ∈ {0, 1, -1}`), units `8πG = 1`,
`H = ȧ/a`. Local model of the anomaly-induced stress tensor continued off conformal flatness:
`T^Q = -(α/6)·⁽¹⁾H - β·(⁽³⁾H + 2 C_acbd R^cd)` (Starobinsky 1981, eq. (6), with the non-local Weyl
term dropped). All objects below are explicit functions of `a`, `H` (model definitions, not quantum
field theory). At `K = 0` the functions `FK`, `NK` are `Feff`, `Ncl` of project `anom-stability`. -/

/-- Coefficient of `g̈` in the tensor-mode equation of the local model:
`F = 1 - 2β(H² + K/a²) - (α/3)R`, `R = 6(Ḣ + 2H² + K/a²)`. -/
noncomputable def FK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * (H t ^ 2 + K / a t ^ 2) - 2 * α * (deriv H t + 2 * H t ^ 2 + K / a t ^ 2)

/-- Coefficient of the gradient term of the tensor-mode equation: `Q = F - 4β(Ḣ - K/a²)`. -/
noncomputable def QK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  FK α β K a H t - 4 * β * (deriv H t - K / a t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on FRW with spatial curvature `K`;
`S_cl` obeys the null energy condition iff `0 ≤ NK`. -/
noncomputable def NK (α β K : ℝ) (a H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * (deriv H t - K / a t ^ 2) * (1 - 2 * β * (H t ^ 2 + K / a t ^ 2))
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t
      - 4 * (K / a t ^ 2) * (deriv H t - H t ^ 2) - 4 * (K / a t ^ 2) ^ 2)

/-- Tensor mode `g(t)·(TT harmonic)` of the local model: `d/dt (a³ F ġ) + κ a Q g = 0`, where
`κ = k² + 2K` for a harmonic with `∇²h = -k² h` (`κ = k²` on flat slices; `κ = n² - 1`, `n ≥ 3`,
on `S³`; `κ = 0` is the homogeneous shear mode). -/
def TensorEq (α β K : ℝ) (a H : ℝ → ℝ) (κ : ℝ) (g : ℝ → ℝ) : Prop :=
  Differentiable ℝ g ∧ ∀ t, HasDerivAt (fun s => a s ^ 3 * FK α β K a H s * deriv g s)
    (-(κ * a t * QK α β K a H t * g t)) t

/-- Hubble function `H = h·tanh(ht)` of a cosh bounce. -/
noncomputable def HW (h : ℝ) (t : ℝ) : ℝ := h * Real.tanh (h * t)
/-- Flat witness `W`: `a = cosh(ht)`, with `α = 3/(5h²)`, `β = 2α`. -/
noncomputable def aW (h : ℝ) (t : ℝ) : ℝ := Real.cosh (h * t)
noncomputable def αW (h : ℝ) : ℝ := 3 / (5 * h ^ 2)
/-- Closed (`K = 1`) bounce: `a = a₀·cosh(ct)` with `c² = 2/a₀²`. -/
noncomputable def aB (c : ℝ) (t : ℝ) : ℝ := Real.sqrt 2 / c * Real.cosh (c * t)

/-- **Tensor modes of the local anomaly model on ANEC-violating bounces, and the flat-space
runaway of the full non-local equation.**
(1) Energy identity: if `(P ġ)˙ + V g = 0` with `P V > 0` and `P V` non-increasing for `t ≤ 0`,
non-decreasing for `t ≥ 0`, then `g² + (P ġ)²/(P V)` is bounded by its value at `t = 0`.
(2) Flat witness `W` (`a = cosh(ht)`, `α = 3/(5h²)`, `β = 2α`): closed forms of `F`, `Q`, `ρ + p`;
every tensor mode of every wave number `κ = k² > 0` is bounded together with its velocity, with
explicit constants; and the homogeneous shear amplification `a³|F|(s) / a³|F|(0)` from an early time
`s < 0` to the bounce is unbounded.
(3) Closed bounce (`K = 1`, `a = (√2/c)·cosh(ct)`), for all `α, β, c` with `c²(β+5α) ≥ 1`,
`2c²(β-α) ≥ 1`, `c²(β+3α) > 1`: `ȧ = H a`, `F < 0`, `Q < 0`, `ρ + p ≥ 0` for the classical source,
`Ḣ - 1/a² > 0`, and every tensor mode (`κ = n² - 1 > 0`) is bounded together with its velocity.
(3') Such `c` exists for every `(α, β)` with `β > α` and `β + 5α > 0`.
(4) Flat space: for every `γ > 0` and every renormalisation scale `m > 0` the dispersion relation
`1 + 6γ s² log(s/m) = 0` of the mode `e^{st}` (`k = 0`) of the full non-local tensor equation has a
root with `Re s > 0`. -/
theorem anom_tensor_modes :
    -- (1) energy identity
    (∀ (P V D' g : ℝ → ℝ), Differentiable ℝ g →
      (∀ t, HasDerivAt (fun s => P s * deriv g s) (-(V t * g t)) t) →
      (∀ t, HasDerivAt (fun s => P s * V s) (D' t) t) →
      (∀ t, 0 < P t * V t) → (∀ t, 0 ≤ t * D' t) →
      ∀ t, g t ^ 2 + (P t * deriv g t) ^ 2 / (P t * V t)
        ≤ g 0 ^ 2 + (P 0 * deriv g 0) ^ 2 / (P 0 * V 0)) ∧
    -- (2) the flat witness W, all wave numbers
    (∀ h : ℝ, 0 < h →
      (∀ t : ℝ,
        FK (αW h) (2 * αW h) 0 (aW h) (HW h) t = -(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2 ∧
        QK (αW h) (2 * αW h) 0 (aW h) (HW h) t = 6 / 5 * Real.tanh (h * t) ^ 2 - 5 ∧
        NK (αW h) (2 * αW h) 0 (aW h) (HW h) t
          = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) * (14 / 5 - 12 / 5 * Real.tanh (h * t) ^ 2)) ∧
      (∀ κ : ℝ, 0 < κ → ∀ g : ℝ → ℝ, TensorEq (αW h) (2 * αW h) 0 (aW h) (HW h) κ g →
        ∀ t : ℝ, g t ^ 2 ≤ g 0 ^ 2 + deriv g 0 ^ 2 / (25 * κ) ∧
          deriv g t ^ 2 ≤ 25 * κ * g 0 ^ 2 + deriv g 0 ^ 2) ∧
      (∀ M : ℝ, ∃ s : ℝ, s < 0 ∧
        M * |aW h 0 ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) 0|
          < |aW h s ^ 3 * FK (αW h) (2 * αW h) 0 (aW h) (HW h) s|)) ∧
    -- (3) the closed bounce, K = 1
    (∀ α β c : ℝ, 0 < c → 1 ≤ c ^ 2 * (β + 5 * α) → 1 ≤ 2 * c ^ 2 * (β - α) →
        1 < c ^ 2 * (β + 3 * α) →
      (∀ t : ℝ, 0 < aB c t ∧ HasDerivAt (aB c) (HW c t * aB c t) t ∧
        FK α β 1 (aB c) (HW c) t
          = 1 - c ^ 2 * (β + 3 * α) - c ^ 2 * (β + α) * Real.tanh (c * t) ^ 2 ∧
        FK α β 1 (aB c) (HW c) t < 0 ∧ QK α β 1 (aB c) (HW c) t < 0 ∧
        NK α β 1 (aB c) (HW c) t
          = c ^ 2 * (1 - Real.tanh (c * t) ^ 2)
            * (c ^ 2 * (β + 5 * α) - 1 + c ^ 2 * (β - 7 * α) * Real.tanh (c * t) ^ 2) ∧
        0 ≤ NK α β 1 (aB c) (HW c) t ∧
        0 < deriv (HW c) t - 1 / aB c t ^ 2) ∧
      (∀ κ : ℝ, 0 < κ → ∀ g : ℝ → ℝ, TensorEq α β 1 (aB c) (HW c) κ g →
        ∃ C : ℝ, ∀ t : ℝ, g t ^ 2 ≤ C ∧ deriv g t ^ 2 ≤ C)) ∧
    -- (3') the hypotheses of (3) are satisfiable on the region β > α, β + 5α > 0
    (∀ α β : ℝ, α < β → 0 < β + 5 * α →
      ∃ c : ℝ, 0 < c ∧ 1 ≤ c ^ 2 * (β + 5 * α) ∧ 1 ≤ 2 * c ^ 2 * (β - α) ∧
        1 < c ^ 2 * (β + 3 * α)) ∧
    -- (4) flat space: a growing mode for every renormalisation scale
    (∀ γ m : ℝ, 0 < γ → 0 < m →
      ∃ s : ℂ, 0 < s.re ∧ 1 + 6 * (γ : ℂ) * s ^ 2 * Complex.log (s / (m : ℂ)) = 0) := by
  sorry

end AnomTensorModes
