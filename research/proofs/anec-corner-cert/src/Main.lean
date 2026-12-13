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

lemma sqrt2_facts : 0 < Real.sqrt 2 ∧ Real.sqrt 2 ^ 2 = 2 ∧ Real.sqrt 2 < 3 / 2 := by
  have h0 : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨h0, h2, ?_⟩
  nlinarith

lemma clauseGamma : ClauseGamma := by
  intro q hq hq4
  obtain ⟨h0, h2, h3⟩ := sqrt2_facts
  set s := Real.sqrt 2 with hs
  have hQd : 0 < Qd s q := by unfold Qd; nlinarith
  have hQ4 : 0 < Q4 s q := by unfold Q4; nlinarith [sq_nonneg q]
  have hd : d4 s q < 0 := by unfold d4; nlinarith [sq_nonneg q]
  have hp : 0 < py16 s q := by unfold py16; nlinarith [sq_nonneg q]
  have hΔ : 0 < 3 / 8 * q * Qd s q * Q4 s q := by positivity
  have hsq := Real.sqrt_nonneg (3 / 8 * q * Qd s q * Q4 s q)
  refine ⟨hΔ, ?_, ?_⟩ <;> linarith

lemma clauseHorizon : ClauseHorizon := by
  intro c hc hc1
  obtain ⟨h0, h2, h3⟩ := sqrt2_facts
  have hc2 : c ^ 2 ≤ 1 := by nlinarith
  have hpos : 0 < (35 + 24 * Real.sqrt 2) - (9 + 6 * Real.sqrt 2) * c ^ 2 := by nlinarith
  positivity

lemma clauseModel : ClauseModel := by
  obtain ⟨h0, h2, h3⟩ := sqrt2_facts
  refine ⟨?_, ?_⟩
  · intro s hs hs2
    have hss : s ^ 2 ≤ 2 := by nlinarith
    have h4 : s ^ 4 ≤ 2 * s ^ 2 := by nlinarith [sq_nonneg s]
    have h5 : s ^ 5 ≤ 2 * s ^ 3 := by nlinarith [pow_pos hs 3]
    nlinarith [pow_pos hs 3, sq_nonneg s]
  · have ha : (3 / (2 * Real.sqrt 2)) ^ 2 = 9 / 8 := by
      rw [div_pow, mul_pow, h2]; norm_num
    simp only
    rw [ha]; norm_num

lemma anec_integral (C : ℝ) :
    (∫ v in (0 : ℝ)..1, 2 * (C * v * (1 - v)) * (-2 * C)) = -(2 / 3) * C ^ 2 := by
  have hF : ∀ x ∈ Set.uIcc (0 : ℝ) 1,
      HasDerivAt (fun v : ℝ => -4 * C ^ 2 * (v ^ 2 / 2 - v ^ 3 / 3))
        (2 * (C * x * (1 - x)) * (-2 * C)) x := by
    intro x _
    have := ((hasDerivAt_pow 2 x).div_const 2).sub ((hasDerivAt_pow 3 x).div_const 3)
    convert this.const_mul (-4 * C ^ 2) using 1
    push_cast; ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF (by apply Continuous.intervalIntegrable; fun_prop)]
  ring

lemma not_integrable (C : ℝ) (hC : 0 < C) :
    ¬ MeasureTheory.IntegrableOn (fun v : ℝ => 1 / (C * v * (1 - v)) ^ 2) (Set.Ioo 0 1) := by
  intro h
  have hsub : MeasureTheory.IntegrableOn (fun v : ℝ => 1 / (C * v * (1 - v)) ^ 2)
      (Set.Ioo 0 (1 / 2)) := h.mono_set (Set.Ioo_subset_Ioo_right (by norm_num))
  have hrp : MeasureTheory.IntegrableOn (fun v : ℝ => v ^ (-2 : ℝ)) (Set.Ioo 0 (1 / 2)) := by
    refine MeasureTheory.Integrable.mono' (hsub.const_mul (C ^ 2)) ?_ ?_
    · exact (Measurable.aestronglyMeasurable (by fun_prop))
    · refine (MeasureTheory.ae_restrict_iff' measurableSet_Ioo).mpr (Filter.Eventually.of_forall ?_)
      intro v hv
      obtain ⟨hv0, hv1⟩ := hv
      have hvpos : 0 < v := hv0
      have h1v : 0 < 1 - v := by linarith
      have h1v' : 1 - v ≤ 1 := by linarith
      rw [Real.norm_eq_abs, abs_of_pos (Real.rpow_pos_of_pos hvpos _)]
      rw [Real.rpow_neg hvpos.le, show ((2 : ℝ)) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
      have hden : 0 < (C * v * (1 - v)) ^ 2 := by positivity
      rw [mul_one_div, le_div_iff₀ hden]
      have hv2 : 0 < v ^ 2 := by positivity
      rw [inv_mul_eq_div, div_le_iff₀ hv2]
      have : (1 - v) ^ 2 ≤ 1 := by nlinarith
      nlinarith [sq_nonneg C, mul_pos (pow_pos hC 2) hv2]
  have := (intervalIntegral.integrableOn_Ioo_rpow_iff (s := (-2 : ℝ)) (t := 1 / 2) (by norm_num)).mp hrp
  norm_num at this

lemma clauseGammaGeom : ClauseGammaGeom := fun C hC => ⟨anec_integral C, not_integrable C hC⟩

theorem corner_cert : ClauseGamma ∧ ClauseHorizon ∧ ClauseModel ∧ ClauseGammaGeom :=
  ⟨clauseGamma, clauseHorizon, clauseModel, clauseGammaGeom⟩

end

end CornerCert
