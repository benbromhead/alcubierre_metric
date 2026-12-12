import Mathlib

open Set Filter Topology MeasureTheory

namespace AnomStabilityFull

/-! Full linear response of the conformal-anomaly model (non-local Weyl term included) for the
homogeneous shear (tensor mode `k = 0`) on a spatially flat FRW background in conformal time `η`:
`a² F u = 6γ { (log(m a) u')' - Λ[u''] } + P`, `u = g'` (Starobinsky 1981, eq. (7)), `F` the local
effective coupling `1 - 2βH² - (α/3)R`, `γ > 0` the Weyl-term coefficient, `m` the renormalisation
scale, `P` an integration constant, `Λ = log(∂_η)` the retarded logarithmic operator.
Model definitions, not quantum field theory. -/

/-- Euler's constant `γ_E`. -/
noncomputable abbrev γE : ℝ := Real.eulerMascheroniConstant

/-- Retarded logarithmic operator `Λ = log(∂_η)` (Laplace symbol `log s`) for functions on `η > 0`
with history starting at the past conformal boundary `η = 0`:
`Λ[f](η) = -(d/dη) ∫_0^η (log τ + γ_E) f(η - τ) dτ`. -/
noncomputable def Lam (f : ℝ → ℝ) (η : ℝ) : ℝ :=
  -(deriv (fun x => ∫ τ in (0:ℝ)..x, (Real.log τ + γE) * f (x - τ)) η)

/-- The full (non-local) homogeneous-shear equation on `η > 0`:
`a² F u = 6γ { (log(m a) u')' - Λ[u''] } + P`. -/
def NLShearEq (γ m : ℝ) (a F u : ℝ → ℝ) (P : ℝ) : Prop :=
  ∀ η : ℝ, 0 < η →
    a η ^ 2 * F η * u η
      = 6 * γ * (deriv (fun x => Real.log (m * a x) * deriv u x) η - Lam (deriv (deriv u)) η) + P

/-- Digamma function by its series `ψ(z) = -γ_E + Σ_{n ≥ 0} (1/(n+1) - 1/(n+z))`. -/
noncomputable def psi (z : ℂ) : ℂ :=
  -(γE : ℂ) + ∑' n : ℕ, (1 / ((n : ℂ) + 1) - 1 / ((n : ℂ) + z))

/-- Characteristic function of the late-time mode `u = |η|^(-q)` (shear rate `ġ ∝ a^(q-1)`,
`g ∝ a^(q-1)` for `q ≠ 1`, `g ∝ log a` for `q = 1`) of the full non-local shear equation at an
expanding de Sitter end `a = 1/(H|η|)`: `χ(q) = q(q+1)(L - ψ(q+2)) + q - f0`, with
`L = log(m/H)` and `f0 = F/(6γH²)`. -/
noncomputable def chi (L f0 : ℝ) (q : ℂ) : ℂ :=
  q * (q + 1) * ((L : ℂ) - psi (q + 2)) + q - (f0 : ℂ)

/-- **Full-response stability of the anomaly model at de Sitter ends (homogeneous shear).**
(1) Contracting de Sitter, `a = 1/(hη)` on `η > 0` (Hubble rate `-h`; `η → 0⁺` is the infinite
past), constant `F = F0`: for every Weyl coefficient `γ`, every renormalisation scale `m > 0` and
every `F0`, `u = c η²` solves the full non-local shear equation with history starting at the past
conformal boundary; its shear rate `ġ = u/a` equals `c/(h² a³)`; the scale factor decreases; and the
amplification of the shear rate up to any fixed time from earlier initial times is unbounded.
(2) Expanding de Sitter end with `F ≤ 0` (`f0 = F/(6γH²) ≤ 0`): every zero of the characteristic
function with `Re q > -1/2` is real.
(3) If moreover `log(m/H) < 1 - γ_E + f0/2` (i.e. `m < m_c := H·exp(1 - γ_E + F/(12γH²))`), the
characteristic function has no real zero `q ≥ 1`: no late-time mode with non-decaying shear rate.
(4) The threshold is sharp: `χ(1) = 2(log(m/H) - (1 - γ_E + f0/2))`, so `q = 1` (constant shear
rate, `g ∝ log a`) is a zero exactly at `m = m_c`.
(5) Above the threshold (`m > m_c`, any sign of `F`) the characteristic function has a real zero
`q > 1`: a late-time mode whose shear rate `ġ ∝ a^(q-1)` grows exponentially in cosmic time. -/
theorem anom_stability_full :
    -- (1) contracting de Sitter: exact growing solution for all parameters
    (∀ h γ m F0 c : ℝ, 0 < h → 0 < m →
      NLShearEq γ m (fun η => 1 / (h * η)) (fun _ => F0) (fun η => c * η ^ 2)
        (c * (F0 / h ^ 2 - 12 * γ * (Real.log (m / h) + γE - 1))) ∧
      (∀ η : ℝ, 0 < η → c * η ^ 2 / (1 / (h * η)) = c / (h ^ 2 * (1 / (h * η)) ^ 3)) ∧
      (∀ η0 η1 : ℝ, 0 < η0 → η0 < η1 → 1 / (h * η1) < 1 / (h * η0)) ∧
      (c ≠ 0 → ∀ η1 M : ℝ, 0 < η1 → ∃ η0 : ℝ, 0 < η0 ∧ η0 < η1 ∧
        M * |c * η0 ^ 2 / (1 / (h * η0))| < |c * η1 ^ 2 / (1 / (h * η1))|)) ∧
    -- (2) expanding de Sitter end, F ≤ 0: all characteristic exponents with Re q > -1/2 are real
    (∀ (L f0 : ℝ) (q : ℂ), f0 ≤ 0 → -(1 / 2) < q.re → chi L f0 q = 0 → q.im = 0) ∧
    -- (3) below the threshold there is no exponent q ≥ 1
    (∀ L f0 x : ℝ, f0 ≤ 0 → L < 1 - γE + f0 / 2 → 1 ≤ x → chi L f0 (x : ℂ) ≠ 0) ∧
    -- (4) the threshold is sharp
    (∀ L f0 : ℝ, chi L f0 1 = ((2 * (L - (1 - γE + f0 / 2)) : ℝ) : ℂ)) ∧
    -- (5) above the threshold there is a growing mode
    (∀ L f0 : ℝ, 1 - γE + f0 / 2 < L → ∃ x : ℝ, 1 < x ∧ chi L f0 (x : ℂ) = 0) := by
  sorry

end AnomStabilityFull
