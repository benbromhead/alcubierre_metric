import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStability

/-! Spatially flat FRW metric `g = diag(-1, a², a², a²)`, units `8πG = 1`, `H = ȧ/a` the Hubble
function, quantum stress tensor `T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H` as in round 1. All objects below are
explicit functions of `H` (model definitions, not quantum field theory). -/

/-- Coefficient of `g̈` in the linearised tensor-mode equation of the local model (Starobinsky 1981,
eq. (7), left-hand side): `1 - 2βH² - (α/3)R`, `R = 6(Ḣ + 2H²)`. -/
noncomputable def Feff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 2 * α * (deriv H t + 2 * H t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on flat FRW; `S_cl` obeys the null energy
condition iff `0 ≤ Ncl`. -/
noncomputable def Ncl (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * deriv H t * (1 - 2 * β * H t ^ 2)
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t)

/-- Smallness functional: `0 < Geff` iff `2βH² + 6αḢ < 1`. -/
noncomputable def Geff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 6 * α * deriv H t

/-- The round-1 cosh bounce: `a = cosh(ht)`, `H = h·tanh(ht)`, `h = 1/√(2α)`, `β = 2α`. -/
noncomputable def hC (α : ℝ) : ℝ := 1 / Real.sqrt (2 * α)
noncomputable def aC (α : ℝ) (t : ℝ) : ℝ := Real.cosh (hC α * t)
noncomputable def HC (α : ℝ) (t : ℝ) : ℝ := hC α * Real.tanh (hC α * t)

/-- Null completeness of flat FRW: the affine parameter `λ = ∫ a dt` diverges at both ends. -/
def NullComplete (a : ℝ → ℝ) : Prop := ¬ IntegrableOn a (Ioi 0) ∧ ¬ IntegrableOn a (Iio 0)

/-- Homogeneous shear (Bianchi-I, `k = 0` tensor) mode `g_ij = a² diag(e^{2g}, e^{-2g}, 1)` to
first order in `g`, local model: `d/dt (a³ · Feff · ġ) = 0` on the set `I`. -/
def ShearEq (α β : ℝ) (a H g : ℝ → ℝ) (I : Set ℝ) : Prop :=
  ∀ t ∈ I, HasDerivAt (fun s => a s ^ 3 * Feff α β H s * deriv g s) 0 t

theorem anom_stability :
    -- (1) the cosh background: Hubble function, Feff, Geff, Ncl
    (∀ α : ℝ, 0 < α → ∀ t : ℝ,
      HasDerivAt (aC α) (HC α t * aC α t) t ∧ 0 < aC α t ∧
      Feff α (2 * α) (HC α) t = -3 * Real.tanh (hC α * t) ^ 2 ∧
      Geff α (2 * α) (HC α) t = Real.tanh (hC α * t) ^ 2 - 2 ∧
      Ncl α (2 * α) (HC α) t = 1 / (α * Real.cosh (hC α * t) ^ 4)) ∧
    -- (2) shear instability of the cosh background: blow-up at the bounce
    (∀ α : ℝ, 0 < α → ∀ g : ℝ → ℝ, ShearEq α (2 * α) (aC α) (HC α) g (Iio 0) →
      (∃ t1 : ℝ, t1 < 0 ∧ deriv g t1 ≠ 0) →
      Tendsto (fun t => |deriv g t|) (𝓝[<] 0) atTop) ∧
    -- (2') a solution regular through the bounce has no shear
    (∀ α : ℝ, 0 < α → ∀ g : ℝ → ℝ, ShearEq α (2 * α) (aC α) (HC α) g univ →
      ∀ t : ℝ, t ≠ 0 → deriv g t = 0) ∧
    -- (3) α > 0: NEC source, 2βH² + 6αḢ < 1 everywhere, null complete ⇒ Minkowski
    (∀ (α β : ℝ) (a H : ℝ → ℝ), 0 < α → 0 < β → ContDiff ℝ 3 H →
      (∀ t, 0 < a t) → (∀ t, HasDerivAt a (H t * a t) t) →
      (∀ t, 0 ≤ Ncl α β H t) → (∀ t, 0 < Geff α β H t) → NullComplete a →
      ∀ t, H t = 0) ∧
    -- (4) α < 0: NEC source, asymptotically flat at both ends ⇒ Minkowski
    (∀ (α β : ℝ) (H : ℝ → ℝ), α < 0 → ContDiff ℝ 3 H →
      (∀ t, 0 ≤ Ncl α β H t) →
      Tendsto H atTop (𝓝 0) → Tendsto H atBot (𝓝 0) →
      Tendsto (deriv H) atTop (𝓝 0) → Tendsto (deriv H) atBot (𝓝 0) →
      Tendsto (deriv (deriv H)) atTop (𝓝 0) → Tendsto (deriv (deriv H)) atBot (𝓝 0) →
      ∀ t, H t = 0) := by
  sorry

end AnomStability
