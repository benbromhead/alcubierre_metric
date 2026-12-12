import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStabilityAllScales

/-! Flat FRW bounces `a = cosh(ht)` of the conformal-anomaly model `G = S_cl + T^Q`,
`T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H` (units `8πG = 1`), and the characteristic function of the full non-local
homogeneous-shear equation at their future de Sitter end (definitions `psi`, `chi` verbatim from
project `anom-stability-full`; `Feff`, `Ncl` verbatim from project `anom-stability`).
Model definitions, not quantum field theory. -/

/-- Euler's constant `γ_E`. -/
noncomputable abbrev γE : ℝ := Real.eulerMascheroniConstant

/-- Digamma function by its series `ψ(z) = -γ_E + Σ_{n ≥ 0} (1/(n+1) - 1/(n+z))`. -/
noncomputable def psi (z : ℂ) : ℂ :=
  -(γE : ℂ) + ∑' n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))

/-- Characteristic function of the late-time mode `u = |η|^(-q)` (shear rate `ġ ∝ a^(q-1)`,
`g ∝ a^(q-1)` for `q ≠ 1`, `g ∝ log a` for `q = 1`) of the full non-local shear equation at an
expanding de Sitter end `a = 1/(H|η|)`: `χ(q) = q(q+1)(L - ψ(q+2)) + q - f0`, with
`L = log(m/H)` and `f0 = F/(6γH²)`. -/
noncomputable def chi (L f0 : ℝ) (q : ℂ) : ℂ :=
  q * (q + 1) * ((L : ℂ) - psi (q + 2)) + q - (f0 : ℂ)

/-- Local effective coupling on flat FRW (`Feff` of project `anom-stability`):
`F = 1 - 2βH² - (α/3)R`, `R = 6(Ḣ + 2H²)`. -/
noncomputable def Feff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 2 * α * (deriv H t + 2 * H t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on flat FRW (`Ncl` of project
`anom-stability`); `S_cl` obeys the null energy condition iff `0 ≤ Ncl`. -/
noncomputable def Ncl (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * deriv H t * (1 - 2 * β * H t ^ 2)
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t)

/-- Hubble function `H = h·tanh(ht)` of the bounce `a = cosh(ht)`. -/
noncomputable def HW (h : ℝ) (t : ℝ) : ℝ := h * Real.tanh (h * t)

/-- **The per-datum full-response reading admits ANEC-violating bounces at every renormalisation
scale.** For all anomaly coefficients `0 < α < β`, every Weyl coefficient `γ > 0` and every scale
`m > 0` there is `h₀ > 0` such that for every `h ≥ h₀` the flat FRW bounce `a = cosh(ht)`,
`H = h·tanh(ht)` satisfies:
(a) closed forms `F = 1 - 2αh² - (2β+2α)h²T²`, `ρ+p = h²(1-T²)(-2 + 8αh² + (4β-12α)h²T²)` for the
classical source, `Ḣ = h²(1-T²)` (`T = tanh(ht)`);
(b) the classical source obeys the null energy condition (`ρ+p ≥ 0`), `F < 0` at all times, and
`Ḣ > 0` (so `R_kk = -2Ḣ/a² < 0` at every point: ANEC is violated pointwise);
(c) at its future de Sitter end (`H → h`, `F → 1 - (2β+4α)h²`) the characteristic function `χ` of the
full non-local shear equation, with `L = log(m/h)` and `f0 = (1 - (2β+4α)h²)/(6γh²)`, has no zero with
`Re q ≥ 1`: every zero with `Re q > -1/2` is real and smaller than `1`. -/
theorem anom_stability_all_scales :
    ∀ α β γ m : ℝ, 0 < α → α < β → 0 < γ → 0 < m →
      ∃ h0 : ℝ, 0 < h0 ∧ ∀ h : ℝ, h0 ≤ h →
        (∀ t : ℝ,
          Feff α β (HW h) t = 1 - 2 * α * h ^ 2 - (2 * β + 2 * α) * h ^ 2 * Real.tanh (h * t) ^ 2 ∧
          Ncl α β (HW h) t = h ^ 2 * (1 - Real.tanh (h * t) ^ 2)
            * (-2 + 8 * α * h ^ 2 + (4 * β - 12 * α) * h ^ 2 * Real.tanh (h * t) ^ 2) ∧
          deriv (HW h) t = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) ∧
          0 ≤ Ncl α β (HW h) t ∧ Feff α β (HW h) t < 0 ∧ 0 < deriv (HW h) t) ∧
        (∀ q : ℂ, -(1 / 2) < q.re →
          chi (Real.log (m / h)) ((1 - (2 * β + 4 * α) * h ^ 2) / (6 * γ * h ^ 2)) q = 0 →
            q.im = 0 ∧ q.re < 1) := by
  sorry

end AnomStabilityAllScales
