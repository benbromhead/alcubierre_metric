import Mathlib

/-!
# W_R' sign certificate (corner alpha = 0, beta < 0, WEC law, b = 1)

Exact sign facts behind the leading-order analysis of the two-conical-end witness:
(1) the invariants of S on Gamma, written as polynomials in q = v(1 - v), 0 <= q <= 1/4,
    with s = sqrt 2: `Qd`, `Q4` (discriminant factors), `d4` (four times the block trace half),
    `py16` (sixteen times the transverse eigenvalue); Gamma is WEC with rho = sqrt Delta - d > 0,
    rho + p_y > 0 and Delta = (3/8) q Qd Q4 > 0 for 0 < q;
(2) the first-order horizon coefficient (7/2) c^4 ((35 + 24 s) - (9 + 6 s) c^2) > 0, 0 < c <= 1;
(3) the conical-end model polynomial p(s) < 0 on 0 < s <= sqrt 2, and the strict R x H^3 values
    rho = 27/64, rho + p = 45/16 at alpha = 3/(2 sqrt 2);
(4) Gamma: u = C v (1 - v) gives ANEC integral -(2/3) C^2, and 1/u^2 is not integrable on (0, 1)
    (affine completeness).
-/

namespace CornerCert

noncomputable section

/-- Discriminant factor Q_d on Gamma. -/
def Qd (s q : ℝ) : ℝ := (182 + 126 * s) - (251 + 177 * s) * q
/-- Discriminant factor Q_4 on Gamma. -/
def Q4 (s q : ℝ) : ℝ := (36 + 26 * s) * q ^ 2 - (81 + 60 * s) * q + (42 + 28 * s)
/-- Four times the diagonal entry d of the (v,w) block of S on Gamma. -/
def d4 (s q : ℝ) : ℝ := (11 + 6 * s) * q ^ 2 + (27 + 30 * s) * q - (23 + 24 * s)
/-- Sixteen times the transverse eigenvalue p_y on Gamma. -/
def py16 (s q : ℝ) : ℝ := (828 + 612 * s) * q ^ 2 - (1058 + 810 * s) * q + (457 + 318 * s)

/-- WEC on Gamma: Delta > 0, rho = sqrt Delta - d > 0, rho + p_y > 0 for 0 < q <= 1/4. -/
def ClauseGamma : Prop :=
  ∀ q : ℝ, 0 < q → q ≤ 1 / 4 →
    let s := Real.sqrt 2
    let Δ := 3 / 8 * q * Qd s q * Q4 s q
    0 < Δ ∧ 0 < Real.sqrt Δ - d4 s q / 4 ∧ 0 < Real.sqrt Δ - d4 s q / 4 + py16 s q / 16

/-- First-order horizon coefficient is positive on every generator of the disc. -/
def ClauseHorizon : Prop :=
  ∀ c : ℝ, 0 < c → c ≤ 1 →
    0 < 7 / 2 * c ^ 4 * ((35 + 24 * Real.sqrt 2) - (9 + 6 * Real.sqrt 2) * c ^ 2)

/-- Model energy-density polynomial (corner2 sec 9.3) is negative on 0 < s <= sqrt 2,
and the R x H^3 end at alpha = 3/(2 sqrt 2), b = 1 is strict. -/
def ClauseModel : Prop :=
  (∀ s : ℝ, 0 < s → s ≤ Real.sqrt 2 →
    228 * s ^ 5 + 377 * s ^ 4 - 744 * s ^ 3 - 1436 * s ^ 2 - 960 * s - 108 < 0) ∧
  (let a : ℝ := 3 / (2 * Real.sqrt 2)
   3 * a ^ 2 * (a ^ 2 - 1) = 27 / 64 ∧ a ^ 2 * (4 * a ^ 2 - 2) = 45 / 16)

/-- ANEC value and affine completeness of Gamma for u = C v (1 - v). -/
def ClauseGammaGeom : Prop :=
  ∀ C : ℝ, 0 < C →
    (∫ v in (0 : ℝ)..1, 2 * (C * v * (1 - v)) * (-2 * C)) = -(2 / 3) * C ^ 2 ∧
    ¬ MeasureTheory.IntegrableOn (fun v : ℝ => 1 / (C * v * (1 - v)) ^ 2) (Set.Ioo 0 1)

theorem corner_cert : ClauseGamma ∧ ClauseHorizon ∧ ClauseModel ∧ ClauseGammaGeom := by
  sorry

end

end CornerCert
