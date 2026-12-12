import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStabilityUniform

/-! Spatially flat FRW metric `g = diag(-1, a², a², a²)` (the case `K = 0` of the definitions below,
which are those of project `anom-tensor-modes`), units `8πG = 1`, `H = ȧ/a`. Local model of the
anomaly-induced stress tensor: `T^Q = -(α/6)·⁽¹⁾H - β·(⁽³⁾H + 2 C_acbd R^cd)` (Starobinsky 1981,
eq. (6), non-local Weyl term dropped). Model definitions, not quantum field theory.
Witness `U`: `a = e^{ht/2}·cosh(ht)^{3/5}`, `H = h(1/2 + (3/5)·tanh(ht))`, `α = 6/h²`, `β = 38/h²`. -/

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

/-- Null completeness of flat FRW: the affine parameter `λ = ∫ a dt` diverges at both ends. -/
def NullComplete (a : ℝ → ℝ) : Prop := ¬ IntegrableOn a (Ioi 0) ∧ ¬ IntegrableOn a (Iio 0)

/-- Witness `U`: `a = e^{ht/2}·cosh(ht)^{3/5}`. -/
noncomputable def aU (h : ℝ) (t : ℝ) : ℝ :=
  Real.exp (h * t / 2 + 3 / 5 * Real.log (Real.cosh (h * t)))
noncomputable def HU (h : ℝ) (t : ℝ) : ℝ := h * (1 / 2 + 3 / 5 * Real.tanh (h * t))
noncomputable def αU (h : ℝ) : ℝ := 6 / h ^ 2
noncomputable def βU (h : ℝ) : ℝ := 38 / h ^ 2

/-- **An ANEC-violating flat FRW member of the anomaly model whose tensor sector (local model) has
no growing mode at all.** For every `h > 0`, with `a = e^{ht/2} cosh(ht)^{3/5}`, `α = 6/h²`,
`β = 38/h²`:
(a) `a > 0`, `ȧ = H a`; `F = -(12/5)(1+T)(13+12T) < 0` and `Q = -(12/5)(1+T)(51-26T) < 0`
(`T = tanh(ht)`); the classical source `Ein - T^Q` has `ρ + p = (36/125)h²(1-T²)(84T²+115T+115) > 0`
(null energy condition, strictly); `Ḣ > 0` (so `R_kk < 0` at every point);
(b) the spacetime is null complete at both ends;
(c) the homogeneous shear of every solution never grows: `|ġ(t)| ≤ |ġ(t₀)|` for all `t₀ ≤ t`;
(d) for every wave number `κ = k² > 0` the positive-definite energy
`g² + (a³Fġ)²/(κ a⁴ F Q)` of every tensor mode is non-increasing in time. -/
theorem anom_stability_uniform :
    ∀ h : ℝ, 0 < h →
      -- (a) background
      (∀ t : ℝ, 0 < aU h t ∧ HasDerivAt (aU h) (HU h t * aU h t) t ∧
        FK (αU h) (βU h) 0 (aU h) (HU h) t
          = -(12 / 5) * (1 + Real.tanh (h * t)) * (13 + 12 * Real.tanh (h * t)) ∧
        FK (αU h) (βU h) 0 (aU h) (HU h) t < 0 ∧
        QK (αU h) (βU h) 0 (aU h) (HU h) t
          = -(12 / 5) * (1 + Real.tanh (h * t)) * (51 - 26 * Real.tanh (h * t)) ∧
        QK (αU h) (βU h) 0 (aU h) (HU h) t < 0 ∧
        NK (αU h) (βU h) 0 (aU h) (HU h) t
          = 36 / 125 * h ^ 2 * (1 - Real.tanh (h * t) ^ 2)
            * (84 * Real.tanh (h * t) ^ 2 + 115 * Real.tanh (h * t) + 115) ∧
        0 < NK (αU h) (βU h) 0 (aU h) (HU h) t ∧ 0 < deriv (HU h) t) ∧
      -- (b) null completeness
      NullComplete (aU h) ∧
      -- (c) the homogeneous shear never grows
      (∀ g : ℝ → ℝ, TensorEq (αU h) (βU h) 0 (aU h) (HU h) 0 g →
        ∀ t0 t : ℝ, t0 ≤ t → |deriv g t| ≤ |deriv g t0|) ∧
      -- (d) tensor modes of every wave number: positive-definite, non-increasing energy
      (∀ κ : ℝ, 0 < κ →
        (∀ t : ℝ, 0 < aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t
          * (κ * aU h t * QK (αU h) (βU h) 0 (aU h) (HU h) t)) ∧
        ∀ g : ℝ → ℝ, TensorEq (αU h) (βU h) 0 (aU h) (HU h) κ g →
          ∀ t0 t : ℝ, t0 ≤ t →
            g t ^ 2 + (aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t * deriv g t) ^ 2
                / (aU h t ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t
                  * (κ * aU h t * QK (αU h) (βU h) 0 (aU h) (HU h) t))
              ≤ g t0 ^ 2 + (aU h t0 ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t0 * deriv g t0) ^ 2
                / (aU h t0 ^ 3 * FK (αU h) (βU h) 0 (aU h) (HU h) t0
                  * (κ * aU h t0 * QK (αU h) (βU h) 0 (aU h) (HU h) t0))) := by
  sorry

end AnomStabilityUniform
