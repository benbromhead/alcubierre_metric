import Mathlib

open Set

namespace HFPumpFlux

/-! Averaged high-frequency scalaron pump of small11 sec. 3(a), written in x-jets at a fixed u:
`p = psi0, p1 = psi0', p2 = psi0''`, `V = <psi1_theta^2>`, `V1 = V'`, `V2 = V''`. -/

/-- `L0 = 2 + 2 e0 + 4 b (psi0'^2 - psi0 psi0'')`, `e0 = -2 a (psi0 psi0'' - 2 psi0'^2)`. -/
def L0 (a b p p1 p2 : ℝ) : ℝ :=
  2 + 2 * (-2 * a * (p * p2 - 2 * p1 ^ 2)) + 4 * b * p1 ^ 2 - 4 * b * p * p2

/-- Averaged pump `Pi = -3 L0 V / psi0 + 2 b (psi0 V'' - 2 psi0' V' + 2 psi0'' V)`. -/
noncomputable def Pump (a b p p1 p2 V V1 V2 : ℝ) : ℝ :=
  -3 * L0 a b p p1 p2 * V / p + 2 * b * (p * V2 - 2 * p1 * V1 + 2 * p2 * V)

/-- `kappa = 3 L0 - 10 b psi0 psi0''`. -/
def kappa (a b p p1 p2 : ℝ) : ℝ := 3 * L0 a b p p1 p2 - 10 * b * p * p2

/-- Weighted transverse flux `w J - 2 b w' psi0 V`, `J = 2 b (psi0 V' - 3 psi0' V)`. -/
def flux (b p p1 V V1 w w1 : ℝ) : ℝ :=
  w * (2 * b * (p * V1 - 3 * p1 * V)) - 2 * b * w1 * p * V

/-- Clause 1: the pump is a transverse divergence minus a nonnegative term on every admissible weight.
If the averaged generator inequality `M + Pump >= 0` holds on `[x1, x2]` and `I' = w M`, then
`I + flux` is larger at `x2` than at `x1`.
Clause 2: under the literal small-curvature bounds with `c <= 1/9`, `kappa >= 2` (so `w = 1` is admissible). -/
theorem hf_pump_flux :
    (∀ (a b x1 x2 : ℝ) (p p1 p2 V V1 V2 w w1 w2 I M : ℝ → ℝ), x1 ≤ x2 →
      (∀ x ∈ Icc x1 x2, HasDerivAt p (p1 x) x) →
      (∀ x ∈ Icc x1 x2, HasDerivAt p1 (p2 x) x) →
      (∀ x ∈ Icc x1 x2, HasDerivAt V (V1 x) x) →
      (∀ x ∈ Icc x1 x2, HasDerivAt V1 (V2 x) x) →
      (∀ x ∈ Icc x1 x2, HasDerivAt w (w1 x) x) →
      (∀ x ∈ Icc x1 x2, HasDerivAt w1 (w2 x) x) →
      (∀ x ∈ Icc x1 x2, HasDerivAt I (w x * M x) x) →
      (∀ x ∈ Icc x1 x2, 0 < p x) →
      (∀ x ∈ Icc x1 x2, 0 ≤ V x) →
      (∀ x ∈ Icc x1 x2, 0 ≤ w x) →
      (∀ x ∈ Icc x1 x2, 0 ≤ M x + Pump a b (p x) (p1 x) (p2 x) (V x) (V1 x) (V2 x)) →
      (∀ x ∈ Icc x1 x2, 2 * b * p x ^ 2 * w2 x + 8 * b * p x * p1 x * w1 x ≤
          kappa a b (p x) (p1 x) (p2 x) * w x) →
      I x1 + flux b (p x1) (p1 x1) (V x1) (V1 x1) (w x1) (w1 x1) ≤
        I x2 + flux b (p x2) (p1 x2) (V x2) (V1 x2) (w x2) (w1 x2)) ∧
    (∀ (a b c p p1 p2 : ℝ), c ≤ 1 / 9 →
      |2 * a * (p * p2 - 2 * p1 ^ 2)| ≤ c / 3 → |b * p * p2| ≤ c → |b| * p1 ^ 2 ≤ c →
      2 ≤ kappa a b p p1 p2) := by
  sorry

end HFPumpFlux
