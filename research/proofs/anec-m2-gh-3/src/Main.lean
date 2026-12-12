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

lemma alg_ok (Ekk Ekl Ekx Eky Exx Exy Eyy : ℝ) (hkl : 0 ≤ Ekl)
    (hnec : ∀ a b p q : ℝ, 0 ≤ a → 2 * a * b = p ^ 2 + q ^ 2 →
      0 ≤ Eq Ekk Ekl Ekx Eky Exx Exy Eyy a b p q)
    (a b p q : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : p ^ 2 + q ^ 2 ≤ 2 * a * b) :
    0 ≤ Eq Ekk Ekl Ekx Eky Exx Exy Eyy a b p q := by
  rcases eq_or_lt_of_le ha with h0 | hpos
  · subst h0
    have hp : p ^ 2 + q ^ 2 = 0 := le_antisymm (by linarith) (by positivity)
    have hp0 : p = 0 := by nlinarith [sq_nonneg p, sq_nonneg q]
    have hq0 : q = 0 := by nlinarith [sq_nonneg p, sq_nonneg q]
    subst hp0; subst hq0
    simp [Eq]
  · set b' := (p ^ 2 + q ^ 2) / (2 * a) with hb'
    have hnull : 2 * a * b' = p ^ 2 + q ^ 2 := by rw [hb']; field_simp
    have hle : b' ≤ b := by
      rw [hb', div_le_iff₀ (by linarith)]; linarith
    have h1 := hnec a b' p q ha hnull
    have e : Eq Ekk Ekl Ekx Eky Exx Exy Eyy a b p q
        = Eq Ekk Ekl Ekx Eky Exx Exy Eyy a b' p q + 2 * Ekl * a * (b - b') := by
      simp only [Eq]; ring
    rw [e]
    have : 0 ≤ 2 * Ekl * a * (b - b') := by
      have := mul_nonneg (mul_nonneg hkl ha) (sub_nonneg.mpr hle); nlinarith
    linarith

lemma exp_bounds (F : ℝ) (hF0 : 0 < F) (hF1 : F ≤ 1 / 50) :
    Real.exp (2 * G F) ≤ 1 + 2 * F + 13 / 5 * F ^ 2 + 3 * F ^ 3 ∧
    1 + (2 * F + 3 / 5 * F ^ 2) + (2 * F + 3 / 5 * F ^ 2) ^ 2 / 2
      + (2 * F + 3 / 5 * F ^ 2) ^ 3 / 6 - (2 * F + 3 / 5 * F ^ 2) ^ 4 * (5 / 96)
      ≤ Real.exp (2 * G F) := by
  set y := 2 * G F with hy
  have hy0 : 0 ≤ y := by rw [hy, G]; positivity
  have hy1 : y ≤ 1 / 20 := by rw [hy, G]; nlinarith
  have hb := Real.exp_bound (x := y) (by rw [abs_of_nonneg hy0]; linarith) (n := 4) (by norm_num)
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, Nat.succ_eq_add_one,
    Nat.cast_ofNat, abs_of_nonneg hy0] at hb
  norm_num at hb
  have hE := abs_le.mp hb
  set E := Real.exp y with hEdef
  have hup : E ≤ 1 + y + y ^ 2 / 2 + y ^ 3 / 6 + y ^ 4 * (5 / 96) := by nlinarith [hE.2]
  have hlo : 1 + y + y ^ 2 / 2 + y ^ 3 / 6 - y ^ 4 * (5 / 96) ≤ E := by nlinarith [hE.1]
  have hyF : y = 2 * F + 3 / 5 * F ^ 2 := by rw [hy, G]; ring
  have hE2 : Real.exp (2 * G F) = E := rfl
  have hF2 : F ^ 2 ≤ F / 50 := by nlinarith
  have hF3 : F ^ 3 ≤ F ^ 2 / 50 := by nlinarith [sq_nonneg F]
  have hF4 : F ^ 4 ≤ F ^ 3 / 50 := by nlinarith [pow_nonneg hF0.le 3]
  have hyF2 : y ≤ 503 / 250 * F := by rw [hyF]; nlinarith
  have hU : E ≤ 1 + 2 * F + 13 / 5 * F ^ 2 + 3 * F ^ 3 := by
    have h3 : y ^ 3 ≤ (503 / 250 * F) ^ 3 := pow_le_pow_left₀ hy0 hyF2 3
    have h4 : y ^ 4 ≤ y ^ 3 / 20 := by
      have := mul_le_mul_of_nonneg_left hy1 (pow_nonneg hy0 3); nlinarith
    have hA : y + y ^ 2 / 2 = 2 * F + 13 / 5 * F ^ 2 + 6 / 5 * F ^ 3 + 9 / 50 * F ^ 4 := by
      rw [hyF]; ring
    have h3x : (503 / 250 * F) ^ 3 = 127263527 / 15625000 * F ^ 3 := by ring
    have hy3 := pow_nonneg hy0 3
    linarith [hE.2]
  refine ⟨hU, ?_⟩
  rw [hyF] at hlo
  exact hlo

lemma small_facts (β F : ℝ) (hβ4 : β ≤ 4) (hF0 : 0 < F) (hF1 : F ≤ 1 / 50) :
    F ^ 2 ≤ F / 50 ∧ F ^ 3 ≤ F ^ 2 / 50 ∧ F ^ 4 ≤ F ^ 3 / 50 ∧ F * β ≤ 4 * F ∧
      F ^ 2 * β ≤ 4 * F ^ 2 := by
  refine ⟨by nlinarith, by nlinarith [sq_nonneg F], by nlinarith [pow_nonneg hF0.le 3],
    by nlinarith, by nlinarith [sq_nonneg F]⟩

lemma p_ok (β F : ℝ) (hβ1 : 1 ≤ β) (hβ4 : β ≤ 4) (hF0 : 0 < F) (hF1 : F ≤ 1 / 50) :
    0 ≤ Pbr β F (G F) (1 + 3 / 5 * F) (3 / 5) 0 0 := by
  obtain ⟨hU, -⟩ := exp_bounds F hF0 hF1
  obtain ⟨hF2, hF3, hF4, hβF, hβF2⟩ := small_facts β F hβ4 hF0 hF1
  set E := Real.exp (2 * G F) with hE2
  have hsplit : Pbr β F (G F) (1 + 3 / 5 * F) (3 / 5) 0 0
      = (162*F^7*β/625 + 486*F^7/625 + 216*F^6*β/125 + 648*F^6/125 + 432*F^5*β/125
          + 1296*F^5/125 + 6*F^4*β/5 + 18*F^4/5 - 14*F^3*β/5 - 282*F^3/25 - 2*F^2*β
          - 66*F^2/5 + 14*F/5 + 1)
        + (9*F^3/25 + 6*F^2/5 - F/5 - 1) * E := by
    simp only [Pbr, hE2]; ring
  have hc : 9*F^3/25 + 6*F^2/5 - F/5 - 1 ≤ 0 := by nlinarith
  have hmul := mul_le_mul_of_nonpos_left hU hc
  have hq : 0 ≤ 162*F^6*β/625 + 486*F^6/625 + 216*F^5*β/125 + 783*F^5/125 + 432*F^4*β/125
      + 1863*F^4/125 + 6*F^3*β/5 + 171*F^3/25 - 14*F^2*β/5 - 301*F^2/25 - 2*F*β - 15*F
      + 3/5 := by
    have hpos : 0 ≤ 162*F^6*β/625 + 486*F^6/625 + 216*F^5*β/125 + 783*F^5/125
        + 432*F^4*β/125 + 1863*F^4/125 + 6*F^3*β/5 + 171*F^3/25 := by
      have := hF0.le; have : 0 ≤ β := by linarith
      positivity
    linarith
  have e2 : (162*F^7*β/625 + 486*F^7/625 + 216*F^6*β/125 + 648*F^6/125 + 432*F^5*β/125
          + 1296*F^5/125 + 6*F^4*β/5 + 18*F^4/5 - 14*F^3*β/5 - 282*F^3/25 - 2*F^2*β
          - 66*F^2/5 + 14*F/5 + 1)
        + (9*F^3/25 + 6*F^2/5 - F/5 - 1) * (1 + 2 * F + 13 / 5 * F ^ 2 + 3 * F ^ 3)
      = F * (162*F^6*β/625 + 486*F^6/625 + 216*F^5*β/125 + 783*F^5/125 + 432*F^4*β/125
        + 1863*F^4/125 + 6*F^3*β/5 + 171*F^3/25 - 14*F^2*β/5 - 301*F^2/25 - 2*F*β - 15*F
        + 3/5) := by ring
  rw [hsplit]
  linarith only [hmul, e2, mul_nonneg hF0.le hq]

lemma q_ok (β F : ℝ) (hβ1 : 1 ≤ β) (hβ4 : β ≤ 4) (hF0 : 0 < F) (hF1 : F ≤ 1 / 50) :
    0 ≤ Qbr β F (G F) (1 + 3 / 5 * F) (3 / 5) 0 := by
  have h := Real.add_one_le_exp (2 * G F)
  have hg : 0 ≤ 1 + 3 / 5 * F := by linarith
  have hm := mul_le_mul_of_nonneg_left h hg
  simp only [Qbr, G] at hm ⊢
  have hβ0 : 0 ≤ β - 1 := by linarith
  nlinarith [mul_nonneg hF0.le hβ0, mul_nonneg (mul_nonneg hF0.le hF0.le) hβ0, mul_nonneg (mul_nonneg hF0.le hF0.le) hF0.le, mul_nonneg (mul_nonneg (mul_nonneg hF0.le hF0.le) hF0.le) hβ0, mul_nonneg hF0.le hF0.le]
lemma k_ok (β F : ℝ) (hβ1 : 1 ≤ β) (hβ4 : β ≤ 4) (hF0 : 0 < F) (hF1 : F ≤ 1 / 50) :
    0 ≤ Kbr β F (G F) (1 + 3 / 5 * F) (3 / 5) 0 0 := by
  obtain ⟨hU, -⟩ := exp_bounds F hF0 hF1
  obtain ⟨hF2, hF3, hF4, hβF, hβF2⟩ := small_facts β F hβ4 hF0 hF1
  set E := Real.exp (2 * G F) with hE2
  have hsplit : Kbr β F (G F) (1 + 3 / 5 * F) (3 / 5) 0 0
      = (81*F^7*β/625 + 243*F^7/625 + 108*F^6*β/125 + 324*F^6/125 + 54*F^5*β/125
          + 162*F^5/125 - 24*F^4*β/5 - 72*F^4/5 - 43*F^3*β/5 - 681*F^3/25 - 4*F^2*β
          - 78*F^2/5 + 43*F/5 + 2)
        + (-9*F^3/25 - 6*F^2/5 - 17*F/5 - 2) * E := by
    simp only [Kbr, hE2]; ring
  have hc : -9*F^3/25 - 6*F^2/5 - 17*F/5 - 2 ≤ 0 := by linarith [pow_nonneg hF0.le 3, sq_nonneg F]
  have hmul := mul_le_mul_of_nonpos_left hU hc
  have hq : 0 ≤ 81*F^6*β/625 + 243*F^6/625 + 108*F^5*β/125 + 189*F^5/125 + 54*F^4*β/125
      - 81*F^4/25 - 24*F^3*β/5 - 711*F^3/25 - 43*F^2*β/5 - 1121*F^2/25 - 4*F*β
      - 144*F/5 + 6/5 := by
    have hpos : 0 ≤ 81*F^6*β/625 + 243*F^6/625 + 108*F^5*β/125 + 189*F^5/125
        + 54*F^4*β/125 := by
      have := hF0.le; have : 0 ≤ β := le_trans zero_le_one hβ1
      positivity
    have hβF3 : F ^ 3 * β ≤ F ^ 3 * 4 := mul_le_mul_of_nonneg_left hβ4 (pow_nonneg hF0.le 3)
    have h4n := pow_nonneg hF0.le 4
    linarith only [hpos, hβF3, h4n, hβF, hβF2, hF2, hF3, hF4, hF1, hF0]
  have e2 : (81*F^7*β/625 + 243*F^7/625 + 108*F^6*β/125 + 324*F^6/125 + 54*F^5*β/125
          + 162*F^5/125 - 24*F^4*β/5 - 72*F^4/5 - 43*F^3*β/5 - 681*F^3/25 - 4*F^2*β
          - 78*F^2/5 + 43*F/5 + 2)
        + (-9*F^3/25 - 6*F^2/5 - 17*F/5 - 2) * (1 + 2 * F + 13 / 5 * F ^ 2 + 3 * F ^ 3)
      = F * (81*F^6*β/625 + 243*F^6/625 + 108*F^5*β/125 + 189*F^5/125 + 54*F^4*β/125
        - 81*F^4/25 - 24*F^3*β/5 - 711*F^3/25 - 43*F^2*β/5 - 1121*F^2/25 - 4*F*β
        - 144*F/5 + 6/5) := by ring
  rw [hsplit]
  linarith only [hmul, e2, mul_nonneg hF0.le hq]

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
  exact ⟨fun Ekk Ekl Ekx Eky Exx Exy Eyy hkl hnec a b p q ha hb hc =>
    alg_ok Ekk Ekl Ekx Eky Exx Exy Eyy hkl hnec a b p q ha hb hc,
    fun β F h1 h4 h0 h50 => ⟨p_ok β F h1 h4 h0 h50, q_ok β F h1 h4 h0 h50, k_ok β F h1 h4 h0 h50⟩⟩

end WecWedge
