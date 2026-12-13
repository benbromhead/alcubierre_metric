import Mathlib

open Set Filter Topology

namespace AnomStabilityW

/-! Spatially flat FRW metric `g = diag(-1, a², a², a²)`, units `8πG = 1`, `H = ȧ/a`,
`T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H`. Definitions `Feff`, `Ncl`, `ShearEq` are those of project
`anom-stability`. Witness `W`: `a = cosh(ht)`, `H = h·tanh(ht)`, `α = 3/(5h²)`, `β = 2α`. -/

/-- Coefficient of `g̈` in the tensor-mode equation of the local model: `1 - 2βH² - (α/3)R`. -/
noncomputable def Feff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 2 * α * (deriv H t + 2 * H t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on flat FRW (NEC iff `0 ≤ Ncl`). -/
noncomputable def Ncl (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * deriv H t * (1 - 2 * β * H t ^ 2)
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t)

/-- Homogeneous shear mode of the local model: `d/dt (a³ · Feff · ġ) = 0` on `I`. -/
def ShearEq (α β : ℝ) (a H g : ℝ → ℝ) (I : Set ℝ) : Prop :=
  ∀ t ∈ I, HasDerivAt (fun s => a s ^ 3 * Feff α β H s * deriv g s) 0 t

noncomputable def aW (h : ℝ) (t : ℝ) : ℝ := Real.cosh (h * t)
noncomputable def HW (h : ℝ) (t : ℝ) : ℝ := h * Real.tanh (h * t)
noncomputable def αW (h : ℝ) : ℝ := 3 / (5 * h ^ 2)

theorem anom_stability_w :
    ∀ h : ℝ, 0 < h →
      -- background: Hubble function, wrong-sign Feff with no zero, NEC source, Ḣ > 0 (so R_kk < 0)
      (∀ t : ℝ, HasDerivAt (aW h) (HW h t * aW h t) t ∧ 0 < aW h t ∧
        Feff (αW h) (2 * αW h) (HW h) t = -(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2 ∧
        Ncl (αW h) (2 * αW h) (HW h) t
          = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) * (14 / 5 - 12 / 5 * Real.tanh (h * t) ^ 2) ∧
        0 < Ncl (αW h) (2 * αW h) (HW h) t ∧ 0 < deriv (HW h) t) ∧
      -- every solution of the shear equation on all of ℝ has bounded shear
      (∀ g : ℝ → ℝ, ShearEq (αW h) (2 * αW h) (aW h) (HW h) g univ →
        ∃ C : ℝ, ∀ t : ℝ, |deriv g t| ≤ C) := by
  sorry

end AnomStabilityW
