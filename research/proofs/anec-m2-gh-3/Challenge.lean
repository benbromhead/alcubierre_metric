import Mathlib

open Real

noncomputable section
namespace WecWedge

/-! ### The WEC wedge `α = −1, 1 ≤ β ≤ 4`: scalar kernel of the conformally flat family
`g = e^{2G(F)} η`, `F = ε f(s) eˣ` (`s = (t+z)/√2`), RefD #489 / GH2 m2gh.md §11.
By exact computer algebra (not Lean), in the null basis `k = ∂_s, l = ∂_u, e_x, e_y` of `η`,
`E := Ein − T^Q[−1, β]` has `E_ll = E_lx = E_ly = 0`, and with `G⁽ʲ⁾ = gⱼ` at `F`:
`E_nn = ξ² P + (ln f)'' n_s² Q`, `P = 2F e^{−2G} Pbr`, `Q = −2F e^{−2G} Qbr`, `E_kl = F e^{−2G} Kbr`. -/

/-- The bracket `Pbr` (with `g₀ = G(F)`, …, `g₄ = G''''(F)`). -/
def Pbr (β F g0 g1 g2 g3 g4 : ℝ) : ℝ :=
  2*β*F^3*g1^4 - 2*β*F^3*g1^2*g2 - 2*β*F^2*g1^3 + 6*F^3*g1^4 - 6*F^3*g1^2*g2 - 4*F^3*g1*g3
    + 2*F^3*g2^2 + F^3*g4 - 6*F^2*g1^3 - 8*F^2*g1*g2 + 6*F^2*g3 + F*g1^2*Real.exp (2*g0)
    - 2*F*g1^2 - F*g2*Real.exp (2*g0) + 7*F*g2 - g1*Real.exp (2*g0) + g1

/-- The bracket `Qbr`. -/
def Qbr (β F g0 g1 g2 g3 : ℝ) : ℝ :=
  2*β*F^2*g1*g2 + 2*β*F*g1^2 - 2*F^2*g1*g2 - F^2*g3 - 2*F*g1^2 - 3*F*g2
    + g1*Real.exp (2*g0) - g1

/-- The bracket `Kbr`. -/
def Kbr (β F g0 g1 g2 g3 g4 : ℝ) : ℝ :=
  β*F^3*g1^4 - 4*β*F^3*g1^2*g2 - 4*β*F^2*g1^3 + 3*F^3*g1^4 - 12*F^3*g1^2*g2 - 2*F^3*g1*g3
    + F^3*g2^2 + 2*F^3*g4 - 12*F^2*g1^3 - 4*F^2*g1*g2 + 12*F^2*g3 - F*g1^2*Real.exp (2*g0)
    - F*g1^2 - 2*F*g2*Real.exp (2*g0) + 14*F*g2 - 2*g1*Real.exp (2*g0) + 2*g1

/-- The profile `G(F) = F + (3/10) F²`. -/
def G (F : ℝ) : ℝ := F + 3 / 10 * F ^ 2

/-- `E(v,v)` for `v = a k + b l + p e_x + q e_y`, when `E_ll = E_lx = E_ly = 0`. -/
def Eq (Ekk Ekl Ekx Eky Exx Exy Eyy a b p q : ℝ) : ℝ :=
  Ekk*a^2 + 2*Ekl*a*b + 2*Ekx*a*p + 2*Eky*a*q + Exx*p^2 + 2*Exy*p*q + Eyy*q^2

/-- **WEC wedge kernel.** (1) If `E_ll = E_lx = E_ly = 0` and `E_kl ≥ 0`, the null energy
condition for future null vectors (`a ≥ 0`, `2ab = p² + q²`; `η(v,v) = −2ab + p² + q²`) implies the
weak energy condition for all future causal vectors (`a, b ≥ 0`, `p² + q² ≤ 2ab`).
(2) For `G = F + (3/10)F²`, `1 ≤ β ≤ 4`, `0 < F ≤ 1/50`: `Pbr ≥ 0`, `Qbr ≥ 0` and `Kbr ≥ 0`
(so `P ≥ 0`, `Q ≤ 0`, `E_kl ≥ 0`). -/
theorem wec_wedge_kernel :
    (∀ Ekk Ekl Ekx Eky Exx Exy Eyy : ℝ, 0 ≤ Ekl →
      (∀ a b p q : ℝ, 0 ≤ a → 2 * a * b = p ^ 2 + q ^ 2 →
        0 ≤ Eq Ekk Ekl Ekx Eky Exx Exy Eyy a b p q) →
      ∀ a b p q : ℝ, 0 ≤ a → 0 ≤ b → p ^ 2 + q ^ 2 ≤ 2 * a * b →
        0 ≤ Eq Ekk Ekl Ekx Eky Exx Exy Eyy a b p q) ∧
    (∀ β F : ℝ, 1 ≤ β → β ≤ 4 → 0 < F → F ≤ 1 / 50 →
      0 ≤ Pbr β F (G F) (1 + 3 / 5 * F) (3 / 5) 0 0 ∧
      0 ≤ Qbr β F (G F) (1 + 3 / 5 * F) (3 / 5) 0 ∧
      0 ≤ Kbr β F (G F) (1 + 3 / 5 * F) (3 / 5) 0 0) := by
  sorry

end WecWedge
