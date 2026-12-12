import Mathlib
import Lemmas.W2Base2

open Real MeasureTheory
open scoped ContDiff
open Filter
open scoped Topology

noncomputable section
namespace MasterConjecture

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c) (hbc : 1 < c ^ 2 * b0 ^ 2)
include hb0 hc

lemma hasDerivAt_fA (t : ℝ) : HasDerivAt (fA b0 c) (1 / bA b0 c t) t := by
  have hc' : Real.cosh (c * t) ≠ 0 := (Real.cosh_pos _).ne'
  refine ((hasDerivAt_eta c hc t).div_const b0).congr_deriv ?_
  unfold bA
  field_simp

lemma lipschitz_fA : LipschitzWith ⟨1 / b0, by positivity⟩ (fA b0 c) := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_fA hb0 hc t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_fA hb0 hc t).deriv]
  have hbt : 0 < bA b0 c t := lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  have h3 : ‖1 / bA b0 c t‖ ≤ 1 / b0 := by
    rw [Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact one_div_le_one_div_of_le hb0 (bA_ge hb0 c t)
  exact_mod_cast h3

include hbc

lemma cb_ge : 1 ≤ c * b0 := by
  by_contra h
  have h := not_le.mp h
  have h0 : 0 < c * b0 := mul_pos hc hb0
  nlinarith

lemma cos_fA_pos (t : ℝ) : 0 < Real.cos (fA b0 c t) := by
  have hd := cb_ge hb0 hc hbc
  have hd0 : 0 < c * b0 := mul_pos hc hb0
  have ha1 := Real.arctan_lt_pi_div_two (Real.sinh (c * t))
  have ha2 := Real.neg_pi_div_two_lt_arctan (Real.sinh (c * t))
  have e : fA b0 c t = Real.arctan (Real.sinh (c * t)) / (c * b0) := by
    unfold fA
    rw [div_div]
  rw [e]
  apply Real.cos_pos_of_mem_Ioo
  constructor
  · rcases le_or_gt 0 (Real.arctan (Real.sinh (c * t))) with h | h
    · have : 0 ≤ Real.arctan (Real.sinh (c * t)) / (c * b0) := div_nonneg h hd0.le
      linarith [Real.pi_pos]
    · have h2 : -Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ -Real.arctan (Real.sinh (c * t)) :=
        div_le_self (by linarith) hd
      have e2 : -Real.arctan (Real.sinh (c * t)) / (c * b0)
          = -(Real.arctan (Real.sinh (c * t)) / (c * b0)) := by ring
      linarith
  · rcases le_or_gt (Real.arctan (Real.sinh (c * t))) 0 with h | h
    · have : Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg h hd0.le
      linarith [Real.pi_pos]
    · have h2 : Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ Real.arctan (Real.sinh (c * t)) :=
        div_le_self h.le hd
      linarith

lemma Y_bA (t : ℝ) : deriv (hub (bA b0 c)) t - 1 / bA b0 c t ^ 2
    = (c ^ 2 - 1 / b0 ^ 2) * (1 - Th c t ^ 2) := by
  rw [hub_bA hb0.ne', d1_aP, u_bA hb0.ne']
  ring

lemma ck_pos : 0 < c ^ 2 - 1 / b0 ^ 2 := by
  have h2 : 0 < b0 ^ 2 := by positivity
  rw [sub_pos, div_lt_iff₀ h2]
  exact hbc

/-- AdS₃-sliced family: membership data give a counterexample. -/
lemma ads_family (T : MatterLaw) (hmem : Ein (adsm (bA b0 c)) ∈ T (adsm (bA b0 c))) :
    ¬ MC T A_true := by
  have hk := ck_pos hb0 hc hbc
  refine ads_counter (Hf := fun t => (c - 1 / (b0 ^ 2 * c)) * Th c t)
    (C := |c - 1 / (b0 ^ 2 * c)|) (bA_contDiff b0 c) hb0 (bA_ge hb0 c)
    (hasDerivAt_fA hb0 hc) (lipschitz_fA hb0 hc) (cos_fA_pos hb0 hc hbc) (fun t => ?_)
    (fun t => ?_) (fun t => ?_) T hmem
  · rw [Y_bA hb0 hc hbc]
    exact mul_pos hk (by linarith [Th_sq_lt c t])
  · rw [Y_bA hb0 hc hbc]
    refine ((hasDerivAt_Th c t).const_mul (c - 1 / (b0 ^ 2 * c))).congr_deriv ?_
    field_simp
  · rw [abs_mul]
    have := Th_abs c t
    exact mul_le_of_le_one_right (abs_nonneg _) this

lemma ads_family_nec {α β : ℝ}
    (n0 : 0 ≤ -2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 + 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (α - β) - 1)) :
    ¬ MC (T_anom α β) A_true := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  refine ads_family hb0 hc hbc _ (ein_ads_mem_anom (bA_contDiff b0 c) hpos
    (confFlat_ads (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)) (fun t => ?_))
  rw [NA_bA α β hb0.ne']
  have hx := Th_sq_lt c t
  have hx0 := sq_nonneg (Th c t)
  exact mul_nonneg (by linarith) (add_nonneg (mul_nonneg (by linarith) n0) (mul_nonneg hx0 n1))

lemma ads_family_wec {α β : ℝ}
    (n0 : 0 ≤ -2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 + 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (α - β) - 1))
    (p0 : 0 ≤ (1 / b0 ^ 2) ^ 2 * (α + β) + 4 * (1 / b0 ^ 2) * c ^ 2 * (α - β) - 1 / b0 ^ 2
          - 5 * α * (c ^ 2) ^ 2 - 2 * c ^ 2)
    (p1 : 0 ≤ 2 * (1 / b0 ^ 2) * c ^ 2 * (α - β) - 1 / b0 ^ 2 - 2 * α * (c ^ 2) ^ 2
          - 4 * β * (c ^ 2) ^ 2 - 5 * c ^ 2)
    (p2 : 0 ≤ -3 * c ^ 2 * (β * c ^ 2 + 1)) :
    ¬ MC (T_anomW α β) A_true := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  refine ads_family hb0 hc hbc _ (ein_ads_mem_anomW (bA_contDiff b0 c) hpos
    (confFlat_ads (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)) (fun t => ?_) (fun t => ?_))
  · rw [NA_bA α β hb0.ne']
    have hx := Th_sq_lt c t
    have hx0 := sq_nonneg (Th c t)
    exact mul_nonneg (by linarith) (add_nonneg (mul_nonneg (by linarith) n0) (mul_nonneg hx0 n1))
  · have key := qA_bA α β hb0.ne' c t
    have hx := Th_sq_lt c t
    have hx0 := sq_nonneg (Th c t)
    have s1 := mul_nonneg p0 (sq_nonneg (1 - Th c t ^ 2))
    have s2 := mul_nonneg p1 (mul_nonneg hx0 (by linarith : 0 ≤ 1 - Th c t ^ 2))
    have s3 := mul_nonneg p2 (sq_nonneg (Th c t ^ 2))
    linarith

end

/-- `α = 0`, `β < 0`, weak-energy law. -/
lemma clause_A1 (β : ℝ) (hβ : β < 0) : ¬ MC (T_anomW 0 β) A_true := by
  have hk : 0 < -β := by linarith
  have hb0 : 0 < Real.sqrt (-β) := Real.sqrt_pos.mpr hk
  have hc : 0 < Real.sqrt (2 / (-β)) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (-β) ^ 2 = -β := Real.sq_sqrt hk.le
  have e2 : Real.sqrt (2 / (-β)) ^ 2 = 2 / (-β) := Real.sq_sqrt (by positivity)
  have hβne : β ≠ 0 := hβ.ne
  refine ads_family_wec hb0 hc ?_ ?_ ?_ ?_ ?_ ?_
  · rw [e1, e2]
    have : 2 / (-β) * (-β) = 2 := by field_simp
    linarith
  all_goals simp only [e1, e2]
  · have e : -2 * (2 / (-β) - 1 / (-β)) * (2 * (1 / (-β)) * (0 + β) + 4 * 0 * (2 / (-β)) + 1)
        = 2 / (-β) := by field_simp; ring
    rw [e]; positivity
  · have e : 2 * (2 / (-β) - 1 / (-β)) * (2 * (2 / (-β)) * (0 - β) - 1) = 6 / (-β) := by
      field_simp; ring
    rw [e]; positivity
  · have e : (1 / (-β)) ^ 2 * (0 + β) + 4 * (1 / (-β)) * (2 / (-β)) * (0 - β) - 1 / (-β)
        - 5 * 0 * (2 / (-β)) ^ 2 - 2 * (2 / (-β)) = 2 / (-β) := by field_simp; ring
    rw [e]; positivity
  · have e : 2 * (1 / (-β)) * (2 / (-β)) * (0 - β) - 1 / (-β) - 2 * 0 * (2 / (-β)) ^ 2
        - 4 * β * (2 / (-β)) ^ 2 - 5 * (2 / (-β)) = 9 / (-β) := by field_simp; ring
    rw [e]; positivity
  · have e : -3 * (2 / (-β)) * (β * (2 / (-β)) + 1) = 6 / (-β) := by field_simp; ring
    rw [e]; positivity

/-- `α > 0`, `β = −9α`, weak-energy law. -/
lemma clause_A2 (α : ℝ) (hα : 0 < α) : ¬ MC (T_anomW α (-9 * α)) A_true := by
  have hb0 : 0 < Real.sqrt (8 * α) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt (1 / (7 * α)) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (8 * α) ^ 2 = 8 * α := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt (1 / (7 * α)) ^ 2 = 1 / (7 * α) := Real.sq_sqrt (by positivity)
  have hαne : α ≠ 0 := hα.ne'
  refine ads_family_wec hb0 hc ?_ ?_ ?_ ?_ ?_ ?_
  · rw [e1, e2]
    have : 1 / (7 * α) * (8 * α) = 8 / 7 := by field_simp
    linarith
  all_goals simp only [e1, e2]
  · have e : -2 * (1 / (7 * α) - 1 / (8 * α)) * (2 * (1 / (8 * α)) * (α + -9 * α)
        + 4 * α * (1 / (7 * α)) + 1) = 3 / (196 * α) := by field_simp; ring
    rw [e]; positivity
  · have e : 2 * (1 / (7 * α) - 1 / (8 * α)) * (2 * (1 / (7 * α)) * (α - -9 * α) - 1)
        = 13 / (196 * α) := by field_simp; ring
    rw [e]; positivity
  · have e : (1 / (8 * α)) ^ 2 * (α + -9 * α) + 4 * (1 / (8 * α)) * (1 / (7 * α)) * (α - -9 * α)
        - 1 / (8 * α) - 5 * α * (1 / (7 * α)) ^ 2 - 2 * (1 / (7 * α)) = 15 / (196 * α) := by
      field_simp; ring
    rw [e]; positivity
  · have e : 2 * (1 / (8 * α)) * (1 / (7 * α)) * (α - -9 * α) - 1 / (8 * α)
        - 2 * α * (1 / (7 * α)) ^ 2 - 4 * (-9 * α) * (1 / (7 * α)) ^ 2 - 5 * (1 / (7 * α))
        = 83 / (392 * α) := by field_simp; ring
    rw [e]; positivity
  · have e : -3 * (1 / (7 * α)) * (-9 * α * (1 / (7 * α)) + 1) = 6 / (49 * α) := by
      field_simp; ring
    rw [e]; positivity

/-- Null-energy law on the region `β < α`, `β + 5α < 0` (AdS₃-sliced witnesses with `c² = 2/b₀²`). -/
lemma clause_A3 (α β : ℝ) (h1 : β < α) (h2 : β + 5 * α < 0) : ¬ MC (T_anom α β) A_true := by
  have hu : 0 < -β - 5 * α := by linarith
  have hv : 0 < α - β := by linarith
  set k := 1 / (2 * (-β - 5 * α)) + 1 / (4 * (α - β)) with hkdef
  have hk0 : 0 < k := by positivity
  have hk1 : 1 ≤ 2 * k * (-β - 5 * α) := by
    have e : 2 * k * (-β - 5 * α) = 1 + (-β - 5 * α) / (2 * (α - β)) := by
      rw [hkdef]; field_simp; ring
    have : 0 < (-β - 5 * α) / (2 * (α - β)) := by positivity
    linarith
  have hk2 : 1 ≤ 4 * k * (α - β) := by
    have e : 4 * k * (α - β) = 2 * (α - β) / (-β - 5 * α) + 1 := by
      rw [hkdef]; field_simp; ring
    have : 0 < 2 * (α - β) / (-β - 5 * α) := by positivity
    linarith
  have hb0 : 0 < Real.sqrt (1 / k) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt (2 * k) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (1 / k) ^ 2 = 1 / k := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt (2 * k) ^ 2 = 2 * k := Real.sq_sqrt (by positivity)
  have e3 : 1 / (1 / k) = k := by field_simp
  refine ads_family_nec hb0 hc ?_ ?_ ?_
  · rw [e1, e2]
    have : 2 * k * (1 / k) = 2 := by field_simp
    linarith
  all_goals rw [e1, e2, e3]
  · have e : -2 * (2 * k - k) * (2 * k * (α + β) + 4 * α * (2 * k) + 1)
        = 2 * k * (2 * k * (-β - 5 * α) - 1) := by ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)
  · have e : 2 * (2 * k - k) * (2 * (2 * k) * (α - β) - 1) = 2 * k * (4 * k * (α - β) - 1) := by
      ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)

/-! ## Stage 2b. Closed (k = +1) FRW on the hemisphere chart
`g = diag(-1, a²σ₁, a²σ₁σ₂, a²σ₁σ₂σ₃)`, `σ_i = 1 − tanh²(xⁱ)`, `a = a(x⁰)` -/

/-- `σ(x) = 1 − tanh² x = sech² x`. -/
def sg (x : ℝ) : ℝ := 1 - Real.tanh x ^ 2

lemma tanh_eq_Th (x : ℝ) : Real.tanh x = Th 1 x := by
  simp [Th, Real.tanh_eq_sinh_div_cosh]

lemma sg_eq (x : ℝ) : sg x = 1 / Real.cosh x ^ 2 := by
  have := one_sub_Th_sq 1 x
  rw [one_mul] at this
  rw [sg, tanh_eq_Th, this]

lemma sg_pos (x : ℝ) : 0 < sg x := by
  rw [sg_eq]
  have := Real.cosh_pos x
  positivity

lemma hasDerivAt_tanh (x : ℝ) : HasDerivAt Real.tanh (sg x) x := by
  have h := hasDerivAt_Th 1 x
  have e : Th 1 = Real.tanh := funext fun y => (tanh_eq_Th y).symm
  rw [e] at h
  refine h.congr_deriv ?_
  simp [sg, tanh_eq_Th]

lemma hasDerivAt_sg (x : ℝ) : HasDerivAt sg (-2 * Real.tanh x * sg x) x := by
  have h := ((hasDerivAt_tanh x).pow 2).const_sub 1
  refine h.congr_deriv ?_
  ring

lemma deriv_tanh' : deriv Real.tanh = sg := funext fun x => (hasDerivAt_tanh x).deriv

lemma deriv_neg_tanh : deriv (fun x => -Real.tanh x) = fun x => -sg x :=
  funext fun x => (hasDerivAt_tanh x).neg.deriv

lemma deriv_sg : deriv sg = fun x => -2 * Real.tanh x * sg x :=
  funext fun x => (hasDerivAt_sg x).deriv

/-- Separable function `f₀(x⁰) f₁(x¹) f₂(x²) f₃(x³)`. -/
def sep (f0 f1 f2 f3 : ℝ → ℝ) : Pt → ℝ := fun y => f0 (y 0) * f1 (y 1) * f2 (y 2) * f3 (y 3)

lemma pd_sep (f0 f1 f2 f3 : ℝ → ℝ) (μ : Fin 4) :
    pd μ (sep f0 f1 f2 f3) = sep (if μ = 0 then deriv f0 else f0) (if μ = 1 then deriv f1 else f1)
      (if μ = 2 then deriv f2 else f2) (if μ = 3 then deriv f3 else f3) := by
  funext x
  unfold pd sep
  fin_cases μ
  · have h1 : ∀ s, Function.update x 0 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 0 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    have h3 : ∀ s, Function.update x 0 s 3 = x 3 := fun s => Function.update_of_ne (by decide) _ _
    simp [h1, h2, h3]
  · have h0 : ∀ s, Function.update x 1 s 0 = x 0 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 1 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    have h3 : ∀ s, Function.update x 1 s 3 = x 3 := fun s => Function.update_of_ne (by decide) _ _
    simp [h0, h2, h3]
  · have h0 : ∀ s, Function.update x 2 s 0 = x 0 := fun s => Function.update_of_ne (by decide) _ _
    have h1 : ∀ s, Function.update x 2 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h3 : ∀ s, Function.update x 2 s 3 = x 3 := fun s => Function.update_of_ne (by decide) _ _
    simp [h0, h1, h3]
  · have h0 : ∀ s, Function.update x 3 s 0 = x 0 := fun s => Function.update_of_ne (by decide) _ _
    have h1 : ∀ s, Function.update x 3 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 3 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    simp [h0, h1, h2]

/-- The hemisphere-chart metric of closed FRW. -/
def hemi (a : ℝ → ℝ) : Metric :=
  fun x => Matrix.diagonal ![-1, a (x 0) ^ 2 * sg (x 1), a (x 0) ^ 2 * sg (x 1) * sg (x 2),
    a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3)]

def gH0 (a : ℝ → ℝ) (i j : Fin 4) : ℝ → ℝ :=
  fun t => if i = j then (if i = 0 then -1 else a t ^ 2) else 0
def gH1 (i j : Fin 4) : ℝ → ℝ := fun x => if i = j ∧ i ≠ 0 then sg x else 1
def gH2 (i j : Fin 4) : ℝ → ℝ := fun x => if i = j ∧ (i = 2 ∨ i = 3) then sg x else 1
def gH3 (i j : Fin 4) : ℝ → ℝ := fun x => if i = j ∧ i = 3 then sg x else 1

lemma hemi_eq (a : ℝ → ℝ) (i j : Fin 4) :
    (fun y => hemi a y i j) = sep (gH0 a i j) (gH1 i j) (gH2 i j) (gH3 i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [hemi, sep, gH0, gH1, gH2, gH3, Matrix.diagonal_apply]

lemma hemi_apply (a : ℝ → ℝ) (y : Pt) (i j : Fin 4) :
    hemi a y i j = gH0 a i j (y 0) * gH1 i j (y 1) * gH2 i j (y 2) * gH3 i j (y 3) :=
  congrFun (hemi_eq a i j) y

lemma hemi_inv (a : ℝ → ℝ) (hpos : ∀ t, 0 < a t) (x : Pt) :
    (hemi a x)⁻¹ = Matrix.diagonal ![-1, (a (x 0) ^ 2 * sg (x 1))⁻¹,
      (a (x 0) ^ 2 * sg (x 1) * sg (x 2))⁻¹, (a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3))⁻¹] := by
  have h : a (x 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (x 1)).ne'
  have h2 := (sg_pos (x 2)).ne'
  have h3 := (sg_pos (x 3)).ne'
  apply Matrix.inv_eq_right_inv
  rw [hemi, Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext i
  fin_cases i <;> simp [h, h1, h2, h3] <;> field_simp

lemma deriv_gH1 (i j : Fin 4) :
    deriv (gH1 i j) = fun x => if i = j ∧ i ≠ 0 then -2 * Real.tanh x * sg x else 0 := by
  funext x; unfold gH1; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact deriv_const x 1

lemma deriv_gH2 (i j : Fin 4) :
    deriv (gH2 i j) = fun x => if i = j ∧ (i = 2 ∨ i = 3) then -2 * Real.tanh x * sg x else 0 := by
  funext x; unfold gH2; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact deriv_const x 1

lemma deriv_gH3 (i j : Fin 4) :
    deriv (gH3 i j) = fun x => if i = j ∧ i = 3 then -2 * Real.tanh x * sg x else 0 := by
  funext x; unfold gH3; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact deriv_const x 1

/-- Factors of the Christoffel symbols. -/
def KH0 (a : ℝ → ℝ) (i j k : Fin 4) : ℝ → ℝ := fun t =>
  if i = 0 then (if j = k ∧ j ≠ 0 then a t ^ 2 * hub a t else 0)
  else if (j = 0 ∧ k = i) ∨ (k = 0 ∧ j = i) then hub a t
  else if j ≠ 0 ∧ k ≠ 0 ∧ ((j = k ∧ i ≤ j) ∨ (j = i ∧ k < i) ∨ (k = i ∧ j < i)) then 1 else 0

def KH1 (i j k : Fin 4) : ℝ → ℝ := fun x =>
  if i = 0 ∧ j = k ∧ j ≠ 0 then sg x
  else if i = 1 ∧ j = 1 ∧ k = 1 then -Real.tanh x
  else if i = 1 ∧ j = k ∧ (j = 2 ∨ j = 3) then Real.tanh x
  else if (i = 2 ∨ i = 3) ∧ ((j = i ∧ k = 1) ∨ (j = 1 ∧ k = i)) then -Real.tanh x else 1

def KH2 (i j k : Fin 4) : ℝ → ℝ := fun x =>
  if (i = 0 ∨ i = 1) ∧ j = k ∧ (j = 2 ∨ j = 3) then sg x
  else if i = 2 ∧ j = 2 ∧ k = 2 then -Real.tanh x
  else if i = 2 ∧ j = 3 ∧ k = 3 then Real.tanh x
  else if i = 3 ∧ ((j = 3 ∧ k = 2) ∨ (j = 2 ∧ k = 3)) then -Real.tanh x else 1

def KH3 (i j k : Fin 4) : ℝ → ℝ := fun x =>
  if (i = 0 ∨ i = 1 ∨ i = 2) ∧ j = 3 ∧ k = 3 then sg x
  else if i = 3 ∧ j = 3 ∧ k = 3 then -Real.tanh x else 1

lemma deriv_KH1 (i j k : Fin 4) : deriv (KH1 i j k) = fun x =>
    if i = 0 ∧ j = k ∧ j ≠ 0 then -2 * Real.tanh x * sg x
    else if i = 1 ∧ j = 1 ∧ k = 1 then -sg x
    else if i = 1 ∧ j = k ∧ (j = 2 ∨ j = 3) then sg x
    else if (i = 2 ∨ i = 3) ∧ ((j = i ∧ k = 1) ∨ (j = 1 ∧ k = i)) then -sg x else 0 := by
  funext x; unfold KH1; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact (hasDerivAt_tanh x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact deriv_const x 1

lemma deriv_KH2 (i j k : Fin 4) : deriv (KH2 i j k) = fun x =>
    if (i = 0 ∨ i = 1) ∧ j = k ∧ (j = 2 ∨ j = 3) then -2 * Real.tanh x * sg x
    else if i = 2 ∧ j = 2 ∧ k = 2 then -sg x
    else if i = 2 ∧ j = 3 ∧ k = 3 then sg x
    else if i = 3 ∧ ((j = 3 ∧ k = 2) ∨ (j = 2 ∧ k = 3)) then -sg x else 0 := by
  funext x; unfold KH2; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact (hasDerivAt_tanh x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact deriv_const x 1

lemma deriv_KH3 (i j k : Fin 4) : deriv (KH3 i j k) = fun x =>
    if (i = 0 ∨ i = 1 ∨ i = 2) ∧ j = 3 ∧ k = 3 then -2 * Real.tanh x * sg x
    else if i = 3 ∧ j = 3 ∧ k = 3 then -sg x else 0 := by
  funext x; unfold KH3; split_ifs
  · exact (hasDerivAt_sg x).deriv
  · exact (hasDerivAt_tanh x).neg.deriv
  · exact deriv_const x 1

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma deriv_gH0 (i j : Fin 4) :
    deriv (gH0 a i j) = fun t => if i = j ∧ i ≠ 0 then 2 * a t ^ 2 * hub a t else 0 := by
  funext t
  have h2 : HasDerivAt (fun s => a s ^ 2) (2 * a t ^ 2 * hub a t) t :=
    ((hasDerivAt_a ha hpos t).pow 2).congr_deriv (by ring)
  unfold gH0
  fin_cases i <;> fin_cases j <;> simp [h2.deriv]

lemma deriv_KH0 (i j k : Fin 4) : deriv (KH0 a i j k) = fun t =>
    if i = 0 then (if j = k ∧ j ≠ 0 then a t ^ 2 * (2 * hub a t ^ 2 + deriv (hub a) t) else 0)
    else if (j = 0 ∧ k = i) ∨ (k = 0 ∧ j = i) then deriv (hub a) t else 0 := by
  funext t
  have h1 : HasDerivAt (fun s => a s ^ 2 * hub a s)
      (a t ^ 2 * (2 * hub a t ^ 2 + deriv (hub a) t)) t :=
    (((hasDerivAt_a ha hpos t).pow 2).mul (hasDerivAt_hub ha hpos t)).congr_deriv
      (by simp only [Pi.pow_apply]; ring)
  have h2 : deriv (fun s => hub a s) t = deriv (hub a) t := rfl
  have h3 : ∀ c : ℝ, deriv (fun _ : ℝ => c) t = 0 := fun c => deriv_const t c
  unfold KH0
  split_ifs <;> first | exact h1.deriv | exact h2 | exact h3 _

lemma gam_hemi (i j k : Fin 4) :
    (fun y => Gam (hemi a) y i j k) = sep (KH0 a i j k) (KH1 i j k) (KH2 i j k) (KH3 i j k) := by
  funext y
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [Gam, hemi_eq, pd_sep, hemi_inv a hpos, sep, deriv_gH0 ha hpos, deriv_gH1, deriv_gH2,
    deriv_gH3]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gH0, gH1, gH2, gH3, KH0, KH1, KH2, KH3] <;>
    (try field_simp) <;> (try ring)

lemma gam_hemi_apply (y : Pt) (i j k : Fin 4) :
    Gam (hemi a) y i j k = KH0 a i j k (y 0) * KH1 i j k (y 1) * KH2 i j k (y 2) * KH3 i j k (y 3) :=
  congrFun (gam_hemi ha hpos i j k) y


lemma ric_hemi_00 (y : Pt) :
    Ric (hemi a) y 0 0 = -3 * (deriv (hub a) (y 0) + hub a (y 0) ^ 2) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_01 (y : Pt) :
    Ric (hemi a) y 0 1 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_02 (y : Pt) :
    Ric (hemi a) y 0 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_03 (y : Pt) :
    Ric (hemi a) y 0 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_10 (y : Pt) :
    Ric (hemi a) y 1 0 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_11 (y : Pt) :
    Ric (hemi a) y 1 1 = (deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2 + 2 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_12 (y : Pt) :
    Ric (hemi a) y 1 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_13 (y : Pt) :
    Ric (hemi a) y 1 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_20 (y : Pt) :
    Ric (hemi a) y 2 0 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_21 (y : Pt) :
    Ric (hemi a) y 2 1 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_0202 (y : Pt) :
    Riem (hemi a) y 0 2 0 2 = (deriv (hub a) (y 0) + hub a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_1212 (y : Pt) :
    Riem (hemi a) y 1 2 1 2 = (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_2222 (y : Pt) :
    Riem (hemi a) y 2 2 2 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_3232 (y : Pt) :
    Riem (hemi a) y 3 2 3 2 = (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_22 (y : Pt) :
    Ric (hemi a) y 2 2 = (deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2 + 2 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Fin.sum_univ_four, riem_hemi_0202 ha hpos, riem_hemi_1212 ha hpos,
    riem_hemi_2222 ha hpos, riem_hemi_3232 ha hpos]
  field_simp
  ring

lemma riem_hemi_0203 (y : Pt) :
    Riem (hemi a) y 0 2 0 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_1213 (y : Pt) :
    Riem (hemi a) y 1 2 1 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_2223 (y : Pt) :
    Riem (hemi a) y 2 2 2 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_3233 (y : Pt) :
    Riem (hemi a) y 3 2 3 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_23 (y : Pt) :
    Ric (hemi a) y 2 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Fin.sum_univ_four, riem_hemi_0203 ha hpos, riem_hemi_1213 ha hpos,
    riem_hemi_2223 ha hpos, riem_hemi_3233 ha hpos]
  ring

lemma ric_hemi_30 (y : Pt) :
    Ric (hemi a) y 3 0 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_31 (y : Pt) :
    Ric (hemi a) y 3 1 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_0302 (y : Pt) :
    Riem (hemi a) y 0 3 0 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_1312 (y : Pt) :
    Riem (hemi a) y 1 3 1 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_2322 (y : Pt) :
    Riem (hemi a) y 2 3 2 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_3332 (y : Pt) :
    Riem (hemi a) y 3 3 3 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_32 (y : Pt) :
    Ric (hemi a) y 3 2 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Fin.sum_univ_four, riem_hemi_0302 ha hpos, riem_hemi_1312 ha hpos,
    riem_hemi_2322 ha hpos, riem_hemi_3332 ha hpos]
  ring

lemma riem_hemi_0303 (y : Pt) :
    Riem (hemi a) y 0 3 0 3 = (deriv (hub a) (y 0) + hub a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2) * sg (y 3)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_1313 (y : Pt) :
    Riem (hemi a) y 1 3 1 3 = (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2) * sg (y 3)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_2323 (y : Pt) :
    Riem (hemi a) y 2 3 2 3 = (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2) * sg (y 3)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma riem_hemi_3333 (y : Pt) :
    Riem (hemi a) y 3 3 3 3 = 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Riem, gam_hemi ha hpos, pd_sep, deriv_KH0 ha hpos, deriv_KH1, deriv_KH2,
    deriv_KH3]
  simp only [gam_hemi_apply ha hpos, sep]
  simp [Fin.sum_univ_four, KH0, KH1, KH2, KH3, sg] <;> (try field_simp) <;> (try ring)

lemma ric_hemi_33 (y : Pt) :
    Ric (hemi a) y 3 3 = (deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2 + 2 / a (y 0) ^ 2)
      * (a (y 0) ^ 2 * sg (y 1) * sg (y 2) * sg (y 3)) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ric, Fin.sum_univ_four, riem_hemi_0303 ha hpos, riem_hemi_1313 ha hpos,
    riem_hemi_2323 ha hpos, riem_hemi_3333 ha hpos]
  field_simp
  ring
/-- Ricci tensor of the hemisphere-chart metric. -/
def RicH (a : ℝ → ℝ) (y : Pt) (i j : Fin 4) : ℝ :=
  if i = j then
    (if i = 0 then -3 * (deriv (hub a) (y 0) + hub a (y 0) ^ 2)
     else (deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 2 + 2 / a (y 0) ^ 2) * hemi a y i i)
  else 0

lemma ric_hemi (y : Pt) (i j : Fin 4) : Ric (hemi a) y i j = RicH a y i j := by
  fin_cases i <;> fin_cases j <;>
    simp [RicH, hemi, ric_hemi_00 ha hpos, ric_hemi_01 ha hpos, ric_hemi_02 ha hpos,
      ric_hemi_03 ha hpos, ric_hemi_10 ha hpos, ric_hemi_11 ha hpos, ric_hemi_12 ha hpos,
      ric_hemi_13 ha hpos, ric_hemi_20 ha hpos, ric_hemi_21 ha hpos, ric_hemi_22 ha hpos,
      ric_hemi_23 ha hpos, ric_hemi_30 ha hpos, ric_hemi_31 ha hpos, ric_hemi_32 ha hpos,
      ric_hemi_33 ha hpos]

/-- Scalar curvature of closed FRW as a function of time. -/
def scalH (a : ℝ → ℝ) (t : ℝ) : ℝ := 6 * (deriv (hub a) t + 2 * hub a t ^ 2 + 1 / a t ^ 2)

lemma scal_hemi : scal (hemi a) = lift (scalH a) := by
  funext y
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [scal, ric_hemi ha hpos, hemi_inv a hpos]
  simp [Fin.sum_univ_four, Matrix.diagonal_apply, RicH, hemi, lift, scalH]
  field_simp
  ring

/-- The Einstein tensor of closed FRW: `G_00 = 3(H² + 1/a²)`, `G_ii = −(2Ḣ + 3H² + 1/a²) g_ii`. -/
lemma ein_hemi (y : Pt) (i j : Fin 4) :
    Ein (hemi a) y i j = if i = j then
      (if i = 0 then 3 * (hub a (y 0) ^ 2 + 1 / a (y 0) ^ 2)
       else -(3 * hub a (y 0) ^ 2 + 2 * deriv (hub a) (y 0) + 1 / a (y 0) ^ 2) * hemi a y i i)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [Ein, ric_hemi ha hpos, scal_hemi ha hpos, lift, scalH, RicH]
  fin_cases i <;> fin_cases j <;> simp [hemi] <;> field_simp <;> ring

/-- First and second time derivatives of the scalar curvature of closed FRW. -/
def dscalH (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t - 2 * hub a t / a t ^ 2)

def ddscalH (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  6 * (deriv (deriv (deriv (hub a))) t + 4 * deriv (hub a) t ^ 2
    + 4 * hub a t * deriv (deriv (hub a)) t - 2 * deriv (hub a) t / a t ^ 2
    + 4 * hub a t ^ 2 / a t ^ 2)

lemma deriv_scalH : deriv (scalH a) = dscalH a := by
  funext t
  have h : HasDerivAt (fun t => 6 * (deriv (hub a) t + 2 * hub a t ^ 2 + 1 / a t ^ 2))
      (dscalH a t) t :=
    ((((hasDerivAt_hub1 ha hpos t).add (((hasDerivAt_hub ha hpos t).pow 2).const_mul 2)).add
      (hasDerivAt_u ha hpos t)).const_mul 6).congr_deriv (by simp only [dscalH]; ring)
  exact h.deriv

lemma deriv_dscalH : deriv (dscalH a) = ddscalH a := by
  funext t
  have hne : a t ≠ 0 := (hpos t).ne'
  have hKu : HasDerivAt (fun t => hub a t * (1 / a t ^ 2))
      (deriv (hub a) t * (1 / a t ^ 2) + hub a t * (-2 * hub a t / a t ^ 2)) t :=
    (hasDerivAt_hub ha hpos t).mul (hasDerivAt_u ha hpos t)
  have h : HasDerivAt (fun t => 6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t
        - 2 * (hub a t * (1 / a t ^ 2)))) (ddscalH a t) t :=
    ((((hasDerivAt_hub2 ha hpos t).add ((((hasDerivAt_hub ha hpos t).const_mul 4).mul
      (hasDerivAt_hub1 ha hpos t)))).sub (hKu.const_mul 2)).const_mul 6).congr_deriv (by
        simp only [ddscalH]; ring)
  have hf : dscalH a = fun t => 6 * (deriv (deriv (hub a)) t + 4 * hub a t * deriv (hub a) t
        - 2 * (hub a t * (1 / a t ^ 2))) := by
    funext s
    simp only [dscalH]
    ring
  rw [hf]
  exact h.deriv

lemma hess_scalH (y : Pt) (i j : Fin 4) :
    hess (hemi a) (lift (scalH a)) y i j =
      (if i = 0 ∧ j = 0 then ddscalH a (y 0) else 0)
        - (if i = j ∧ i ≠ 0 then hub a (y 0) * hemi a y i i else 0) * dscalH a (y 0) := by
  simp only [hess, pd_lift, gam_hemi_apply ha hpos, deriv_scalH ha hpos]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, lift, deriv_dscalH ha hpos, KH0, KH1, KH2, KH3, hemi] <;>
    (first | (left; ring) | ring)

lemma box_scalH (y : Pt) :
    box (hemi a) (lift (scalH a)) y = -ddscalH a (y 0) - 3 * hub a (y 0) * dscalH a (y 0) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [box, hess_scalH ha hpos, hemi_inv a hpos]
  simp [Fin.sum_univ_four, Matrix.diagonal_apply, hemi]
  field_simp
  ring

/-- `⁽¹⁾H` of closed FRW: `H1_00 = −h1A1`, `H1_ii = h1A g_ii` (the polynomials of stage 2a). -/
lemma H1_hemi (y : Pt) (i j : Fin 4) :
    H1 (hemi a) y i j = if i = j then
      (if i = 0 then -h1A1 a (y 0) else h1A a (y 0) * hemi a y i i)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  simp only [H1, scal_hemi ha hpos, hess_scalH ha hpos, box_scalH ha hpos, ric_hemi ha hpos, lift]
  fin_cases i <;> fin_cases j <;>
    simp [hemi, RicH, scalH, dscalH, ddscalH, h1A, h1A1] <;> field_simp <;> ring

lemma ricSq_hemi (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (hemi a y)⁻¹ c e * (hemi a y)⁻¹ d f * Ric (hemi a) y c d
        * Ric (hemi a) y e f)
      = 12 * ((1 / a (y 0) ^ 2) ^ 2 + 3 * (1 / a (y 0) ^ 2) * hub a (y 0) ^ 2
        + (1 / a (y 0) ^ 2) * deriv (hub a) (y 0) + 3 * hub a (y 0) ^ 4
        + 3 * hub a (y 0) ^ 2 * deriv (hub a) (y 0) + deriv (hub a) (y 0) ^ 2) := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [ric_hemi ha hpos, hemi_inv a hpos]
  simp [Fin.sum_univ_four, Matrix.diagonal_apply, RicH, hemi]
  field_simp
  ring

/-- `⁽³⁾H` of closed FRW: `H3_00 = −3(1/a² + H²)²`, `H3_ii = h3A g_ii`. -/
lemma H3_hemi (y : Pt) (i j : Fin 4) :
    H3 (hemi a) y i j = if i = j then
      (if i = 0 then -(3 * (1 / a (y 0) ^ 2 + hub a (y 0) ^ 2) ^ 2)
       else h3A a (y 0) * hemi a y i i)
    else 0 := by
  have h : a (y 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (y 1)).ne'
  have h2 := (sg_pos (y 2)).ne'
  have h3 := (sg_pos (y 3)).ne'
  simp only [H3, ricSq_hemi ha hpos]
  simp only [ric_hemi ha hpos, scal_hemi ha hpos, hemi_inv a hpos, lift]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, hemi, RicH, scalH, h3A] <;>
    (try field_simp) <;> (try ring)

end

/-! ### Closed FRW: diagonal tensors, energy conditions, conservation -/

/-- `Σ g_ij v^i v^j` for the hemisphere-chart metric. -/
lemma hemi_quad (a : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, hemi a x i j * v i * v j) = -(v 0 ^ 2) + (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
      + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
      + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2) := by
  simp [hemi, Fin.sum_univ_four, Matrix.diagonal_apply]
  ring

/-- Diagonal tensor `S_00 = ρ(x⁰)`, `S_ii = p(x⁰) g_ii` on the hemisphere chart. -/
def diagH (ρ p a : ℝ → ℝ) : Stress :=
  fun y i j => if i = j then (if i = 0 then ρ (y 0) else p (y 0) * hemi a y i i) else 0

lemma diagH_quad (ρ p a : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, diagH ρ p a x i j * v i * v j) =
      ρ (x 0) * v 0 ^ 2 + p (x 0) * (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2) := by
  simp [diagH, hemi, Fin.sum_univ_four]
  ring

lemma hemi_space_nonneg (a : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    0 ≤ a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2 + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2 := by
  have s1 := sg_pos (x 1)
  have s2 := sg_pos (x 2)
  have s3 := sg_pos (x 3)
  positivity

lemma nec_diagH {ρ p a : ℝ → ℝ} (h1 : ∀ t, 0 ≤ ρ t + p t) : NEC (hemi a) (diagH ρ p a) := by
  intro x v hv
  rw [hemi_quad] at hv
  rw [diagH_quad]
  have hs := hemi_space_nonneg a x v
  have e : v 0 ^ 2 = a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2 + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2 := by linarith
  rw [e, ← add_mul]
  exact mul_nonneg (h1 _) hs

lemma wec_diagH {ρ p a : ℝ → ℝ} (h0 : ∀ t, 0 ≤ ρ t) (h1 : ∀ t, 0 ≤ ρ t + p t) :
    WEC (hemi a) (diagH ρ p a) := by
  intro x v hv
  rw [hemi_quad] at hv
  rw [diagH_quad]
  have hs := hemi_space_nonneg a x v
  have e : ρ (x 0) * v 0 ^ 2 + p (x 0) * (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2)
      = ρ (x 0) * (v 0 ^ 2 - (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2))
        + (ρ (x 0) + p (x 0)) * (a (x 0) ^ 2 * sg (x 1) * v 1 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * v 2 ^ 2
        + a (x 0) ^ 2 * sg (x 1) * sg (x 2) * sg (x 3) * v 3 ^ 2) := by ring
  rw [e]
  exact add_nonneg (mul_nonneg (h0 _) (by linarith)) (mul_nonneg (h1 _) hs)

lemma contDiff_tanh : ContDiff ℝ ∞ Real.tanh := by
  have e : Real.tanh = fun x => Real.sinh x / Real.cosh x := funext Real.tanh_eq_sinh_div_cosh
  rw [e]
  exact Real.contDiff_sinh.div Real.contDiff_cosh (fun x => (Real.cosh_pos x).ne')

lemma contDiff_sg : ContDiff ℝ ∞ sg := contDiff_const.sub (contDiff_tanh.pow 2)

lemma contDiff_sep {f0 f1 f2 f3 : ℝ → ℝ} (h0 : ContDiff ℝ ∞ f0) (h1 : ContDiff ℝ ∞ f1)
    (h2 : ContDiff ℝ ∞ f2) (h3 : ContDiff ℝ ∞ f3) : ContDiff ℝ ∞ (sep f0 f1 f2 f3) :=
  (((h0.comp (contDiff_coord 0)).mul (h1.comp (contDiff_coord 1))).mul
    (h2.comp (contDiff_coord 2))).mul (h3.comp (contDiff_coord 3))

lemma contDiff_gH1 (i j : Fin 4) : ContDiff ℝ ∞ (gH1 i j) := by
  unfold gH1
  split_ifs
  · exact contDiff_sg
  · exact contDiff_const

lemma contDiff_gH2 (i j : Fin 4) : ContDiff ℝ ∞ (gH2 i j) := by
  unfold gH2
  split_ifs
  · exact contDiff_sg
  · exact contDiff_const

lemma contDiff_gH3 (i j : Fin 4) : ContDiff ℝ ∞ (gH3 i j) := by
  unfold gH3
  split_ifs
  · exact contDiff_sg
  · exact contDiff_const

lemma diagH_eq (ρ p a : ℝ → ℝ) (i j : Fin 4) :
    (fun y => diagH ρ p a y i j) =
      sep (fun t => if i = j then (if i = 0 then ρ t else p t * a t ^ 2) else 0)
        (gH1 i j) (gH2 i j) (gH3 i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [diagH, hemi, sep, gH1, gH2, gH3] <;> ring

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma contDiff_gH0 (i j : Fin 4) : ContDiff ℝ ∞ (gH0 a i j) := by
  unfold gH0
  by_cases hij : i = j
  · by_cases hi : i = 0
    · simp only [hij.symm, hi, ite_true]; exact contDiff_const
    · simp only [hij.symm, hi, ite_true, ite_false]; exact ha.pow 2
  · simp only [hij, ite_false]; exact contDiff_const

lemma isSpacetime_hemi : IsSpacetime (hemi a) where
  smooth := fun i j => by
    rw [hemi_eq]
    exact contDiff_sep (contDiff_gH0 ha hpos i j) (contDiff_gH1 i j) (contDiff_gH2 i j)
      (contDiff_gH3 i j)
  lorentz := fun x => ⟨Matrix.diagonal ![1, Real.cosh (x 1) / a (x 0),
      Real.cosh (x 1) * Real.cosh (x 2) / a (x 0),
      Real.cosh (x 1) * Real.cosh (x 2) * Real.cosh (x 3) / a (x 0)], by
    have h : a (x 0) ≠ 0 := (hpos _).ne'
    have c1 := (Real.cosh_pos (x 1)).ne'
    have c2 := (Real.cosh_pos (x 2)).ne'
    have c3 := (Real.cosh_pos (x 3)).ne'
    rw [Matrix.diagonal_transpose, hemi, Matrix.diagonal_mul_diagonal,
      Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp [sg_eq] <;> field_simp⟩
  time := fun x => by
    rw [hemi_inv a hpos]
    simp

lemma divS_diagH (ρ p : ℝ → ℝ) (x : Pt) (b : Fin 4) :
    divS (hemi a) (diagH ρ p a) x b =
      if b = 0 then -(deriv ρ (x 0) + 3 * hub a (x 0) * (ρ (x 0) + p (x 0))) else 0 := by
  have h : a (x 0) ≠ 0 := (hpos _).ne'
  have h1 := (sg_pos (x 1)).ne'
  have h2 := (sg_pos (x 2)).ne'
  have h3 := (sg_pos (x 3)).ne'
  fin_cases b
  all_goals
    simp only [divS, diagH_eq, pd_sep, gam_hemi_apply ha hpos, hemi_inv a hpos, sep, deriv_gH1,
      deriv_gH2, deriv_gH3]
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, KH0, KH1, KH2, KH3, gH1, gH2, gH3, diagH,
      hemi] <;> (try field_simp) <;> (try first | ring1 | (right; ring1))

lemma isStressTensor_diagH {ρ p : ℝ → ℝ} (hρ : ContDiff ℝ ∞ ρ) (hp : ContDiff ℝ ∞ p)
    (hc : ∀ t, deriv ρ t + 3 * hub a t * (ρ t + p t) = 0) :
    IsStressTensor (hemi a) (diagH ρ p a) where
  smooth := fun i j => by
    rw [diagH_eq]
    refine contDiff_sep ?_ (contDiff_gH1 i j) (contDiff_gH2 i j) (contDiff_gH3 i j)
    by_cases hij : i = j
    · by_cases hi : i = 0
      · simp only [hij.symm, hi, ite_true]; exact hρ
      · simp only [hij.symm, hi, ite_true, ite_false]; exact hp.mul (ha.pow 2)
    · simp only [hij, ite_false]; exact contDiff_const
  symm := fun x i j => by
    unfold diagH
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij]
  conserved := fun x b => by
    rw [divS_diagH ha hpos, hc]
    simp

lemma ein_hemi_eq_diag : Ein (hemi a) = diagH (piE a) (fun t => -sigE a t) a := by
  funext y i j
  rw [ein_hemi ha hpos]
  rfl

/-- The classical part of the on-shell stress tensor on closed FRW. -/
def SclH (α β : ℝ) (a : ℝ → ℝ) : Stress :=
  fun x i j => Ein (hemi a) x i j - TQ α β (hemi a) x i j

/-- On closed FRW the classical part has energy density `rA(−α, −β)` and pressure `−qA(−α, −β)`
(the polynomials of the static AdS₃-sliced mirror). -/
lemma SclH_eq (α β : ℝ) :
    SclH α β a = diagH (rA (-α) (-β) a) (fun t => -qA (-α) (-β) a t) a := by
  funext y i j
  simp only [SclH, ein_hemi ha hpos, TQ, H1_hemi ha hpos, H3_hemi ha hpos, diagH, qA, rA, sigE, piE]
  split_ifs <;> ring

lemma piE_conserved (t : ℝ) : deriv (piE a) t + 3 * hub a t * (piE a t - sigE a t) = 0 := by
  have h := (isStressTensor_ein_ads ha hpos).conserved (fun _ => t) 1
  rw [ein_ads_eq_diag ha hpos, divS_diagA ha hpos (σ' := deriv (sigE a))
    (fun s => ((contDiff_sigE ha hpos).differentiable (by simp) s).hasDerivAt)] at h
  simpa using h

lemma rA_conserved (α β : ℝ) (t : ℝ) :
    deriv (rA α β a) t + 3 * hub a t * (rA α β a t - qA α β a t) = 0 := by
  have h := (isStressTensor_SclA ha hpos α β).conserved (fun _ => t) 1
  rw [SclA_eq ha hpos, divS_diagA ha hpos (σ' := deriv (qA α β a))
    (fun s => ((contDiff_qA ha hpos α β).differentiable (by simp) s).hasDerivAt)] at h
  simpa using h

/-- Contracted Bianchi identity on closed FRW. -/
lemma isStressTensor_ein_hemi : IsStressTensor (hemi a) (Ein (hemi a)) := by
  rw [ein_hemi_eq_diag ha hpos]
  refine isStressTensor_diagH ha hpos (contDiff_piE ha hpos) (contDiff_sigE ha hpos).neg ?_
  intro t
  have := piE_conserved ha hpos t
  show deriv (piE a) t + 3 * hub a t * (piE a t + -sigE a t) = 0
  linear_combination this

lemma isStressTensor_SclH (α β : ℝ) : IsStressTensor (hemi a) (SclH α β a) := by
  rw [SclH_eq ha hpos]
  refine isStressTensor_diagH ha hpos (contDiff_rA ha hpos (-α) (-β))
    (contDiff_qA ha hpos (-α) (-β)).neg ?_
  intro t
  have := rA_conserved ha hpos (-α) (-β) t
  show deriv (rA (-α) (-β) a) t + 3 * hub a t * (rA (-α) (-β) a t + -qA (-α) (-β) a t) = 0
  linear_combination this

lemma ein_hemi_mem_anom {α β : ℝ} (hconf : ConfFlat (hemi a))
    (hN : ∀ t, 0 ≤ rA (-α) (-β) a t - qA (-α) (-β) a t) :
    Ein (hemi a) ∈ T_anom α β (hemi a) := by
  refine ⟨hconf, isStressTensor_ein_hemi ha hpos, SclH α β a,
    ⟨isStressTensor_SclH ha hpos α β, ?_⟩, fun x i j => by simp [SclH]⟩
  rw [SclH_eq ha hpos]
  refine nec_diagH (fun t => ?_)
  show 0 ≤ rA (-α) (-β) a t + -qA (-α) (-β) a t
  linarith [hN t]

lemma ein_hemi_mem_anomW {α β : ℝ} (hconf : ConfFlat (hemi a))
    (hN : ∀ t, 0 ≤ rA (-α) (-β) a t - qA (-α) (-β) a t) (hρ : ∀ t, 0 ≤ rA (-α) (-β) a t) :
    Ein (hemi a) ∈ T_anomW α β (hemi a) := by
  refine ⟨hconf, isStressTensor_ein_hemi ha hpos, SclH α β a,
    ⟨isStressTensor_SclH ha hpos α β, ?_⟩, fun x i j => by simp [SclH]⟩
  rw [SclH_eq ha hpos]
  refine wec_diagH hρ (fun t => ?_)
  show 0 ≤ rA (-α) (-β) a t + -qA (-α) (-β) a t
  linarith [hN t]

end

/-! ### Closed FRW: conformal flatness (the standard map of the Einstein static universe to
Minkowski space, on the hemisphere `y₄ > 0`, for conformal time `|η| < π/2`) -/

/-- `sech x`. -/
def sc (x : ℝ) : ℝ := (Real.cosh x)⁻¹

lemma sc_pos (x : ℝ) : 0 < sc x := inv_pos.mpr (Real.cosh_pos x)

lemma sc_sq (x : ℝ) : sc x ^ 2 = 1 - Real.tanh x ^ 2 := by
  have h := sg_eq x
  unfold sg at h
  rw [h]
  unfold sc
  rw [inv_pow, one_div]

lemma hasDerivAt_sc (x : ℝ) : HasDerivAt sc (-(Real.tanh x * sc x)) x := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos x).ne'
  have h := (Real.hasDerivAt_cosh x).inv hc
  refine h.congr_deriv ?_
  rw [Real.tanh_eq_sinh_div_cosh]
  unfold sc
  field_simp

lemma deriv_sc : deriv sc = fun x => -(Real.tanh x * sc x) :=
  funext fun x => (hasDerivAt_sc x).deriv

lemma contDiff_sc : ContDiff ℝ ∞ sc := Real.contDiff_cosh.inv (fun x => (Real.cosh_pos x).ne')

/-- Embedding coordinates of the unit three-sphere in the hemisphere chart. -/
def y1H : Pt → ℝ := sep (fun _ => 1) (fun x => -Real.tanh x) (fun _ => 1) (fun _ => 1)
def y2H : Pt → ℝ := sep (fun _ => 1) sc (fun x => -Real.tanh x) (fun _ => 1)
def y3H : Pt → ℝ := sep (fun _ => 1) sc sc (fun x => -Real.tanh x)
def y4H : Pt → ℝ := sep (fun _ => 1) sc sc sc

lemma contDiff_y1H : ContDiff ℝ ∞ y1H :=
  contDiff_sep contDiff_const contDiff_tanh.neg contDiff_const contDiff_const
lemma contDiff_y2H : ContDiff ℝ ∞ y2H :=
  contDiff_sep contDiff_const contDiff_sc contDiff_tanh.neg contDiff_const
lemma contDiff_y3H : ContDiff ℝ ∞ y3H :=
  contDiff_sep contDiff_const contDiff_sc contDiff_sc contDiff_tanh.neg
lemma contDiff_y4H : ContDiff ℝ ∞ y4H :=
  contDiff_sep contDiff_const contDiff_sc contDiff_sc contDiff_sc

lemma y4H_pos (y : Pt) : 0 < y4H y := by
  have h1 := sc_pos (y 1)
  have h2 := sc_pos (y 2)
  have h3 := sc_pos (y 3)
  simp only [y4H, sep]
  positivity

lemma pd_y1H (μ : Fin 4) (x : Pt) : pd μ y1H x = if μ = 1 then -sg (x 1) else 0 := by
  rw [y1H, pd_sep]
  fin_cases μ <;> simp [sep, deriv_neg_tanh, deriv_tanh']

lemma pd_y2H (μ : Fin 4) (x : Pt) : pd μ y2H x =
    if μ = 1 then Real.tanh (x 1) * sc (x 1) * Real.tanh (x 2)
    else if μ = 2 then -(sc (x 1) * sg (x 2)) else 0 := by
  rw [y2H, pd_sep]
  fin_cases μ <;> simp [sep, deriv_neg_tanh, deriv_tanh', deriv_sc] <;> (try ring)

lemma pd_y3H (μ : Fin 4) (x : Pt) : pd μ y3H x =
    if μ = 1 then Real.tanh (x 1) * sc (x 1) * sc (x 2) * Real.tanh (x 3)
    else if μ = 2 then sc (x 1) * (Real.tanh (x 2) * sc (x 2)) * Real.tanh (x 3)
    else if μ = 3 then -(sc (x 1) * sc (x 2) * sg (x 3)) else 0 := by
  rw [y3H, pd_sep]
  fin_cases μ <;> simp [sep, deriv_neg_tanh, deriv_tanh', deriv_sc] <;> (try ring)

lemma pd_y4H (μ : Fin 4) (x : Pt) : pd μ y4H x =
    if μ = 1 then -(Real.tanh (x 1) * sc (x 1) * sc (x 2) * sc (x 3))
    else if μ = 2 then -(sc (x 1) * (Real.tanh (x 2) * sc (x 2)) * sc (x 3))
    else if μ = 3 then -(sc (x 1) * sc (x 2) * (Real.tanh (x 3) * sc (x 3))) else 0 := by
  rw [y4H, pd_sep]
  fin_cases μ <;> simp [sep, deriv_sc] <;> (try ring)

lemma differentiableAt_update {f : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (x : Pt) (μ : Fin 4) (t : ℝ) :
    DifferentiableAt ℝ (fun s => f (Function.update x μ s)) t :=
  ((hf.differentiable (by simp)).differentiableAt).comp t
    (hasDerivAt_update x μ t).differentiableAt

lemma pd_add {f g : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (μ : Fin 4) (x : Pt) :
    pd μ (fun y => f y + g y) x = pd μ f x + pd μ g x :=
  ((differentiableAt_update hf x μ (x μ)).hasDerivAt.add
    (differentiableAt_update hg x μ (x μ)).hasDerivAt).deriv

lemma pd_div {f g : Pt → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (μ : Fin 4) (x : Pt)
    (hx : g x ≠ 0) :
    pd μ (fun y => f y / g y) x = (pd μ f x * g x - f x * pd μ g x) / g x ^ 2 := by
  have h0 : g (Function.update x μ (x μ)) ≠ 0 := by rwa [Function.update_eq_self]
  have h := ((differentiableAt_update hf x μ (x μ)).hasDerivAt.div
    (differentiableAt_update hg x μ (x μ)).hasDerivAt h0).deriv
  simp only [Function.update_eq_self] at h
  exact h

/-- Pull-back of the Minkowski metric under the projective map `X = N / D` from the null cone
`⟨Z, Z⟩ = 0` of `ℝ^{2,4}`, `Z = (c, s, y₁, …, y₄)`, `N = (s, y₁, y₂, y₃)`, `D = c + y₄`. -/
lemma conf_alg (c s y1 y2 y3 y4 ci si y1i y2i y3i y4i cj sj y1j y2j y3j y4j : ℝ)
    (h0 : c ^ 2 + s ^ 2 = y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2)
    (hi : c * ci + s * si = y1 * y1i + y2 * y2i + y3 * y3i + y4 * y4i)
    (hj : c * cj + s * sj = y1 * y1j + y2 * y2j + y3 * y3j + y4 * y4j) :
    -((si * (c + y4) - s * (ci + y4i)) * (sj * (c + y4) - s * (cj + y4j)))
      + (y1i * (c + y4) - y1 * (ci + y4i)) * (y1j * (c + y4) - y1 * (cj + y4j))
      + (y2i * (c + y4) - y2 * (ci + y4i)) * (y2j * (c + y4) - y2 * (cj + y4j))
      + (y3i * (c + y4) - y3 * (ci + y4i)) * (y3j * (c + y4) - y3 * (cj + y4j))
    = (c + y4) ^ 2 *
        (-(ci * cj) - si * sj + y1i * y1j + y2i * y2j + y3i * y3j + y4i * y4j) := by
  linear_combination (-(ci + y4i) * (cj + y4j)) * h0 + ((c + y4) * (cj + y4j)) * hi
    + ((c + y4) * (ci + y4i)) * hj

lemma conf_div (A D n0 n1 n2 n3 m0 m1 m2 m3 R : ℝ) (hD : D ≠ 0)
    (key : -(n0 * m0) + n1 * m1 + n2 * m2 + n3 * m3 = D ^ 2 * R) :
    (A * D) ^ 2 * (-(n0 / D ^ 2 * (m0 / D ^ 2)) + n1 / D ^ 2 * (m1 / D ^ 2)
      + n2 / D ^ 2 * (m2 / D ^ 2) + n3 / D ^ 2 * (m3 / D ^ 2)) = A ^ 2 * R := by
  have e : (A * D) ^ 2 * (-(n0 / D ^ 2 * (m0 / D ^ 2)) + n1 / D ^ 2 * (m1 / D ^ 2)
      + n2 / D ^ 2 * (m2 / D ^ 2) + n3 / D ^ 2 * (m3 / D ^ 2))
      = A ^ 2 * ((-(n0 * m0) + n1 * m1 + n2 * m2 + n3 * m3) / D ^ 2) := by
    field_simp
  rw [e, key]
  field_simp

lemma eta_sum (F G : Fin 4 → ℝ) :
    (∑ a, ∑ b, (Matrix.diagonal ![-1, 1, 1, 1] : Matrix (Fin 4) (Fin 4) ℝ) a b * F a * G b)
      = -(F 0 * G 0) + F 1 * G 1 + F 2 * G 2 + F 3 * G 3 := by
  simp [Fin.sum_univ_four, Matrix.diagonal_apply]

/-- The unit-sphere identities of the hemisphere chart, as polynomial identities. -/
lemma hemi_sphere (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (-T1) ^ 2 + (-(S1 * T2)) ^ 2 + (-(S1 * S2 * T3)) ^ 2 + (S1 * S2 * S3) ^ 2 = 1 := by
  linear_combination (S2 ^ 2 * S3 ^ 2 + S2 ^ 2 * T3 ^ 2 + T2 ^ 2) * r1
    + (-(S3 ^ 2 * T1 ^ 2) + S3 ^ 2 - T1 ^ 2 * T3 ^ 2 + T3 ^ 2) * r2
    + (T1 ^ 2 * T2 ^ 2 - T1 ^ 2 - T2 ^ 2 + 1) * r3

lemma hemi_o1 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (0 : ℝ) = (-T1) * (-(1 - T1 ^ 2)) + (-(S1 * T2)) * (T1 * S1 * T2) + (-(S1 * S2 * T3)) * (T1 * S1 * S2 * T3) + (S1 * S2 * S3) * (-(T1 * S1 * S2 * S3)) := by
  linear_combination (S2^2*S3^2*T1 + S2^2*T1*T3^2 + T1*T2^2) * r1 + (-S3^2*T1^3 + S3^2*T1 - T1^3*T3^2 + T1*T3^2) * r2 + (T1^3*T2^2 - T1^3 - T1*T2^2 + T1) * r3

lemma hemi_o2 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (0 : ℝ) = (-T1) * 0 + (-(S1 * T2)) * (-(S1 * (1 - T2 ^ 2))) + (-(S1 * S2 * T3)) * (S1 * (T2 * S2) * T3) + (S1 * S2 * S3) * (-(S1 * (T2 * S2) * S3)) := by
  linear_combination (S2^2*S3^2*T2 + S2^2*T2*T3^2 + T2^3 - T2) * r1 + (-S3^2*T1^2*T2 + S3^2*T2 - T1^2*T2*T3^2 + T2*T3^2) * r2 + (T1^2*T2^3 - T1^2*T2 - T2^3 + T2) * r3

lemma hemi_o3 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (0 : ℝ) = (-T1) * 0 + (-(S1 * T2)) * 0 + (-(S1 * S2 * T3)) * (-(S1 * S2 * (1 - T3 ^ 2))) + (S1 * S2 * S3) * (-(S1 * S2 * (T3 * S3))) := by
  linear_combination (S2^2*S3^2*T3 + S2^2*T3^3 - S2^2*T3) * r1 + (-S3^2*T1^2*T3 + S3^2*T3 - T1^2*T3^3 + T1^2*T3 + T3^3 - T3) * r2 + (T1^2*T2^2*T3 - T1^2*T3 - T2^2*T3 + T3) * r3

lemma hemi_m11 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (-(1 - T1 ^ 2)) * (-(1 - T1 ^ 2)) + (T1 * S1 * T2) * (T1 * S1 * T2) + (T1 * S1 * S2 * T3) * (T1 * S1 * S2 * T3) + (-(T1 * S1 * S2 * S3)) * (-(T1 * S1 * S2 * S3)) = 1 - T1 ^ 2 := by
  linear_combination (S2^2*S3^2*T1^2 + S2^2*T1^2*T3^2 + T1^2*T2^2) * r1 + (-S3^2*T1^4 + S3^2*T1^2 - T1^4*T3^2 + T1^2*T3^2) * r2 + (T1^4*T2^2 - T1^4 - T1^2*T2^2 + T1^2) * r3

lemma hemi_m12 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (-(1 - T1 ^ 2)) * 0 + (T1 * S1 * T2) * (-(S1 * (1 - T2 ^ 2))) + (T1 * S1 * S2 * T3) * (S1 * (T2 * S2) * T3) + (-(T1 * S1 * S2 * S3)) * (-(S1 * (T2 * S2) * S3)) = 0 := by
  linear_combination (S2^2*S3^2*T1*T2 + S2^2*T1*T2*T3^2 + T1*T2^3 - T1*T2) * r1 + (-S3^2*T1^3*T2 + S3^2*T1*T2 - T1^3*T2*T3^2 + T1*T2*T3^2) * r2 + (T1^3*T2^3 - T1^3*T2 - T1*T2^3 + T1*T2) * r3

lemma hemi_m13 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    (-(1 - T1 ^ 2)) * 0 + (T1 * S1 * T2) * 0 + (T1 * S1 * S2 * T3) * (-(S1 * S2 * (1 - T3 ^ 2))) + (-(T1 * S1 * S2 * S3)) * (-(S1 * S2 * (T3 * S3))) = 0 := by
  linear_combination (S2^2*S3^2*T1*T3 + S2^2*T1*T3^3 - S2^2*T1*T3) * r1 + (-S3^2*T1^3*T3 + S3^2*T1*T3 - T1^3*T3^3 + T1^3*T3 + T1*T3^3 - T1*T3) * r2 + (T1^3*T2^2*T3 - T1^3*T3 - T1*T2^2*T3 + T1*T3) * r3

lemma hemi_m22 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    0 * 0 + (-(S1 * (1 - T2 ^ 2))) * (-(S1 * (1 - T2 ^ 2))) + (S1 * (T2 * S2) * T3) * (S1 * (T2 * S2) * T3) + (-(S1 * (T2 * S2) * S3)) * (-(S1 * (T2 * S2) * S3)) = (1 - T1 ^ 2) * (1 - T2 ^ 2) := by
  linear_combination (S2^2*S3^2*T2^2 + S2^2*T2^2*T3^2 + T2^4 - 2*T2^2 + 1) * r1 + (-S3^2*T1^2*T2^2 + S3^2*T2^2 - T1^2*T2^2*T3^2 + T2^2*T3^2) * r2 + (T1^2*T2^4 - T1^2*T2^2 - T2^4 + T2^2) * r3

lemma hemi_m23 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    0 * 0 + (-(S1 * (1 - T2 ^ 2))) * 0 + (S1 * (T2 * S2) * T3) * (-(S1 * S2 * (1 - T3 ^ 2))) + (-(S1 * (T2 * S2) * S3)) * (-(S1 * S2 * (T3 * S3))) = 0 := by
  linear_combination (S2^2*S3^2*T2*T3 + S2^2*T2*T3^3 - S2^2*T2*T3) * r1 + (-S3^2*T1^2*T2*T3 + S3^2*T2*T3 - T1^2*T2*T3^3 + T1^2*T2*T3 + T2*T3^3 - T2*T3) * r2 + (T1^2*T2^3*T3 - T1^2*T2*T3 - T2^3*T3 + T2*T3) * r3

lemma hemi_m33 (T1 S1 T2 S2 T3 S3 : ℝ) (r1 : S1 ^ 2 = 1 - T1 ^ 2) (r2 : S2 ^ 2 = 1 - T2 ^ 2)
    (r3 : S3 ^ 2 = 1 - T3 ^ 2) :
    0 * 0 + 0 * 0 + (-(S1 * S2 * (1 - T3 ^ 2))) * (-(S1 * S2 * (1 - T3 ^ 2))) + (-(S1 * S2 * (T3 * S3))) * (-(S1 * S2 * (T3 * S3))) = (1 - T1 ^ 2) * (1 - T2 ^ 2) * (1 - T3 ^ 2) := by
  linear_combination (S2^2*S3^2*T3^2 + S2^2*T3^4 - 2*S2^2*T3^2 + S2^2) * r1 + (-S3^2*T1^2*T3^2 + S3^2*T3^2 - T1^2*T3^4 + 2*T1^2*T3^2 - T1^2 + T3^4 - 2*T3^2 + 1) * r2 + (T1^2*T2^2*T3^2 - T1^2*T3^2 - T2^2*T3^2 + T3^2) * r3

lemma hemi_hi (x : Pt) (μ : Fin 4) (c s ia : ℝ) :
    c * (if μ = 0 then -s * ia else 0) + s * (if μ = 0 then c * ia else 0)
      = y1H x * pd μ y1H x + y2H x * pd μ y2H x + y3H x * pd μ y3H x + y4H x * pd μ y4H x := by
  have r1 := sc_sq (x 1)
  have r2 := sc_sq (x 2)
  have r3 := sc_sq (x 3)
  have o1 := hemi_o1 _ _ _ _ _ _ r1 r2 r3
  have o2 := hemi_o2 _ _ _ _ _ _ r1 r2 r3
  have o3 := hemi_o3 _ _ _ _ _ _ r1 r2 r3
  simp only [pd_y1H, pd_y2H, pd_y3H, pd_y4H]
  simp only [y1H, y2H, y3H, y4H, sep, sg, one_mul, mul_one]
  fin_cases μ <;> simp
  · ring
  · linear_combination o1
  · linear_combination o2
  · linear_combination o3

lemma hemi_hR (x : Pt) (i j : Fin 4) (c s ia : ℝ) (hsc : s ^ 2 + c ^ 2 = 1) :
    -((if i = 0 then -s * ia else 0) * (if j = 0 then -s * ia else 0))
      - (if i = 0 then c * ia else 0) * (if j = 0 then c * ia else 0)
      + pd i y1H x * pd j y1H x + pd i y2H x * pd j y2H x + pd i y3H x * pd j y3H x
      + pd i y4H x * pd j y4H x
    = if i = j then (if i = 0 then -(ia ^ 2) else if i = 1 then sg (x 1)
        else if i = 2 then sg (x 1) * sg (x 2) else sg (x 1) * sg (x 2) * sg (x 3)) else 0 := by
  have r1 := sc_sq (x 1)
  have r2 := sc_sq (x 2)
  have r3 := sc_sq (x 3)
  have m11 := hemi_m11 _ _ _ _ _ _ r1 r2 r3
  have m12 := hemi_m12 _ _ _ _ _ _ r1 r2 r3
  have m13 := hemi_m13 _ _ _ _ _ _ r1 r2 r3
  have m22 := hemi_m22 _ _ _ _ _ _ r1 r2 r3
  have m23 := hemi_m23 _ _ _ _ _ _ r1 r2 r3
  have m33 := hemi_m33 _ _ _ _ _ _ r1 r2 r3
  simp only [pd_y1H, pd_y2H, pd_y3H, pd_y4H, sg]
  fin_cases i <;> fin_cases j <;> simp
  all_goals first
    | linear_combination (-(ia ^ 2)) * hsc
    | linear_combination m11
    | linear_combination m12
    | linear_combination m13
    | linear_combination m22
    | linear_combination m23
    | linear_combination m33

lemma confFlat_hemi {a η : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hcos : ∀ t, 0 < Real.cos (η t)) :
    ConfFlat (hemi a) := by
  have hηs : ContDiff ℝ ∞ η := by
    refine contDiff_infty_iff_deriv.2 ⟨fun t => (hη t).differentiableAt, ?_⟩
    rw [show deriv η = fun t => 1 / a t from funext fun t => (hη t).deriv]
    exact contDiff_const.div ha (fun t => (hpos t).ne')
  have hcd : ∀ t, HasDerivAt (fun s => Real.cos (η s)) (-Real.sin (η t) * (1 / a t)) t :=
    fun t => (Real.hasDerivAt_cos (η t)).comp t (hη t)
  have hsd : ∀ t, HasDerivAt (fun s => Real.sin (η s)) (Real.cos (η t) * (1 / a t)) t :=
    fun t => (Real.hasDerivAt_sin (η t)).comp t (hη t)
  have hC : ContDiff ℝ ∞ (fun y : Pt => Real.cos (η (y 0))) :=
    contDiff_lift (Real.contDiff_cos.comp hηs)
  have hS : ContDiff ℝ ∞ (fun y : Pt => Real.sin (η (y 0))) :=
    contDiff_lift (Real.contDiff_sin.comp hηs)
  have hDs : ContDiff ℝ ∞ (fun y : Pt => Real.cos (η (y 0)) + y4H y) := hC.add contDiff_y4H
  have hDpos : ∀ y : Pt, 0 < Real.cos (η (y 0)) + y4H y :=
    fun y => add_pos (hcos _) (y4H_pos y)
  refine ⟨fun y => a (y 0) * (Real.cos (η (y 0)) + y4H y),
    fun y => ![Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y),
      y1H y / (Real.cos (η (y 0)) + y4H y), y2H y / (Real.cos (η (y 0)) + y4H y),
      y3H y / (Real.cos (η (y 0)) + y4H y)],
    fun y => mul_pos (hpos _) (hDpos y), (contDiff_lift ha).mul hDs, ?_, ?_⟩
  · intro A
    fin_cases A
    · exact hS.div hDs (fun y => (hDpos y).ne')
    · exact contDiff_y1H.div hDs (fun y => (hDpos y).ne')
    · exact contDiff_y2H.div hDs (fun y => (hDpos y).ne')
    · exact contDiff_y3H.div hDs (fun y => (hDpos y).ne')
  · intro x i j
    have hne : a (x 0) ≠ 0 := (hpos _).ne'
    have hD : Real.cos (η (x 0)) + y4H x ≠ 0 := (hDpos x).ne'
    have hsc := Real.sin_sq_add_cos_sq (η (x 0))
    have r1 := sc_sq (x 1)
    have r2 := sc_sq (x 2)
    have r3 := sc_sq (x 3)
    have pC : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.cos (η (y 0))) x =
        if μ = 0 then -Real.sin (η (x 0)) * (1 / a (x 0)) else 0 := fun μ => by
      rw [pd_time (fun t => Real.cos (η t)) μ x, (hcd (x 0)).deriv]
    have pS : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.sin (η (y 0))) x =
        if μ = 0 then Real.cos (η (x 0)) * (1 / a (x 0)) else 0 := fun μ => by
      rw [pd_time (fun t => Real.sin (η t)) μ x, (hsd (x 0)).deriv]
    have pD : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.cos (η (y 0)) + y4H y) x =
        pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x :=
      fun μ => pd_add hC contDiff_y4H μ x
    have p0 : ∀ μ : Fin 4,
        pd μ (fun y : Pt => Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y)) x =
        (pd μ (fun y : Pt => Real.sin (η (y 0))) x * (Real.cos (η (x 0)) + y4H x)
          - Real.sin (η (x 0)) * (pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x))
          / (Real.cos (η (x 0)) + y4H x) ^ 2 := fun μ => by
      rw [pd_div hS hDs μ x hD, pD]
    have p1 : ∀ μ : Fin 4,
        pd μ (fun y : Pt => y1H y / (Real.cos (η (y 0)) + y4H y)) x =
        (pd μ y1H x * (Real.cos (η (x 0)) + y4H x)
          - y1H x * (pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x))
          / (Real.cos (η (x 0)) + y4H x) ^ 2 := fun μ => by
      rw [pd_div contDiff_y1H hDs μ x hD, pD]
    have p2 : ∀ μ : Fin 4,
        pd μ (fun y : Pt => y2H y / (Real.cos (η (y 0)) + y4H y)) x =
        (pd μ y2H x * (Real.cos (η (x 0)) + y4H x)
          - y2H x * (pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x))
          / (Real.cos (η (x 0)) + y4H x) ^ 2 := fun μ => by
      rw [pd_div contDiff_y2H hDs μ x hD, pD]
    have p3 : ∀ μ : Fin 4,
        pd μ (fun y : Pt => y3H y / (Real.cos (η (y 0)) + y4H y)) x =
        (pd μ y3H x * (Real.cos (η (x 0)) + y4H x)
          - y3H x * (pd μ (fun y : Pt => Real.cos (η (y 0))) x + pd μ y4H x))
          / (Real.cos (η (x 0)) + y4H x) ^ 2 := fun μ => by
      rw [pd_div contDiff_y3H hDs μ x hD, pD]
    have h0 : Real.cos (η (x 0)) ^ 2 + Real.sin (η (x 0)) ^ 2
        = y1H x ^ 2 + y2H x ^ 2 + y3H x ^ 2 + y4H x ^ 2 := by
      have := hemi_sphere _ _ _ _ _ _ r1 r2 r3
      simp only [y1H, y2H, y3H, y4H, sep, one_mul, mul_one]
      linarith
    have hi : ∀ μ : Fin 4, Real.cos (η (x 0)) * pd μ (fun y : Pt => Real.cos (η (y 0))) x
        + Real.sin (η (x 0)) * pd μ (fun y : Pt => Real.sin (η (y 0))) x
        = y1H x * pd μ y1H x + y2H x * pd μ y2H x + y3H x * pd μ y3H x + y4H x * pd μ y4H x := by
      intro μ
      rw [pC, pS]
      exact hemi_hi x μ _ _ _
    have hR : -(pd i (fun y : Pt => Real.cos (η (y 0))) x * pd j (fun y : Pt => Real.cos (η (y 0))) x)
        - pd i (fun y : Pt => Real.sin (η (y 0))) x * pd j (fun y : Pt => Real.sin (η (y 0))) x
        + pd i y1H x * pd j y1H x + pd i y2H x * pd j y2H x + pd i y3H x * pd j y3H x
        + pd i y4H x * pd j y4H x
        = if i = j then (if i = 0 then -((1 / a (x 0)) ^ 2) else if i = 1 then sg (x 1)
            else if i = 2 then sg (x 1) * sg (x 2) else sg (x 1) * sg (x 2) * sg (x 3)) else 0 := by
      simp only [pC, pS]
      exact hemi_hR x i j _ _ _ hsc
    have hg : hemi a x i j = a (x 0) ^ 2 *
        (if i = j then (if i = 0 then -((1 / a (x 0)) ^ 2) else if i = 1 then sg (x 1)
            else if i = 2 then sg (x 1) * sg (x 2) else sg (x 1) * sg (x 2) * sg (x 3)) else 0) := by
      fin_cases i <;> fin_cases j <;> simp [hemi] <;> field_simp
    rw [eta_sum (fun A => pd i (fun y : Pt => (![Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y),
      y1H y / (Real.cos (η (y 0)) + y4H y), y2H y / (Real.cos (η (y 0)) + y4H y),
      y3H y / (Real.cos (η (y 0)) + y4H y)] : Fin 4 → ℝ) A) x)
      (fun B => pd j (fun y : Pt => (![Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y),
      y1H y / (Real.cos (η (y 0)) + y4H y), y2H y / (Real.cos (η (y 0)) + y4H y),
      y3H y / (Real.cos (η (y 0)) + y4H y)] : Fin 4 → ℝ) B) x)]
    rw [hg, ← hR]
    have key := conf_alg _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ h0 (hi i) (hi j)
    have fin := conf_div (a (x 0)) _ _ _ _ _ _ _ _ _ _ hD key
    refine Eq.trans fin.symm ?_
    show _ = (a (x 0) * (Real.cos (η (x 0)) + y4H x)) ^ 2 * (-(pd i (fun y : Pt => Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y)) x * pd j (fun y : Pt => Real.sin (η (y 0)) / (Real.cos (η (y 0)) + y4H y)) x)
      + pd i (fun y : Pt => y1H y / (Real.cos (η (y 0)) + y4H y)) x * pd j (fun y : Pt => y1H y / (Real.cos (η (y 0)) + y4H y)) x
      + pd i (fun y : Pt => y2H y / (Real.cos (η (y 0)) + y4H y)) x * pd j (fun y : Pt => y2H y / (Real.cos (η (y 0)) + y4H y)) x
      + pd i (fun y : Pt => y3H y / (Real.cos (η (y 0)) + y4H y)) x * pd j (fun y : Pt => y3H y / (Real.cos (η (y 0)) + y4H y)) x)
    rw [p0, p0, p1, p1, p2, p2, p3, p3]

/-! ### Closed FRW: the null geodesic through the hemisphere centre, achronality -/

/-- The Gudermannian function `gd x = arctan (sinh x)`; `gd' = sech`. -/
def gd (x : ℝ) : ℝ := Real.arctan (Real.sinh x)

lemma hasDerivAt_gd (x : ℝ) : HasDerivAt gd (sc x) x := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos x).ne'
  have h := (Real.hasDerivAt_arctan (Real.sinh x)).comp x (Real.hasDerivAt_sinh x)
  refine h.congr_deriv ?_
  have e : 1 + Real.sinh x ^ 2 = Real.cosh x ^ 2 := by rw [Real.cosh_sq]; ring
  rw [e]
  unfold sc
  field_simp

lemma lipschitz_gd : LipschitzWith 1 gd := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_gd t).differentiableAt)
    (fun t => ?_)
  rw [(hasDerivAt_gd t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
    abs_of_pos (sc_pos t), NNReal.coe_one]
  unfold sc
  rw [inv_eq_one_div, div_le_one (Real.cosh_pos t)]
  exact Real.one_le_cosh t

lemma cosh_arsinh_tan {θ : ℝ} (hc : 0 < Real.cos θ) :
    Real.cosh (Real.arsinh (Real.tan θ)) = 1 / Real.cos θ := by
  rw [Real.cosh_arsinh]
  have e : 1 + Real.tan θ ^ 2 = (1 / Real.cos θ) ^ 2 := by
    have := Real.sin_sq_add_cos_sq θ
    have hne := hc.ne'
    rw [Real.tan_eq_sin_div_cos]
    field_simp
    linarith
  rw [e, Real.sqrt_sq (by positivity)]

lemma tanh_arsinh_tan {θ : ℝ} (hc : 0 < Real.cos θ) :
    Real.tanh (Real.arsinh (Real.tan θ)) = Real.sin θ := by
  have hne := hc.ne'
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_arsinh, cosh_arsinh_tan hc, Real.tan_eq_sin_div_cos]
  field_simp

lemma sc_arsinh_tan {θ : ℝ} (hc : 0 < Real.cos θ) :
    sc (Real.arsinh (Real.tan θ)) = Real.cos θ := by
  have hne := hc.ne'
  unfold sc
  rw [cosh_arsinh_tan hc]
  field_simp

lemma sg_arsinh_tan {θ : ℝ} (hc : 0 < Real.cos θ) :
    sg (Real.arsinh (Real.tan θ)) = Real.cos θ ^ 2 := by
  have h := sc_sq (Real.arsinh (Real.tan θ))
  rw [sc_arsinh_tan hc] at h
  unfold sg
  linarith

lemma gd_arsinh_tan {θ : ℝ} (h1 : -(π / 2) < θ) (h2 : θ < π / 2) :
    gd (Real.arsinh (Real.tan θ)) = θ := by
  unfold gd
  rw [Real.sinh_arsinh, Real.arctan_tan h1 h2]

lemma sg_zero : sg 0 = 1 := by simp [sg]

/-- The null geodesic of closed FRW through the centre of the hemisphere: `x⁰ = τ(l)`,
`x¹ = arsinh (tan θ)` (i.e. `tanh x¹ = sin θ`), `θ = η(τ(l))`. -/
def gamH (η τ : ℝ → ℝ) : ℝ → Pt :=
  fun l => ![τ l, Real.arsinh (Real.tan (η (τ l))), 0, 0]

/-- Its velocity. -/
def kH (a η τ : ℝ → ℝ) (l : ℝ) : Fin 4 → ℝ :=
  ![1 / a (τ l), 1 / (a (τ l) ^ 2 * Real.cos (η (τ l))), 0, 0]

section
variable {a η τ : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
  (hη : ∀ t, HasDerivAt η (1 / a t) t) (hcos : ∀ t, 0 < Real.cos (η t))
  (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l)
include hpos hη hcos hτ

omit hcos in
lemma hasDerivAt_thetaH (l : ℝ) : HasDerivAt (fun l => η (τ l)) (1 / a (τ l) ^ 2) l :=
  ((hη (τ l)).comp l (hτ l)).congr_deriv (by
    have := (hpos (τ l)).ne'
    field_simp)

lemma hasDerivAt_xiH (l : ℝ) : HasDerivAt (fun l => Real.arsinh (Real.tan (η (τ l))))
    (1 / (a (τ l) ^ 2 * Real.cos (η (τ l)))) l := by
  have hc := (hcos (τ l)).ne'
  have han := (hpos (τ l)).ne'
  have hθ := hasDerivAt_thetaH hpos hη hτ l
  have h0 : HasDerivAt (fun l => Real.tan (η (τ l)))
      (1 / Real.cos (η (τ l)) ^ 2 * (1 / a (τ l) ^ 2)) l :=
    HasDerivAt.comp (h := fun l => η (τ l)) (h₂ := Real.tan) l (Real.hasDerivAt_tan hc) hθ
  have h1 := HasDerivAt.comp (h := fun l => Real.tan (η (τ l))) (h₂ := Real.arsinh) l
    (Real.hasDerivAt_arsinh _) h0
  refine h1.congr_deriv ?_
  have e := cosh_arsinh_tan (hcos (τ l))
  rw [Real.cosh_arsinh] at e
  rw [e]
  field_simp

lemma vel_gamH (l : ℝ) : vel (gamH η τ) l = kH a η τ l := by
  funext i
  fin_cases i
  · exact (hτ l).deriv
  · exact (hasDerivAt_xiH hpos hη hcos hτ l).deriv
  · exact deriv_const l 0
  · exact deriv_const l 0

include ha in
lemma geodesic_gamH : IsCompleteGeodesic (hemi a) (gamH η τ) := by
  intro l i
  have hc := (hcos (τ l)).ne'
  have han := (hpos (τ l)).ne'
  have hθ := hasDerivAt_thetaH hpos hη hτ l
  have htanh := tanh_arsinh_tan (hcos (τ l))
  have hsg := sg_arsinh_tan (hcos (τ l))
  have hcθ : HasDerivAt (fun l => Real.cos (η (τ l)))
      (-Real.sin (η (τ l)) * (1 / a (τ l) ^ 2)) l :=
    HasDerivAt.comp (h := fun l => η (τ l)) (h₂ := Real.cos) l (Real.hasDerivAt_cos _) hθ
  have hbs : HasDerivAt (fun l => a (τ l)) (hub a (τ l) * a (τ l) * (1 / a (τ l))) l :=
    (hasDerivAt_a ha hpos (τ l)).comp l (hτ l)
  refine ⟨?_, ?_⟩
  · fin_cases i
    · exact (hτ l).differentiableAt
    · exact (hasDerivAt_xiH hpos hη hcos hτ l).differentiableAt
    · exact differentiableAt_const 0
    · exact differentiableAt_const 0
  · have e : (fun l => vel (gamH η τ) l i) = fun l => kH a η τ l i := by
      funext l'
      rw [vel_gamH hpos hη hcos hτ]
    rw [e, vel_gamH hpos hη hcos hτ]
    simp only [gam_hemi_apply ha hpos]
    fin_cases i
    · have h0 := hbs.inv han
      refine (h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kH]
      · simp [Fin.sum_univ_four, kH, gamH, KH0, KH1, KH2, KH3, hsg, htanh, sg_zero]
        field_simp
    · have h1 := ((hbs.pow 2).mul hcθ).inv (mul_ne_zero (pow_ne_zero 2 han) hc)
      refine (h1.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kH]
      · simp [Fin.sum_univ_four, kH, gamH, KH0, KH1, KH2, KH3, hsg, htanh, sg_zero]
        field_simp
        ring
    · refine (hasDerivAt_const l (0 : ℝ)).congr_deriv ?_
      simp [kH, gamH, KH0, KH1, KH2, KH3, Fin.sum_univ_four]
    · refine (hasDerivAt_const l (0 : ℝ)).congr_deriv ?_
      simp [kH, gamH, KH0, KH1, KH2, KH3, Fin.sum_univ_four]

lemma null_gamH : IsNull (hemi a) (gamH η τ) := by
  intro l
  have hc := (hcos (τ l)).ne'
  have han := (hpos (τ l)).ne'
  have hsg := sg_arsinh_tan (hcos (τ l))
  rw [vel_gamH hpos hη hcos hτ]
  refine ⟨fun h0 => ?_, ?_⟩
  · have := congrFun h0 0
    simp [kH, han] at this
  · rw [hemi_quad]
    simp [kH, gamH, hsg]
    field_simp
    ring

include ha in
lemma along_ein_gamH (l : ℝ) :
    along (Ein (hemi a)) (gamH η τ) l
      = -2 * (deriv (hub a) (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2 := by
  have hc := (hcos (τ l)).ne'
  have han := (hpos (τ l)).ne'
  have hsg := sg_arsinh_tan (hcos (τ l))
  rw [ein_hemi_eq_diag ha hpos]
  unfold along
  rw [vel_gamH hpos hη hcos hτ, diagH_quad]
  simp [kH, gamH, hsg, sigE, piE, sg_zero]
  field_simp
  ring

end

/-- Achronality of the null geodesic through the hemisphere centre: `gd(x¹) − η(x⁰)` vanishes on
it and strictly decreases along almost-everywhere timelike future-directed curves (in the conformal
Einstein-static picture `gd(x¹) − π/2` is the polar angle and `η` the conformal time). -/
lemma achronal_hemi {a η τ : ℝ → ℝ} {K : NNReal} (hpos : ∀ t, 0 < a t)
    (hη : ∀ t, HasDerivAt η (1 / a t) t) (hL : LipschitzWith K η)
    (hηI : ∀ t, η t ∈ Set.Ioo (-(π / 2)) (π / 2)) : Achronal (hemi a) (gamH η τ) := by
  rintro c s₁ s₂ hlt ⟨hac, htl⟩ ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have hFac : AbsolutelyContinuousOnInterval (fun s => gd (c s 1) - η (c s 0)) s₁ s₂ :=
    (lipschitz_gd.comp_absolutelyContinuousOnInterval (hac 1)).sub
      (hL.comp_absolutelyContinuousOnInterval (hac 0))
  have hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → deriv (fun s => gd (c s 1) - η (c s 0)) s < 0 := by
    filter_upwards [htl, (hac 0).ae_differentiableAt, (hac 1).ae_differentiableAt]
      with s hs d0 d1 hsI
    have hsU : s ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le hlt.le]; exact hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    have D0 := (d0 hsU).hasDerivAt
    have D1 := (d1 hsU).hasDerivAt
    have D2 := (hη (c s 0)).comp s D0
    have D3 := (hasDerivAt_gd (c s 1)).comp s D1
    have hF : HasDerivAt (fun s => gd (c s 1) - η (c s 0))
        (sc (c s 1) * deriv (fun s => c s 1) s - 1 / a (c s 0) * deriv (fun s => c s 0) s) s :=
      D3.sub D2
    rw [hF.deriv]
    have hC : 0 < a (c s 0) := hpos _
    have hS : 0 < sc (c s 1) := sc_pos _
    have s1 := sg_pos (c s 1)
    have s2 := sg_pos (c s 2)
    have s3 := sg_pos (c s 3)
    rw [hemi_quad] at hm
    have hsq : sg (c s 1) = sc (c s 1) ^ 2 := by rw [sc_sq]; rfl
    have hv0' : 0 < deriv (fun s => c s 0) s := hv0
    have hm' : -(deriv (fun s => c s 0) s ^ 2)
        + (a (c s 0) ^ 2 * sg (c s 1) * deriv (fun s => c s 1) s ^ 2
        + a (c s 0) ^ 2 * sg (c s 1) * sg (c s 2) * vel c s 2 ^ 2
        + a (c s 0) ^ 2 * sg (c s 1) * sg (c s 2) * sg (c s 3) * vel c s 3 ^ 2) < 0 := hm
    have p2 : 0 ≤ a (c s 0) ^ 2 * sg (c s 1) * sg (c s 2) * vel c s 2 ^ 2 := by positivity
    have p3 : 0 ≤ a (c s 0) ^ 2 * sg (c s 1) * sg (c s 2) * sg (c s 3) * vel c s 3 ^ 2 := by
      positivity
    have key : a (c s 0) * sc (c s 1) * deriv (fun s => c s 1) s < deriv (fun s => c s 0) s := by
      by_contra hge
      have hge := not_lt.mp hge
      have h2 : deriv (fun s => c s 0) s ^ 2
          ≤ (a (c s 0) * sc (c s 1) * deriv (fun s => c s 1) s) ^ 2 :=
        pow_le_pow_left₀ hv0'.le hge 2
      have e3 : (a (c s 0) * sc (c s 1) * deriv (fun s => c s 1) s) ^ 2
          = a (c s 0) ^ 2 * sg (c s 1) * deriv (fun s => c s 1) s ^ 2 := by rw [hsq]; ring
      rw [e3] at h2
      linarith
    have key2 : sc (c s 1) * deriv (fun s => c s 1) s
        < deriv (fun s => c s 0) s / a (c s 0) := by
      rw [lt_div_iff₀ hC]
      linarith
    have e2 : 1 / a (c s 0) * deriv (fun s => c s 0) s
        = deriv (fun s => c s 0) s / a (c s 0) := by ring
    rw [e2]
    linarith
  have hlt' := ac_lt hlt hFac hneg
  have hend : ∀ l, gd (gamH η τ l 1) - η (gamH η τ l 0) = 0 := by
    intro l
    have e0 : gamH η τ l 0 = τ l := rfl
    have e1' : gamH η τ l 1 = Real.arsinh (Real.tan (η (τ l))) := rfl
    rw [e0, e1', gd_arsinh_tan (hηI (τ l)).1 (hηI (τ l)).2, sub_self]
  have z1 : gd (c s₁ 1) - η (c s₁ 0) = 0 := by
    rw [← e₁]; exact hend l₁
  have z2 : gd (c s₂ 1) - η (c s₂ 0) = 0 := by
    rw [← e₂]; exact hend l₂
  simp only [z1, z2, lt_self_iff_false] at hlt'

/-- A closed FRW chart with `a ≥ m₀ > 0`, `Y = Ḣ − 1/a² > 0` with bounded primitive, and conformal
time `|η| < π/2`, whose Einstein tensor is admitted by `T`, refutes `MC[T, A_true]`. -/
lemma hemi_counter {a η Hf : ℝ → ℝ} {m0 C : ℝ} {K : NNReal} (ha : ContDiff ℝ ∞ a) (hm : 0 < m0)
    (h1 : ∀ t, m0 ≤ a t) (hη : ∀ t, HasDerivAt η (1 / a t) t) (hL : LipschitzWith K η)
    (hηI : ∀ t, η t ∈ Set.Ioo (-(π / 2)) (π / 2))
    (hq0 : ∀ t, 0 < deriv (hub a) t - 1 / a t ^ 2)
    (hH : ∀ t, HasDerivAt Hf (deriv (hub a) t - 1 / a t ^ 2) t) (hB : ∀ t, |Hf t| ≤ C)
    (T : MatterLaw) (hmem : Ein (hemi a) ∈ T (hemi a)) : ¬ MC T A_true := by
  have hpos : ∀ t, 0 < a t := fun t => lt_of_lt_of_le hm (h1 t)
  have hcos : ∀ t, 0 < Real.cos (η t) := fun t => Real.cos_pos_of_mem_Ioo (hηI t)
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau' ha.continuous hm h1
  have hqc : Continuous (fun t => deriv (hub a) t - 1 / a t ^ 2) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff ha hpos)).2).continuous.sub
      (continuous_const.div (ha.continuous.pow 2) (fun t => pow_ne_zero 2 (hpos t).ne'))
  have hal : along (Ein (hemi a)) (gamH η τ)
      = fun l => -2 * (deriv (hub a) (τ l) - 1 / a (τ l) ^ 2) / a (τ l) ^ 2 :=
    funext fun l => along_ein_gamH ha hpos hη hcos hτ l
  obtain ⟨hint, hneg⟩ := anec_neg_of_profile' ha.continuous hm h1 hqc hq0 hH hB hτ htop hbot
  intro hMC
  have := hMC (hemi a) (Ein (hemi a)) _ (isSpacetime_hemi ha hpos) hmem (fun x i j => rfl) trivial
    (geodesic_gamH ha hpos hη hcos hτ) (null_gamH hpos hη hcos hτ)
    (achronal_hemi hpos hη hL hηI) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### The closed bounce `a = a₀ cosh(c t)` on the hemisphere chart -/

lemma rA_bA (α β : ℝ) {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    rA α β (bA b0 c) t =
      (3 * (1 / b0 ^ 2) + 3 * α * ((1 / b0 ^ 2) ^ 2 - (c ^ 2) ^ 2) + 3 * β * (1 / b0 ^ 2) ^ 2)
          * (1 - Th c t ^ 2) ^ 2
      + (3 * (1 / b0 ^ 2 + c ^ 2) + 6 * α * c ^ 2 * (c ^ 2 - 1 / b0 ^ 2)
          + 6 * β * (1 / b0 ^ 2) * c ^ 2) * (Th c t ^ 2 * (1 - Th c t ^ 2))
      + (3 * c ^ 2 + 3 * β * (c ^ 2) ^ 2) * (Th c t ^ 2) ^ 2 := by
  simp only [rA, piE, h1A1, hub_bA hb0, d1_aP, d2_aP, u_bA hb0]
  ring

section
variable {b0 c : ℝ} (hb0 : 0 < b0) (hc : 0 < c) (hbc : 1 < c ^ 2 * b0 ^ 2)
include hb0 hc hbc

/-- The conformal time of the bounce stays in `(−π/2, π/2)` (conformal height `π/(a₀c) < π`). -/
lemma fA_mem (t : ℝ) : fA b0 c t ∈ Set.Ioo (-(π / 2)) (π / 2) := by
  have hd := cb_ge hb0 hc hbc
  have hd0 : 0 < c * b0 := mul_pos hc hb0
  have ha1 := Real.arctan_lt_pi_div_two (Real.sinh (c * t))
  have ha2 := Real.neg_pi_div_two_lt_arctan (Real.sinh (c * t))
  have e : fA b0 c t = Real.arctan (Real.sinh (c * t)) / (c * b0) := by
    unfold fA
    rw [div_div]
  rw [e]
  constructor
  · rcases le_or_gt 0 (Real.arctan (Real.sinh (c * t))) with h | h
    · have : 0 ≤ Real.arctan (Real.sinh (c * t)) / (c * b0) := div_nonneg h hd0.le
      linarith [Real.pi_pos]
    · have h2 : -Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ -Real.arctan (Real.sinh (c * t)) :=
        div_le_self (by linarith) hd
      have e2 : -Real.arctan (Real.sinh (c * t)) / (c * b0)
          = -(Real.arctan (Real.sinh (c * t)) / (c * b0)) := by ring
      linarith
  · rcases le_or_gt (Real.arctan (Real.sinh (c * t))) 0 with h | h
    · have : Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg h hd0.le
      linarith [Real.pi_pos]
    · have h2 : Real.arctan (Real.sinh (c * t)) / (c * b0) ≤ Real.arctan (Real.sinh (c * t)) :=
        div_le_self h.le hd
      linarith

/-- Closed cosh family: membership data give a counterexample. -/
lemma hemi_family (T : MatterLaw) (hmem : Ein (hemi (bA b0 c)) ∈ T (hemi (bA b0 c))) :
    ¬ MC T A_true := by
  have hk := ck_pos hb0 hc hbc
  refine hemi_counter (Hf := fun t => (c - 1 / (b0 ^ 2 * c)) * Th c t)
    (C := |c - 1 / (b0 ^ 2 * c)|) (bA_contDiff b0 c) hb0 (bA_ge hb0 c)
    (hasDerivAt_fA hb0 hc) (lipschitz_fA hb0 hc) (fA_mem hb0 hc hbc) (fun t => ?_)
    (fun t => ?_) (fun t => ?_) T hmem
  · rw [Y_bA hb0 hc hbc]
    exact mul_pos hk (by linarith [Th_sq_lt c t])
  · rw [Y_bA hb0 hc hbc]
    refine ((hasDerivAt_Th c t).const_mul (c - 1 / (b0 ^ 2 * c))).congr_deriv ?_
    field_simp
  · rw [abs_mul]
    have := Th_abs c t
    exact mul_le_of_le_one_right (abs_nonneg _) this

omit hc hbc in
lemma hemi_N_nonneg {α β : ℝ}
    (n0 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1)) (t : ℝ) :
    0 ≤ rA (-α) (-β) (bA b0 c) t - qA (-α) (-β) (bA b0 c) t := by
  have h := NA_bA (-α) (-β) hb0.ne' c t
  have e : rA (-α) (-β) (bA b0 c) t - qA (-α) (-β) (bA b0 c) t = (1 - Th c t ^ 2) *
      ((1 - Th c t ^ 2)
          * (2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
        + Th c t ^ 2 * (2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1))) := by
    rw [h]
    ring
  rw [e]
  have hx := Th_sq_lt c t
  have hx0 := sq_nonneg (Th c t)
  exact mul_nonneg (by linarith) (add_nonneg (mul_nonneg (by linarith) n0) (mul_nonneg hx0 n1))

lemma hemi_family_nec {α β : ℝ}
    (n0 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1)) :
    ¬ MC (T_anom α β) A_true := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  exact hemi_family hb0 hc hbc _ (ein_hemi_mem_anom (bA_contDiff b0 c) hpos
    (confFlat_hemi (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)
      (fun t => Real.cos_pos_of_mem_Ioo (fA_mem hb0 hc hbc t))) (hemi_N_nonneg hb0 n0 n1))

lemma hemi_family_wec {α β : ℝ}
    (n0 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 - 1))
    (n1 : 0 ≤ 2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (β - α) - 1))
    (p0 : 0 ≤ 3 * (1 / b0 ^ 2 - (1 / b0 ^ 2) ^ 2 * (α + β) + α * (c ^ 2) ^ 2))
    (p1 : 0 ≤ 3 * (1 / b0 ^ 2 + c ^ 2 - 2 * (1 / b0 ^ 2) * c ^ 2 * (β - α) - 2 * α * (c ^ 2) ^ 2))
    (p2 : 0 ≤ 3 * c ^ 2 * (1 - β * c ^ 2)) :
    ¬ MC (T_anomW α β) A_true := by
  have hpos : ∀ t, 0 < bA b0 c t := fun t => lt_of_lt_of_le hb0 (bA_ge hb0 c t)
  refine hemi_family hb0 hc hbc _ (ein_hemi_mem_anomW (bA_contDiff b0 c) hpos
    (confFlat_hemi (bA_contDiff b0 c) hpos (hasDerivAt_fA hb0 hc)
      (fun t => Real.cos_pos_of_mem_Ioo (fA_mem hb0 hc hbc t))) (hemi_N_nonneg hb0 n0 n1)
    (fun t => ?_))
  have h := rA_bA (-α) (-β) hb0.ne' c t
  have e : rA (-α) (-β) (bA b0 c) t =
      3 * (1 / b0 ^ 2 - (1 / b0 ^ 2) ^ 2 * (α + β) + α * (c ^ 2) ^ 2) * (1 - Th c t ^ 2) ^ 2
      + 3 * (1 / b0 ^ 2 + c ^ 2 - 2 * (1 / b0 ^ 2) * c ^ 2 * (β - α) - 2 * α * (c ^ 2) ^ 2)
          * (Th c t ^ 2 * (1 - Th c t ^ 2))
      + 3 * c ^ 2 * (1 - β * c ^ 2) * (Th c t ^ 2) ^ 2 := by
    rw [h]
    ring
  rw [e]
  have hx := Th_sq_lt c t
  have hx0 := sq_nonneg (Th c t)
  exact add_nonneg (add_nonneg (mul_nonneg p0 (sq_nonneg _))
    (mul_nonneg p1 (mul_nonneg hx0 (by linarith)))) (mul_nonneg p2 (sq_nonneg _))

end

/-- Null-energy law on the region `α < β`, `0 < β + 5α` (closed bounces with `c² = 2/a₀²`); it
contains `α = 0`, `β > 0` and the half-line `β = −9α`, `α < 0`. -/
lemma clause_H3 (α β : ℝ) (h1 : α < β) (h2 : 0 < β + 5 * α) : ¬ MC (T_anom α β) A_true := by
  have hv : 0 < β - α := by linarith
  set k := 1 / (2 * (β + 5 * α)) + 1 / (4 * (β - α)) with hkdef
  have hk0 : 0 < k := by positivity
  have hk1 : 1 ≤ 2 * k * (β + 5 * α) := by
    have e : 2 * k * (β + 5 * α) = 1 + (β + 5 * α) / (2 * (β - α)) := by
      rw [hkdef]; field_simp; ring
    have : 0 < (β + 5 * α) / (2 * (β - α)) := by positivity
    linarith
  have hk2 : 1 ≤ 4 * k * (β - α) := by
    have e : 4 * k * (β - α) = 2 * (β - α) / (β + 5 * α) + 1 := by
      rw [hkdef]; field_simp; ring
    have : 0 < 2 * (β - α) / (β + 5 * α) := by positivity
    linarith
  have hb0 : 0 < Real.sqrt (1 / k) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt (2 * k) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (1 / k) ^ 2 = 1 / k := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt (2 * k) ^ 2 = 2 * k := Real.sq_sqrt (by positivity)
  have e3 : 1 / (1 / k) = k := by field_simp
  refine hemi_family_nec hb0 hc ?_ ?_ ?_
  · rw [e1, e2]
    have : 2 * k * (1 / k) = 2 := by field_simp
    linarith
  all_goals rw [e1, e2, e3]
  · have e : 2 * (2 * k - k) * (2 * k * (α + β) + 4 * α * (2 * k) - 1)
        = 2 * k * (2 * k * (β + 5 * α) - 1) := by ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)
  · have e : 2 * (2 * k - k) * (2 * (2 * k) * (β - α) - 1) = 2 * k * (4 * k * (β - α) - 1) := by
      ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)

/-- Weak-energy law, `α ≥ 0`, `β ≥ 2α`, `β > 0` (closed bounce `a₀² = 2β`, `c² = 1/β`). -/
lemma clause_HW1 (α β : ℝ) (hα : 0 ≤ α) (h2 : 2 * α ≤ β) (hβ : 0 < β) :
    ¬ MC (T_anomW α β) A_true := by
  have hb0 : 0 < Real.sqrt (2 * β) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt (1 / β) := Real.sqrt_pos.mpr (by positivity)
  have e1 : Real.sqrt (2 * β) ^ 2 = 2 * β := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt (1 / β) ^ 2 = 1 / β := Real.sq_sqrt (by positivity)
  have hβne : β ≠ 0 := hβ.ne'
  refine hemi_family_wec hb0 hc ?_ ?_ ?_ ?_ ?_ ?_
  · rw [e1, e2]
    have : 1 / β * (2 * β) = 2 := by field_simp
    linarith
  all_goals simp only [e1, e2]
  · have key : 0 ≤ 5 * α / β ^ 2 := by positivity
    convert key using 1
    field_simp
    ring
  · have key : 0 ≤ (β - 2 * α) / β ^ 2 := div_nonneg (by linarith) (by positivity)
    convert key using 1
    field_simp
    ring
  · have key : 0 ≤ 3 * (β + 3 * α) / (4 * β ^ 2) := by positivity
    convert key using 1
    field_simp
    ring
  · have key : 0 ≤ 3 * (β - 2 * α) / (2 * β ^ 2) :=
      div_nonneg (mul_nonneg (by norm_num) (by linarith)) (by positivity)
    convert key using 1
    field_simp
    ring
  · have key : (0 : ℝ) ≤ 0 := le_refl 0
    convert key using 1
    field_simp
    ring

/-- Weak-energy law, `α < 0`, `β > 6|α|` (closed bounce with `c² = 2/(3β + 6α)`,
`1/a₀² = (3β − 2α)/(2(β + α)(3β + 6α))`). -/
lemma clause_HW2 (α β : ℝ) (hα : α < 0) (h6 : -6 * α < β) : ¬ MC (T_anomW α β) A_true := by
  have hD1 : 0 < β + α := by linarith
  have hD2 : 0 < β + 2 * α := by linarith
  have hD1n : β + α ≠ 0 := hD1.ne'
  have hD2n : β + 2 * α ≠ 0 := hD2.ne'
  have h6' : 0 < β + 6 * α := by linarith
  have hN : 0 < 3 * β - 2 * α := by linarith
  set kk := (3 * β - 2 * α) / (2 * (β + α) * (3 * (β + 2 * α))) with hkk
  set cc := 2 / (3 * (β + 2 * α)) with hcc
  have hk0 : 0 < kk := by positivity
  have hc0 : 0 < cc := by positivity
  have hCK : cc - kk = (β + 6 * α) / (2 * (β + α) * (3 * (β + 2 * α))) := by
    rw [hkk, hcc]; field_simp; ring
  have hCKpos : 0 < cc - kk := by rw [hCK]; positivity
  have E0 : 2 * kk * (α + β) + 4 * α * cc - 1 = 0 := by
    rw [hkk, hcc]; field_simp; ring
  have E1 : 2 * cc * (β - α) - 1 = (β - 10 * α) / (3 * (β + 2 * α)) := by
    rw [hcc]; field_simp; ring
  have P0 : 3 * (kk - kk ^ 2 * (α + β) + α * cc ^ 2)
      = 3 * (9 * β - 2 * α) * (β + 6 * α) / (4 * (β + α) * (3 * (β + 2 * α)) ^ 2) := by
    rw [hkk, hcc]; field_simp; ring
  have P1 : 3 * (kk + cc - 2 * kk * cc * (β - α) - 2 * α * cc ^ 2)
      = 3 * (9 * β - 2 * α) * (β + 6 * α) / (2 * (β + α) * (3 * (β + 2 * α)) ^ 2) := by
    rw [hkk, hcc]; field_simp; ring
  have P2 : 3 * cc * (1 - β * cc) = 6 * (β + 6 * α) / (3 * (β + 2 * α)) ^ 2 := by
    rw [hcc]; field_simp; ring
  have h9 : 0 < 9 * β - 2 * α := by linarith
  have h10 : 0 < β - 10 * α := by linarith
  have hb0 : 0 < Real.sqrt (1 / kk) := Real.sqrt_pos.mpr (by positivity)
  have hc : 0 < Real.sqrt cc := Real.sqrt_pos.mpr hc0
  have e1 : Real.sqrt (1 / kk) ^ 2 = 1 / kk := Real.sq_sqrt (by positivity)
  have e2 : Real.sqrt cc ^ 2 = cc := Real.sq_sqrt hc0.le
  have e3 : 1 / (1 / kk) = kk := by field_simp
  refine hemi_family_wec hb0 hc ?_ ?_ ?_ ?_ ?_ ?_
  · rw [e1, e2]
    have e : cc * (1 / kk) = cc / kk := by ring
    rw [e, lt_div_iff₀ hk0]
    linarith
  all_goals simp only [e1, e2, e3]
  · rw [E0]; simp
  · rw [E1]
    exact mul_nonneg (by linarith) (by positivity)
  · rw [P0]; positivity
  · rw [P1]; positivity
  · rw [P2]; positivity

/-- `T_anom 0 0 g ⊆ T_clNEC g`, hence `MC[T_anom 0 0, A_true]`. -/
lemma MC_anom_zero : MC (T_anom 0 0) A_true := by
  intro g S Γ hg hS hE hA hgeo hnull hach hint
  obtain ⟨_, _, Scl, hScl, hEq⟩ := hS
  have hSS : S = Scl := by
    funext x i j
    rw [hEq x i j]
    simp [TQ]
  rw [hSS] at hE hint ⊢
  exact MC_clNEC g Scl Γ hg hScl hE hA hgeo hnull hach hint

lemma anomW_subset (α β : ℝ) (g : Metric) : T_anomW α β g ⊆ T_anom α β g := by
  rintro S ⟨hc, hS, Scl, ⟨hScl, hW⟩, hEq⟩
  exact ⟨hc, hS, Scl, ⟨hScl, fun x v hv => hW x v hv.le⟩, hEq⟩

lemma MC_anomW_zero : MC (T_anomW 0 0) A_true := by
  intro g S Γ hg hS hE hA hgeo hnull hach hint
  exact MC_anom_zero g S Γ hg (anomW_subset 0 0 g hS) hE hA hgeo hnull hach hint

/-! ## FEFF2: the closed-form witness, polynomial layer -/

lemma contDiff_Th (c : ℝ) : ContDiff ℝ ∞ (Th c) :=
  (Real.contDiff_sinh.comp (contDiff_const.mul contDiff_id)).div (contDiff_cosh_mul c)
    (fun t => (Real.cosh_pos _).ne')

/-- Chain rule for a polynomial in `T = tanh(ct)`. -/
lemma hasDerivAt_evalTh (p : Polynomial ℝ) (c t : ℝ) :
    HasDerivAt (fun s => p.eval (Th c s))
      ((Polynomial.derivative p).eval (Th c t) * (c * (1 - Th c t ^ 2))) t :=
  HasDerivAt.comp (h₂ := fun x => p.eval x) (h := Th c) t (p.hasDerivAt (Th c t))
    (hasDerivAt_Th c t)

/-- Numerator of the derivative of `n(T)/Q(T)^(k+1)` (up to the factor `c`). -/
def dnum (n Q : Polynomial ℝ) (k : ℕ) : Polynomial ℝ :=
  (1 - Polynomial.X ^ 2) * (Polynomial.derivative n * Q
    - ((k : Polynomial ℝ) + 1) * n * Polynomial.derivative Q)

/-- `d/dt [n(T)/Q(T)^(k+1)] = c dnum(T) / Q(T)^(k+2)`, `T = tanh(ct)`. -/
lemma hasDerivAt_ratTh (n Q : Polynomial ℝ) (k : ℕ) (c t : ℝ) (hQ : Q.eval (Th c t) ≠ 0) :
    HasDerivAt (fun s => n.eval (Th c s) / Q.eval (Th c s) ^ (k + 1))
      (c * (dnum n Q k).eval (Th c t) / Q.eval (Th c t) ^ (k + 2)) t := by
  have hn := hasDerivAt_evalTh n c t
  have hq := hasDerivAt_evalTh Q c t
  have h := hn.div (hq.pow (k + 1)) (pow_ne_zero _ hQ)
  refine h.congr_deriv ?_
  simp only [dnum, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast,
    Pi.pow_apply, Nat.add_sub_cancel]
  rw [div_eq_div_iff (pow_ne_zero _ (pow_ne_zero _ hQ)) (pow_ne_zero _ hQ)]
  push_cast
  ring


lemma poly_bound (p : Polynomial ℝ) : ∃ M, ∀ T, |T| ≤ 1 → |p.eval T| ≤ M := by
  obtain ⟨M, hM⟩ := (isCompact_Icc (a := (-1 : ℝ)) (b := 1)).exists_bound_of_continuousOn
    (f := fun x => p.eval x) p.continuous.continuousOn
  exact ⟨M, fun T hT => by
    have := hM T ⟨(abs_le.1 hT).1, (abs_le.1 hT).2⟩
    rwa [Real.norm_eq_abs] at this⟩


section
variable {c : ℝ} (hc : 0 < c)
include hc
lemma tendsto_sinh_mul : Tendsto (fun t => Real.sinh (c * t)) atTop atTop :=
  tendsto_atTop_mono' atTop ((eventually_ge_atTop 0).mono fun t ht =>
    Real.self_le_sinh_iff.2 (mul_nonneg hc.le ht)) (tendsto_id.const_mul_atTop hc)

lemma tendsto_cosh_mul : Tendsto (fun t => Real.cosh (c * t)) atTop atTop :=
  tendsto_atTop_mono (fun t => (Real.sinh_lt_cosh _).le) (tendsto_sinh_mul hc)

lemma tendsto_cosh_mul_atBot : Tendsto (fun t => Real.cosh (c * t)) atBot atTop := by
  have h := (tendsto_cosh_mul hc).comp tendsto_neg_atBot_atTop
  refine h.congr fun t => ?_
  simp [mul_neg, Real.cosh_neg]
end


end MasterConjecture
