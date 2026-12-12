import Mathlib

open Real Filter Topology
open scoped ContDiff

noncomputable section
namespace BagKernel

/-- `z⁴ N_F` as a polynomial in the jet `(F, F', F'', F''')` of the potential at `z` (units `μ = 1`,
i.e. `α = -8`, `β = 8r`). -/
def PhiN (r z F0 F1 F2 F3 : ℝ) : ℝ :=
  96 * F0 ^ 2 - 72 * F0 * F1 * z - 8 * F0 * F2 * z ^ 2 + 8 * F0 * F3 * z ^ 3 - 2 * F0 * z ^ 2
    - 128 * F0 + 12 * F1 ^ 2 * z ^ 2 + 4 * F1 * F2 * z ^ 3 + F1 * z ^ 3 + 56 * F1 * z
    + 8 * F2 * z ^ 2 - 8 * F3 * z ^ 3 + r * (32 * F0 ^ 2 - 16 * F0 * F1 * z)

/-- `z⁴ E` (`E` = energy density of the slice observers) as a polynomial in the jet. -/
def PhiE (r z F0 F1 F2 F3 : ℝ) : ℝ :=
  24 * F0 ^ 2 - 48 * F0 * F1 * z + 16 * F0 * F2 * z ^ 2 + 8 * F0 * F3 * z ^ 3 + F0 * z ^ 2
    - 32 * F0 + 6 * F1 ^ 2 * z ^ 2 + 4 * F1 * F2 * z ^ 3 + F1 * z ^ 3 + 32 * F1 * z
    - 16 * F2 * z ^ 2 - 8 * F3 * z ^ 3 + r * (8 * F0 ^ 2 - 16 * F0 * F1 * z)

/-- `z² Y`. -/
def PhiY (z F0 F1 : ℝ) : ℝ := F0 - z * F1 / 2

/-- Throat-and-layer part of the potential: `exp(1/20 - 2(z - 3/2) - 1/(43/2 - z))` for `z < 43/2`,
`0` for `z ≥ 43/2`. -/
def Sk (z : ℝ) : ℝ := Real.exp (1 / 20 - 2 * (z - 3 / 2)) * expNegInvGlue (43 / 2 - z)

/-- Smooth step: `0` for `z ≤ 2`, `1` for `z ≥ 3`. -/
def cstep (z : ℝ) : ℝ := Real.smoothTransition (z - 2)

/-- `z² · cstep z`. -/
def gB (z : ℝ) : ℝ := z ^ 2 * cstep z

/-- The bag potential `F_ε(z) = Sk z + ε z² cstep z`. -/
def Fbag (ε z : ℝ) : ℝ := Sk z + ε * gB z

def JN (ε r z : ℝ) : ℝ :=
  PhiN r z (Fbag ε z) (deriv (Fbag ε) z) (deriv (deriv (Fbag ε)) z)
    (deriv (deriv (deriv (Fbag ε))) z)

def JE (ε r z : ℝ) : ℝ :=
  PhiE r z (Fbag ε z) (deriv (Fbag ε) z) (deriv (deriv (Fbag ε)) z)
    (deriv (deriv (deriv (Fbag ε))) z)

def JY (ε z : ℝ) : ℝ := PhiY z (Fbag ε z) (deriv (Fbag ε) z)


/-- **Bag kernel (K1): the WEC sign conditions on the whole bag profile.**
Units `μ = 1` (`α = -8`, `β = 8r`, `r = β/|α|`). A dS₃-sliced metric `g = dx² + b(x)² g_{dS₃}` with
`z = b` (throat at `z = 3/2`) is described by its potential `F(z) = 1 - b'(x)²` as a function of `z`
(`b'² = 1 - F(b)`, `b'' = -F'(b)/2`). For the mirror quantities of the anomaly model,
`z⁴ N_F = PhiN r z F F' F'' F'''`, `z⁴ E = PhiE r z F F' F'' F'''`, `z² Y = PhiY z F F'`
(`N_F ≥ 0`, `E ≥ 0`: WEC of the classical part; `Y ≥ 0`: `R_kk ≤ 0`).
The bag potential `F_ε = Sk + ε z² cstep` is: the wormhole throat `F = 1` at `z = 3/2`;
`exp(1/20 - 2(z - 3/2) - 1/(43/2 - z))` until `z = 2`; exactly flat (`F = 0`) for `z ≥ 43/2` when `ε = 0`;
exactly de Sitter of radius `ε^{-1/2}` (`F = εz²`) for `z ≥ 43/2` when `ε > 0`.
(1) There is `ε₀ ∈ (0, 1/50000]` such that for every `ε ∈ [0, ε₀]`, every `r ≥ 1` with `εr ≤ 1/8`
and every `z ≥ 3/2`: `N_F ≥ 0`, `E ≥ 0`, `Y ≥ 0`, and `Y > 0` for `z < 43/2`.
(2) Shape: `F_ε` is smooth, `F_ε(3/2) = 1`, `F_ε(z) = εz²` for `z ≥ 43/2`, `0 ≤ F_ε`.
(3) The exact de Sitter potential `F = εz²` (the branch from the maximum `z = ε^{-1/2}` of `b` to the
regular centre `z = 0`): `N_F = 0`, `Y = 0`, and `E ≥ 0` when `εr ≤ 1/8`, at every `z`. -/
theorem bag_kernel :
    (∃ ε₀ : ℝ, 0 < ε₀ ∧ ε₀ ≤ 1 / 50000 ∧ ∀ ε r z : ℝ, 0 ≤ ε → ε ≤ ε₀ → 1 ≤ r → ε * r ≤ 1 / 8 →
      3 / 2 ≤ z → 0 ≤ JN ε r z ∧ 0 ≤ JE ε r z ∧ 0 ≤ JY ε z ∧ (z < 43 / 2 → 0 < JY ε z)) ∧
    (∀ ε : ℝ, ContDiff ℝ ∞ (Fbag ε) ∧ Fbag ε (3 / 2) = 1 ∧
      (∀ z, 43 / 2 ≤ z → Fbag ε z = ε * z ^ 2) ∧ (0 ≤ ε → ∀ z, 0 ≤ Fbag ε z)) ∧
    (∀ ε r z : ℝ, 0 ≤ ε → ε * r ≤ 1 / 8 →
      PhiN r z (ε * z ^ 2) (2 * ε * z) (2 * ε) 0 = 0 ∧ PhiY z (ε * z ^ 2) (2 * ε * z) = 0 ∧
      0 ≤ PhiE r z (ε * z ^ 2) (2 * ε * z) (2 * ε) 0) := by
  sorry

end BagKernel
