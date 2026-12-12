import Mathlib

open Set Filter Topology

namespace AnomStabilityW

/-! Spatially flat FRW metric `g = diag(-1, a², a², a²)`, units `8πG = 1`, `H = ȧ/a`,
`T^Q = -(α/6)·⁽¹⁾H - β·⁽³⁾H`. Definitions `Feff`, `Ncl`, `ShearEq` are those of project
`anom-stability`. Witness `W`: `a = cosh(ht)`, `H = h·tanh(ht)`, `α = 3/(5h²)`, `β = 2α`. -/

/-- Coefficient of `g̈` in the tensor-mode equation of the local model: `1 - 2βH² - (α/3)R`. -/
noncomputable def Feff (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - 2 * β * H t ^ 2 - 2 * α * (deriv H t + 2 * H t ^ 2)

/-- `ρ + p` of the classical source `S_cl := Ein - T^Q` on flat FRW (NEC iff `0 ≤ Ncl`). -/
noncomputable def Ncl (α β : ℝ) (H : ℝ → ℝ) (t : ℝ) : ℝ :=
  -2 * deriv H t * (1 - 2 * β * H t ^ 2)
    + α * (12 * deriv H t ^ 2 + 6 * H t * deriv (deriv H) t + 2 * deriv (deriv (deriv H)) t)

/-- Homogeneous shear mode of the local model: `d/dt (a³ · Feff · ġ) = 0` on `I`. -/
def ShearEq (α β : ℝ) (a H g : ℝ → ℝ) (I : Set ℝ) : Prop :=
  ∀ t ∈ I, HasDerivAt (fun s => a s ^ 3 * Feff α β H s * deriv g s) 0 t

noncomputable def aW (h : ℝ) (t : ℝ) : ℝ := Real.cosh (h * t)
noncomputable def HW (h : ℝ) (t : ℝ) : ℝ := h * Real.tanh (h * t)
noncomputable def αW (h : ℝ) : ℝ := 3 / (5 * h ^ 2)


theorem hasDerivAt_tanh_mul (h t : ℝ) :
    HasDerivAt (fun s => Real.tanh (h * s)) (h * (1 - Real.tanh (h * t) ^ 2)) t := by
  have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
  have h1 : HasDerivAt (fun s => h * s) h t := by simpa using (hasDerivAt_id t).const_mul h
  have hs : HasDerivAt (fun s => Real.sinh (h * s)) (Real.cosh (h * t) * h) t :=
    (Real.hasDerivAt_sinh _).comp t h1
  have hcs : HasDerivAt (fun s => Real.cosh (h * s)) (Real.sinh (h * t) * h) t :=
    (Real.hasDerivAt_cosh _).comp t h1
  have hq := hs.div hcs hc
  have e : (fun s => Real.tanh (h * s)) = fun s => Real.sinh (h * s) / Real.cosh (h * s) := by
    funext s; exact Real.tanh_eq_sinh_div_cosh _
  rw [e]
  convert hq using 1
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp

theorem deriv_HW (h : ℝ) : deriv (HW h) = fun t => h ^ 2 * (1 - Real.tanh (h * t) ^ 2) := by
  funext t
  have := (hasDerivAt_tanh_mul h t).const_mul h
  have h2 : HasDerivAt (HW h) (h ^ 2 * (1 - Real.tanh (h * t) ^ 2)) t := by
    have e : HW h = fun y => h * Real.tanh (h * y) := rfl
    rw [e]
    convert this using 1; ring
  exact h2.deriv

theorem deriv2_HW (h : ℝ) : deriv (deriv (HW h)) = fun t =>
    -2 * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2) := by
  rw [deriv_HW]
  funext t
  have hT := hasDerivAt_tanh_mul h t
  have := (((hT.pow 2).const_sub 1).const_mul (h ^ 2))
  have h2 : HasDerivAt (fun t => h ^ 2 * (1 - Real.tanh (h * t) ^ 2))
      (-2 * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2)) t := by
    convert this using 1; ring
  exact h2.deriv

theorem deriv3_HW (h : ℝ) : deriv (deriv (deriv (HW h))) = fun t =>
    -2 * h ^ 4 * (1 - Real.tanh (h * t) ^ 2) * (1 - 3 * Real.tanh (h * t) ^ 2) := by
  rw [deriv2_HW]
  funext t
  have hT := hasDerivAt_tanh_mul h t
  have := ((hT.mul ((hT.pow 2).const_sub 1)).const_mul (-2 * h ^ 3))
  have h2 : HasDerivAt (fun t => -2 * h ^ 3 * Real.tanh (h * t) * (1 - Real.tanh (h * t) ^ 2))
      (-2 * h ^ 4 * (1 - Real.tanh (h * t) ^ 2) * (1 - 3 * Real.tanh (h * t) ^ 2)) t := by
    convert this using 1
    · funext s; simp only [Pi.mul_apply, Pi.pow_apply]; ring
    · simp only [Pi.pow_apply]; ring
  exact h2.deriv

theorem one_sub_tanh_sq (x : ℝ) : 1 - Real.tanh x ^ 2 = 1 / Real.cosh x ^ 2 := by
  have hc : Real.cosh x ≠ 0 := (Real.cosh_pos _).ne'
  rw [Real.tanh_eq_sinh_div_cosh]
  field_simp
  have := Real.cosh_sq x
  linarith

theorem αW_sq {h : ℝ} (hh : 0 < h) : αW h * h ^ 2 = 3 / 5 := by
  unfold αW; field_simp

theorem Feff_W {h : ℝ} (hh : 0 < h) (t : ℝ) :
    Feff (αW h) (2 * αW h) (HW h) t = -(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2 := by
  have e := αW_sq hh
  unfold Feff
  rw [deriv_HW]
  simp only [HW]
  linear_combination (-2 - 6 * Real.tanh (h * t) ^ 2) * e

theorem anom_stability_w :
    ∀ h : ℝ, 0 < h →
      -- background: Hubble function, wrong-sign Feff with no zero, NEC source, Ḣ > 0 (so R_kk < 0)
      (∀ t : ℝ, HasDerivAt (aW h) (HW h t * aW h t) t ∧ 0 < aW h t ∧
        Feff (αW h) (2 * αW h) (HW h) t = -(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2 ∧
        Ncl (αW h) (2 * αW h) (HW h) t
          = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) * (14 / 5 - 12 / 5 * Real.tanh (h * t) ^ 2) ∧
        0 < Ncl (αW h) (2 * αW h) (HW h) t ∧ 0 < deriv (HW h) t) ∧
      -- every solution of the shear equation on all of ℝ has bounded shear
      (∀ g : ℝ → ℝ, ShearEq (αW h) (2 * αW h) (aW h) (HW h) g univ →
        ∃ C : ℝ, ∀ t : ℝ, |deriv g t| ≤ C) := by
  intro h hh
  have e := αW_sq hh
  refine ⟨fun t => ?_, fun g hS => ?_⟩
  · have hpos : 0 < 1 - Real.tanh (h * t) ^ 2 := by
      rw [one_sub_tanh_sq]; have := Real.cosh_pos (h * t); positivity
    have hN : Ncl (αW h) (2 * αW h) (HW h) t
        = h ^ 2 * (1 - Real.tanh (h * t) ^ 2) * (14 / 5 - 12 / 5 * Real.tanh (h * t) ^ 2) := by
      unfold Ncl
      rw [deriv3_HW, deriv2_HW, deriv_HW]
      simp only [HW]
      linear_combination (h ^ 2 * (1 - Real.tanh (h * t) ^ 2) * (8 - 4 * Real.tanh (h * t) ^ 2)) * e
    refine ⟨?_, Real.cosh_pos _, Feff_W hh t, hN, ?_, ?_⟩
    · have h1 : HasDerivAt (fun s => h * s) h t := by simpa using (hasDerivAt_id t).const_mul h
      have hcs : HasDerivAt (fun s => Real.cosh (h * s)) (Real.sinh (h * t) * h) t :=
        (Real.hasDerivAt_cosh _).comp t h1
      have e2 : HW h t * aW h t = Real.sinh (h * t) * h := by
        have hc : Real.cosh (h * t) ≠ 0 := (Real.cosh_pos _).ne'
        simp only [HW, aW]
        rw [Real.tanh_eq_sinh_div_cosh]
        field_simp
      rw [e2]
      exact hcs
    · rw [hN]
      exact mul_pos (mul_pos (pow_pos hh 2) hpos) (by linarith)
    · rw [deriv_HW]
      exact mul_pos (pow_pos hh 2) hpos
  · set φ : ℝ → ℝ := fun s => aW h s ^ 3 * Feff (αW h) (2 * αW h) (HW h) s * deriv g s with hφ
    have hconst : ∀ t, φ t = φ 0 := fun t =>
      is_const_of_deriv_eq_zero (fun x => (hS x (mem_univ x)).differentiableAt)
        (fun x => (hS x (mem_univ x)).deriv) t 0
    refine ⟨5 * |φ 0|, fun t => ?_⟩
    have h1 : (1 : ℝ) ≤ aW h t ^ 3 := one_le_pow₀ (Real.one_le_cosh _)
    have hF := Feff_W hh t
    have h2 : |φ t| = aW h t ^ 3 * (1 / 5 + 18 / 5 * Real.tanh (h * t) ^ 2) * |deriv g t| := by
      simp only [hφ, hF]
      rw [abs_mul, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < aW h t ^ 3)]
      have : |(-(1 / 5) - 18 / 5 * Real.tanh (h * t) ^ 2 : ℝ)| = 1 / 5 + 18 / 5 * Real.tanh (h * t) ^ 2 := by
        rw [abs_of_neg (by nlinarith [sq_nonneg (Real.tanh (h * t))])]; ring
      rw [this]
    rw [hconst t] at h2
    have h3 : (0 : ℝ) ≤ |deriv g t| := abs_nonneg _
    have h4 : (0 : ℝ) ≤ Real.tanh (h * t) ^ 2 := sq_nonneg _
    nlinarith [mul_nonneg (sub_nonneg.2 h1) h3, mul_nonneg (mul_nonneg (by positivity : (0:ℝ) ≤ aW h t ^ 3) h4) h3]

end AnomStabilityW
