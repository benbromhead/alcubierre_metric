import Mathlib
import Lemmas.W2PaCert

open Real MeasureTheory
open scoped ContDiff
open Filter
open scoped Topology

noncomputable section
namespace MasterConjecture

namespace Pa

lemma qx_eq (T : ℝ) : qP.eval T = 1000 - 1080 * (T ^ 2) + 868 * (T ^ 2) ^ 2 - 980 * (T ^ 2) ^ 3 + 1035 * (T ^ 2) ^ 4 - 1008 * (T ^ 2) ^ 5 + 669 * (T ^ 2) ^ 6 - 235 * (T ^ 2) ^ 7 := by
  rw [qP_eval]
  ring

lemma certQlo (x : ℝ) : 1000 - 1080 * x + 868 * x ^ 2 - 980 * x ^ 3 + 1035 * x ^ 4 - 1008 * x ^ 5 + 669 * x ^ 6 - 235 * x ^ 7 - 268 = 732 * (x - 0) ^ 0 * (1 - x) ^ 7 + 4044 * (x - 0) ^ 1 * (1 - x) ^ 6 + 9760 * (x - 0) ^ 2 * (1 - x) ^ 5 + 12780 * (x - 0) ^ 3 * (1 - x) ^ 4 + 9815 * (x - 0) ^ 4 * (1 - x) ^ 3 + 4069 * (x - 0) ^ 5 * (1 - x) ^ 2 + 822 * (x - 0) ^ 6 * (1 - x) ^ 1 + 1 * (x - 0) ^ 7 * (1 - x) ^ 0 := by
  ring

lemma certQhi (x : ℝ) : 1001 - (1000 - 1080 * x + 868 * x ^ 2 - 980 * x ^ 3 + 1035 * x ^ 4 - 1008 * x ^ 5 + 669 * x ^ 6 - 235 * x ^ 7) = 1 * (x - 0) ^ 0 * (1 - x) ^ 7 + 1087 * (x - 0) ^ 1 * (1 - x) ^ 6 + 5633 * (x - 0) ^ 2 * (1 - x) ^ 5 + 12875 * (x - 0) ^ 3 * (1 - x) ^ 4 + 15840 * (x - 0) ^ 4 * (1 - x) ^ 3 + 11324 * (x - 0) ^ 5 * (1 - x) ^ 2 + 4309 * (x - 0) ^ 6 * (1 - x) ^ 1 + 732 * (x - 0) ^ 7 * (1 - x) ^ 0 := by
  ring

lemma qP_bounds (T : ℝ) (hT : T ^ 2 ≤ 1) : 268 ≤ qP.eval T ∧ qP.eval T ≤ 1001 := by
  rw [qx_eq]
  have hx0 : 0 ≤ T ^ 2 := sq_nonneg T
  generalize T ^ 2 = x at *
  have c1 := certQlo x
  have c2 := certQhi x
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  have p1 : 0 ≤ 732 * (x - 0) ^ 0 * (1 - x) ^ 7 + 4044 * (x - 0) ^ 1 * (1 - x) ^ 6 + 9760 * (x - 0) ^ 2 * (1 - x) ^ 5 + 12780 * (x - 0) ^ 3 * (1 - x) ^ 4 + 9815 * (x - 0) ^ 4 * (1 - x) ^ 3 + 4069 * (x - 0) ^ 5 * (1 - x) ^ 2 + 822 * (x - 0) ^ 6 * (1 - x) ^ 1 + 1 * (x - 0) ^ 7 * (1 - x) ^ 0 := by
    generalize x - 0 = a at *
    generalize 1 - x = b at *
    positivity
  have p2 : 0 ≤ 1 * (x - 0) ^ 0 * (1 - x) ^ 7 + 1087 * (x - 0) ^ 1 * (1 - x) ^ 6 + 5633 * (x - 0) ^ 2 * (1 - x) ^ 5 + 12875 * (x - 0) ^ 3 * (1 - x) ^ 4 + 15840 * (x - 0) ^ 4 * (1 - x) ^ 3 + 11324 * (x - 0) ^ 5 * (1 - x) ^ 2 + 4309 * (x - 0) ^ 6 * (1 - x) ^ 1 + 732 * (x - 0) ^ 7 * (1 - x) ^ 0 := by
    generalize x - 0 = a at *
    generalize 1 - x = b at *
    positivity
  constructor <;> linarith

lemma qP_pos (c t : ℝ) : 0 < qP.eval (Th c t) := by
  have := (qP_bounds (Th c t) (Th_sq_lt c t).le).1
  linarith

def aW (c : ℝ) : ℝ → ℝ := fun t => 616 / c * Real.cosh (c * t) / qP.eval (Th c t)

lemma r_bound (y : ℝ) (h0 : 0 ≤ y) (h1 : y ≤ 1) : |(786665 / 2048) + (-319255 / 3072) * y ^ 1 + (347369 / 3840) * y ^ 2 + (-279831 / 4480) * y ^ 3 + (99923 / 1680) * y ^ 4 + (-6311 / 168) * y ^ 5 + (235 / 14) * y ^ 6| ≤ (162310051 / 215040) := by
  have p1 : 0 ≤ y ^ 1 := pow_nonneg h0 1
  have q1 : y ^ 1 ≤ 1 := pow_le_one₀ h0 h1
  have p2 : 0 ≤ y ^ 2 := pow_nonneg h0 2
  have q2 : y ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have p3 : 0 ≤ y ^ 3 := pow_nonneg h0 3
  have q3 : y ^ 3 ≤ 1 := pow_le_one₀ h0 h1
  have p4 : 0 ≤ y ^ 4 := pow_nonneg h0 4
  have q4 : y ^ 4 ≤ 1 := pow_le_one₀ h0 h1
  have p5 : 0 ≤ y ^ 5 := pow_nonneg h0 5
  have q5 : y ^ 5 ≤ 1 := pow_le_one₀ h0 h1
  have p6 : 0 ≤ y ^ 6 := pow_nonneg h0 6
  have q6 : y ^ 6 ≤ 1 := pow_le_one₀ h0 h1
  rw [abs_le]
  constructor <;> linarith

section
variable {c : ℝ} (hc : 0 < c)
include hc

lemma aW_ge_cosh (t : ℝ) : 616 / 1001 / c * Real.cosh (c * t) ≤ aW c t := by
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have hC := Real.cosh_pos (c * t)
  unfold aW
  rw [show 616 / 1001 / c * Real.cosh (c * t) = 616 / c * Real.cosh (c * t) / 1001 by
    field_simp]
  exact div_le_div_of_nonneg_left (by positivity) (by linarith) hq.2

lemma aW_ge (t : ℝ) : 616 / 1001 / c ≤ aW c t := by
  have h := aW_ge_cosh hc t
  have h1 := Real.one_le_cosh (c * t)
  have h0 : 0 < 616 / 1001 / c := by positivity
  nlinarith

lemma aW_pos (t : ℝ) : 0 < aW c t := lt_of_lt_of_le (by positivity) (aW_ge hc t)

lemma contDiff_aW : ContDiff ℝ ∞ (aW c) := by
  have hT := contDiff_Th c
  have e : (fun t => qP.eval (Th c t)) = fun t => 1000 - 1080 * Th c t ^ 2 + 868 * Th c t ^ 4 - 980 * Th c t ^ 6 + 1035 * Th c t ^ 8 - 1008 * Th c t ^ 10 + 669 * Th c t ^ 12 - 235 * Th c t ^ 14 :=
    funext fun t => qP_eval _
  have hq : ContDiff ℝ ∞ (fun t => qP.eval (Th c t)) := by
    rw [e]
    fun_prop
  exact (contDiff_const.mul (contDiff_cosh_mul c)).div hq (fun t => (qP_pos c t).ne')

lemma hasDerivAt_aW (t : ℝ) :
    HasDerivAt (aW c) (c * (n1P.eval (Th c t) / qP.eval (Th c t)) * aW c t) t := by
  have hq := (qP_pos c t).ne'
  have hC := (Real.cosh_pos (c * t)).ne'
  have h := ((hasDerivAt_cosh_mul c t).const_mul (616 / c)).div
    (hasDerivAt_evalTh qP c t) hq
  unfold aW
  refine h.congr_deriv ?_
  simp only [n1P, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
    Polynomial.eval_one, Polynomial.eval_pow]
  unfold Th
  field_simp

lemma hub_aW : hub (aW c) = fun t => c ^ 1 * (n1P.eval (Th c t) / qP.eval (Th c t) ^ (0 + 1)) := by
  funext t
  unfold hub
  rw [(hasDerivAt_aW hc t).deriv]
  have := (aW_pos hc t).ne'
  field_simp
  simp

end

lemma deriv_cratTh (n : Polynomial ℝ) (k m : ℕ) (c : ℝ) :
    deriv (fun t => c ^ m * (n.eval (Th c t) / qP.eval (Th c t) ^ (k + 1)))
      = fun t => c ^ (m + 1) * ((dnum n qP k).eval (Th c t) / qP.eval (Th c t) ^ (k + 2)) := by
  funext t
  refine (((hasDerivAt_ratTh n qP k c t (qP_pos c t).ne').const_mul (c ^ m)).congr_deriv ?_).deriv
  ring

lemma d1_aW {c : ℝ} (hc : 0 < c) :
    deriv (hub (aW c)) = fun t => c ^ 2 * (n2P.eval (Th c t) / qP.eval (Th c t) ^ (1 + 1)) := by
  rw [hub_aW hc, deriv_cratTh]
  rfl

lemma d2_aW {c : ℝ} (hc : 0 < c) :
    deriv (deriv (hub (aW c))) = fun t => c ^ 3 * (n3P.eval (Th c t) / qP.eval (Th c t) ^ (2 + 1)) := by
  rw [d1_aW hc, deriv_cratTh]
  rfl

lemma d3_aW {c : ℝ} (hc : 0 < c) :
    deriv (deriv (deriv (hub (aW c)))) = fun t => c ^ 4 * (n4P.eval (Th c t) / qP.eval (Th c t) ^ 4) := by
  rw [d2_aW hc, deriv_cratTh]
  rfl

lemma u_aW {c : ℝ} (hc : 0 < c) (t : ℝ) :
    1 / aW c t ^ 2 = c ^ 2 / 379456 * (1 - Th c t ^ 2) * qP.eval (Th c t) ^ 2 := by
  have hq := (qP_pos c t).ne'
  have hC := (Real.cosh_pos (c * t)).ne'
  rw [one_sub_Th_sq]
  unfold aW
  field_simp
  ring

lemma N_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    rA (-α) (-β) (aW c) t - qA (-α) (-β) (aW c) t
      = c ^ 2 * EN (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) (n3P.eval (Th c t)) (n4P.eval (Th c t)) / qP.eval (Th c t) ^ 4 := by
  have hq := (qP_pos c t).ne'
  simp only [rA, qA, piE, sigE, h1A, h1A1, h3A]
  rw [d3_aW hc, d2_aW hc, d1_aW hc, hub_aW hc, u_aW hc]
  simp only [EN]
  field_simp
  ring

lemma R_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    rA (-α) (-β) (aW c) t
      = c ^ 2 * ER (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) (n3P.eval (Th c t)) / qP.eval (Th c t) ^ 4 := by
  have hq := (qP_pos c t).ne'
  simp only [rA, piE, h1A1]
  rw [d2_aW hc, d1_aW hc, hub_aW hc, u_aW hc]
  simp only [ER]
  field_simp
  ring

lemma F_aW {c : ℝ} (hc : 0 < c) (α β t : ℝ) :
    1 - α / 3 * scalH (aW c) t - 4 * β * ((hub (aW c) t ^ 2 + 1 / aW c t ^ 2) / 2)
      = EF (α * c ^ 2) (β * c ^ 2) (Th c t) (qP.eval (Th c t)) (n1P.eval (Th c t))
        (n2P.eval (Th c t)) / qP.eval (Th c t) ^ 2 := by
  have hq := (qP_pos c t).ne'
  simp only [scalH]
  rw [d1_aW hc, hub_aW hc, u_aW hc]
  simp only [EF]
  field_simp
  ring

section
variable {c α β : ℝ} (hc : 0 < c) (hA1 : (-1641 / 50000) ≤ α * c ^ 2) (hA2 : α * c ^ 2 ≤ (-2609 / 100000))
  (hB : β * c ^ 2 = (-1595 / 1346) * (α * c ^ 2) + (12844107 / 67300000))
include hc hA1 hA2 hB

lemma N_aW_nonneg (t : ℝ) : 0 ≤ rA (-α) (-β) (aW c) t - qA (-α) (-β) (aW c) t := by
  rw [N_aW hc, EN_eq, hB]
  have hx := Th_sq_lt c t
  have := pN_nonneg (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  have : 0 < 1 - Th c t ^ 2 := by linarith
  positivity

lemma R_aW_nonneg (t : ℝ) : 0 ≤ rA (-α) (-β) (aW c) t := by
  rw [R_aW hc, ER_eq, hB]
  have hx := Th_sq_lt c t
  have := pR_nonneg (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  positivity

lemma F_aW_pos (t : ℝ) :
    0 < 1 - α / 3 * scalH (aW c) t - 4 * β * ((hub (aW c) t ^ 2 + 1 / aW c t ^ 2) / 2) := by
  rw [F_aW hc, EF_eq, hB]
  have hx := Th_sq_lt c t
  have := pF_pos (sq_nonneg (Th c t)) hx.le hA1 hA2
  have := qP_pos c t
  positivity

end

def etaW (c : ℝ) (t : ℝ) : ℝ :=
  1 / 616 * ((1261335 / 2048) * Real.arctan (Real.sinh (c * t))
    + Th c t * (Real.cosh (c * t))⁻¹ * ((786665 / 2048) + (-319255 / 3072) * Th c t ^ 2 + (347369 / 3840) * Th c t ^ 4 + (-279831 / 4480) * Th c t ^ 6 + (99923 / 1680) * Th c t ^ 8 + (-6311 / 168) * Th c t ^ 10 + (235 / 14) * Th c t ^ 12))

lemma etaW_neg (c t : ℝ) : etaW c (-t) = -etaW c t := by
  unfold etaW Th
  simp only [mul_neg, Real.sinh_neg, Real.cosh_neg, Real.arctan_neg]
  ring

section
variable {c : ℝ} (hc : 0 < c)
include hc

lemma hasDerivAt_etaW (t : ℝ) : HasDerivAt (etaW c) (1 / aW c t) t := by
  have hC := (Real.cosh_pos (c * t)).ne'
  have hq := (qP_pos c t).ne'
  have hA : HasDerivAt (fun t => Real.arctan (Real.sinh (c * t))) (c * (Real.cosh (c * t))⁻¹) t := by
    have h2 := (Real.hasDerivAt_arctan (Real.sinh (c * t))).comp t (hasDerivAt_sinh_mul c t)
    refine h2.congr_deriv ?_
    have e : 1 + Real.sinh (c * t) ^ 2 = Real.cosh (c * t) ^ 2 := by rw [Real.cosh_sq]; ring
    rw [e]
    field_simp
  have hS : HasDerivAt (fun t => (Real.cosh (c * t))⁻¹) (-(c * Th c t * (Real.cosh (c * t))⁻¹)) t := by
    refine ((hasDerivAt_cosh_mul c t).inv hC).congr_deriv ?_
    unfold Th
    field_simp
  have hT := hasDerivAt_Th c t
  have hr := (((((((hasDerivAt_const t ((786665 / 2048) : ℝ)).add ((hT.pow 2).const_mul ((-319255 / 3072) : ℝ))).add ((hT.pow 4).const_mul ((347369 / 3840) : ℝ))).add ((hT.pow 6).const_mul ((-279831 / 4480) : ℝ))).add ((hT.pow 8).const_mul ((99923 / 1680) : ℝ))).add ((hT.pow 10).const_mul ((-6311 / 168) : ℝ))).add ((hT.pow 12).const_mul ((235 / 14) : ℝ)))
  have h := ((hA.const_mul (1261335 / 2048)).add ((hT.mul hS).mul hr)).const_mul (1 / 616)
  unfold etaW
  refine h.congr_deriv ?_
  simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.pow_apply, Nat.cast_ofNat,
    show (2 : ℕ) - 1 = 1 from rfl, show (4 : ℕ) - 1 = 3 from rfl, show (6 : ℕ) - 1 = 5 from rfl, show (8 : ℕ) - 1 = 7 from rfl, show (10 : ℕ) - 1 = 9 from rfl, show (12 : ℕ) - 1 = 11 from rfl, pow_one]
  unfold aW
  rw [qP_eval]
  field_simp
  ring

lemma etaW_mono : Monotone (etaW c) :=
  monotone_of_deriv_nonneg (fun t => (hasDerivAt_etaW hc t).differentiableAt)
    (fun t => by rw [(hasDerivAt_etaW hc t).deriv]; exact (one_div_pos.2 (aW_pos hc t)).le)

lemma etaW_tendsto : Tendsto (etaW c) atTop (𝓝 ((1261335 / 1261568) * (π / 2))) := by
  have h1 : Tendsto (fun t => Real.arctan (Real.sinh (c * t))) atTop (𝓝 (π / 2)) :=
    (tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).comp (tendsto_sinh_mul hc)
  have hz : Tendsto (fun t => (162310051 / 215040) * (Real.cosh (c * t))⁻¹) atTop (𝓝 0) := by
    simpa using ((tendsto_cosh_mul hc).inv_tendsto_atTop).const_mul ((162310051 / 215040) : ℝ)
  have h2 : Tendsto (fun t => Th c t * (Real.cosh (c * t))⁻¹ * ((786665 / 2048) + (-319255 / 3072) * Th c t ^ 2 + (347369 / 3840) * Th c t ^ 4 + (-279831 / 4480) * Th c t ^ 6 + (99923 / 1680) * Th c t ^ 8 + (-6311 / 168) * Th c t ^ 10 + (235 / 14) * Th c t ^ 12)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun t => ?_) hz
    have hT := Th_sq_lt c t
    have hTa := Th_abs c t
    have hC := Real.cosh_pos (c * t)
    have hr : |(786665 / 2048) + (-319255 / 3072) * Th c t ^ 2 + (347369 / 3840) * Th c t ^ 4 + (-279831 / 4480) * Th c t ^ 6 + (99923 / 1680) * Th c t ^ 8 + (-6311 / 168) * Th c t ^ 10 + (235 / 14) * Th c t ^ 12| ≤ (162310051 / 215040) := by
      have e : ((786665 / 2048) + (-319255 / 3072) * Th c t ^ 2 + (347369 / 3840) * Th c t ^ 4 + (-279831 / 4480) * Th c t ^ 6 + (99923 / 1680) * Th c t ^ 8 + (-6311 / 168) * Th c t ^ 10 + (235 / 14) * Th c t ^ 12) = (786665 / 2048) + (-319255 / 3072) * (Th c t ^ 2) ^ 1 + (347369 / 3840) * (Th c t ^ 2) ^ 2 + (-279831 / 4480) * (Th c t ^ 2) ^ 3 + (99923 / 1680) * (Th c t ^ 2) ^ 4 + (-6311 / 168) * (Th c t ^ 2) ^ 5 + (235 / 14) * (Th c t ^ 2) ^ 6 := by ring
      rw [e]
      exact r_bound _ (sq_nonneg _) hT.le
    rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_pos (inv_pos.2 hC)]
    have hi : 0 < (Real.cosh (c * t))⁻¹ := inv_pos.2 hC
    calc |Th c t| * (Real.cosh (c * t))⁻¹ * |(786665 / 2048) + (-319255 / 3072) * Th c t ^ 2 + (347369 / 3840) * Th c t ^ 4 + (-279831 / 4480) * Th c t ^ 6 + (99923 / 1680) * Th c t ^ 8 + (-6311 / 168) * Th c t ^ 10 + (235 / 14) * Th c t ^ 12|
        ≤ 1 * (Real.cosh (c * t))⁻¹ * (162310051 / 215040) := by gcongr
      _ = (162310051 / 215040) * (Real.cosh (c * t))⁻¹ := by ring
  have h := ((h1.const_mul (1261335 / 2048)).add h2).const_mul (1 / 616)
  have e : ((1261335 / 1261568) * (π / 2) : ℝ) = 1 / 616 * ((1261335 / 2048) * (π / 2) + 0) := by ring
  rw [e]
  exact h

lemma etaW_le (t : ℝ) : etaW c t ≤ (1261335 / 1261568) * (π / 2) :=
  (etaW_mono hc).ge_of_tendsto (etaW_tendsto hc) t

lemma etaW_abs (t : ℝ) : |etaW c t| ≤ (1261335 / 1261568) * (π / 2) := by
  have h1 := etaW_le hc t
  have h2 := etaW_le hc (-t)
  rw [etaW_neg] at h2
  rw [abs_le]
  constructor <;> linarith

lemma lipschitz_etaW : LipschitzWith ⟨1001 * c / 616, by positivity⟩ (etaW c) := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_etaW hc t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_etaW hc t).deriv]
  have ha := aW_pos hc t
  have hg := aW_ge hc t
  have h3 : ‖1 / aW c t‖ ≤ 1001 * c / 616 := by
    rw [Real.norm_eq_abs, abs_of_pos (one_div_pos.2 ha), div_le_iff₀ ha]
    have h5 : 1001 * c / 616 * (616 / 1001 / c) = 1 := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left hg (by positivity : (0:ℝ) ≤ 1001 * c / 616)]
  exact_mod_cast h3

lemma aW_atTop : Tendsto (aW c) atTop atTop :=
  tendsto_atTop_mono (aW_ge_cosh hc) ((tendsto_cosh_mul hc).const_mul_atTop (by positivity))

lemma aW_atBot : Tendsto (aW c) atBot atTop :=
  tendsto_atTop_mono (aW_ge_cosh hc) ((tendsto_cosh_mul_atBot hc).const_mul_atTop (by positivity))

lemma hub_aW_bound : ∃ C, ∀ t, |hub (aW c) t| ≤ C := by
  obtain ⟨M, hM⟩ := poly_bound n1P
  refine ⟨c * (M / 268), fun t => ?_⟩
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have h1 := hM (Th c t) (Th_abs c t)
  have hM0 : 0 ≤ M := (abs_nonneg _).trans h1
  rw [hub_aW hc]
  simp only [pow_one, zero_add]
  rw [abs_mul, abs_of_pos hc, abs_div, abs_of_pos (by linarith : (0:ℝ) < qP.eval (Th c t))]
  exact mul_le_mul_of_nonneg_left (div_le_div₀ hM0 h1 (by norm_num) hq.1) hc.le

lemma Y_aW_bound : ∃ C, ∀ t, |deriv (hub (aW c)) t - 1 / aW c t ^ 2| ≤ C := by
  obtain ⟨M, hM⟩ := poly_bound n2P
  refine ⟨c ^ 2 * (M / 268 ^ 2) + (1001 * c / 616) ^ 2, fun t => ?_⟩
  have hq := qP_bounds (Th c t) (Th_sq_lt c t).le
  have h1 := hM (Th c t) (Th_abs c t)
  have hM0 : 0 ≤ M := (abs_nonneg _).trans h1
  have ha := aW_pos hc t
  have hg := aW_ge hc t
  have hu : |1 / aW c t ^ 2| ≤ (1001 * c / 616) ^ 2 := by
    rw [abs_of_pos (by positivity), one_div, ← inv_pow]
    have : (aW c t)⁻¹ ≤ 1001 * c / 616 := by
      rw [inv_le_comm₀ ha (by positivity)]
      have e : (1001 * c / 616)⁻¹ = 616 / 1001 / c := by field_simp
      rw [e]; exact hg
    exact pow_le_pow_left₀ (inv_pos.2 ha).le this 2
  have hd : |deriv (hub (aW c)) t| ≤ c ^ 2 * (M / 268 ^ 2) := by
    rw [d1_aW hc]
    simp only
    rw [abs_mul, abs_of_pos (by positivity), abs_div,
      abs_of_pos (pow_pos (by linarith : (0:ℝ) < qP.eval (Th c t)) _)]
    refine mul_le_mul_of_nonneg_left (div_le_div₀ hM0 h1 (by norm_num) ?_) (by positivity)
    exact pow_le_pow_left₀ (by norm_num) hq.1 _
  calc |deriv (hub (aW c)) t - 1 / aW c t ^ 2|
      ≤ |deriv (hub (aW c)) t| + |1 / aW c t ^ 2| := abs_sub _ _
    _ ≤ _ := add_le_add hd hu

end


end Pa

end MasterConjecture
