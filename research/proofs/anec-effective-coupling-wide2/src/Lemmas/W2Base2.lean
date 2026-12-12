import Mathlib
import Lemmas.W2Base1

open Real MeasureTheory
open scoped ContDiff
open Filter
open scoped Topology

noncomputable section
namespace MasterConjecture

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma deriv_gS (t : ℝ) (i j : Fin 4) :
    deriv (fun s => gS b s i j) t = if i = j ∧ i ≠ 1 then
      (if i = 0 then -(2 * b t ^ 2 * hub b t) else 2 * b t ^ 2 * hub b t) else 0 := by
  have h2 : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
    ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
  have h3 : HasDerivAt (fun s => -(b s ^ 2)) (-(2 * b t ^ 2 * hub b t)) t := h2.neg
  fin_cases i <;> fin_cases j <;> simp [gS, h2.deriv, h3.deriv]

/-- Christoffel symbols of the static metric as functions of `x¹`. -/
def GamS (b : ℝ → ℝ) (s : ℝ) (i j k : Fin 4) : ℝ :=
  if i = 1 then
    (if j = k ∧ j ≠ 1 then (if j = 0 then b s ^ 2 * hub b s else -(b s ^ 2 * hub b s)) else 0)
  else (if (j = 1 ∧ k = i) ∨ (k = 1 ∧ j = i) then hub b s else 0)

lemma gam_stat (i j k : Fin 4) :
    (fun y => Gam (stat b) y i j k) = lift1 (fun s => GamS b s i j k) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [Gam, stat_eq, pd_lift1, stat_inv b hpos, lift1]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, deriv_gS hb hpos, GamS] <;>
    (try field_simp) <;> (try ring)

lemma gam_stat_apply (y : Pt) (i j k : Fin 4) : Gam (stat b) y i j k = GamS b (y 1) i j k :=
  congrFun (gam_stat hb hpos i j k) y

def dGamS (b : ℝ → ℝ) (s : ℝ) (i j k : Fin 4) : ℝ :=
  if i = 1 then
    (if j = k ∧ j ≠ 1 then
      (if j = 0 then b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s)
       else -(b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s))) else 0)
  else (if (j = 1 ∧ k = i) ∨ (k = 1 ∧ j = i) then deriv (hub b) s else 0)

lemma deriv_GamS (i j k : Fin 4) :
    deriv (fun s => GamS b s i j k) = fun t => dGamS b t i j k := by
  funext t
  have h1 : HasDerivAt (fun s => b s ^ 2 * hub b s)
      (b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t)) t :=
    (((hasDerivAt_a hb hpos t).pow 2).mul (hasDerivAt_hub hb hpos t)).congr_deriv
      (by simp only [Pi.pow_apply]; ring)
  have h1n : HasDerivAt (fun s => -(b s ^ 2 * hub b s))
      (-(b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t))) t := h1.neg
  have h2 : deriv (fun s => hub b s) t = deriv (hub b) t := rfl
  have h3 : deriv (fun _ : ℝ => (0 : ℝ)) t = 0 := deriv_const t 0
  unfold GamS dGamS
  split_ifs
  · exact h1.deriv
  · exact h1n.deriv
  · exact h3
  · exact h2
  · exact h3

def RicS (b : ℝ → ℝ) (s : ℝ) (i j : Fin 4) : ℝ :=
  if i = j then
    (if i = 0 then (3 * hub b s ^ 2 + deriv (hub b) s) * b s ^ 2
     else if i = 1 then -3 * (hub b s ^ 2 + deriv (hub b) s)
     else -(3 * hub b s ^ 2 + deriv (hub b) s) * b s ^ 2)
  else 0

lemma ric_stat (y : Pt) (i j : Fin 4) : Ric (stat b) y i j = RicS b (y 1) i j := by
  simp only [Ric, Riem, gam_stat hb hpos, pd_lift1, deriv_GamS hb hpos]
  simp only [gam_stat_apply hb hpos, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, GamS, dGamS, RicS] <;> ring

def scalS (b : ℝ → ℝ) (s : ℝ) : ℝ := -6 * (deriv (hub b) s + 2 * hub b s ^ 2)

lemma scal_stat : scal (stat b) = lift1 (scalS b) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp [scal, ric_stat hb hpos, stat_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicS,
    lift1, scalS]
  field_simp
  ring

lemma ein_stat (y : Pt) (i j : Fin 4) :
    Ein (stat b) y i j = if i = j then
      (if i = 0 then -(3 * hub b (y 1) ^ 2 + 2 * deriv (hub b) (y 1)) * b (y 1) ^ 2
       else if i = 1 then 3 * hub b (y 1) ^ 2
       else (3 * hub b (y 1) ^ 2 + 2 * deriv (hub b) (y 1)) * b (y 1) ^ 2)
    else 0 := by
  simp only [Ein, ric_stat hb hpos, scal_stat hb hpos, stat_apply, lift1, scalS]
  fin_cases i <;> fin_cases j <;> simp [RicS, gS] <;> ring

def dscalS (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (hub b)) s + 4 * hub b s * deriv (hub b) s)

def ddscalS (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (deriv (hub b))) s + 4 * deriv (hub b) s ^ 2
    + 4 * hub b s * deriv (deriv (hub b)) s)

lemma deriv_scalS : deriv (scalS b) = dscalS b := by
  funext t
  have h : HasDerivAt (fun t => -6 * (deriv (hub b) t + 2 * hub b t ^ 2)) (dscalS b t) t :=
    (((hasDerivAt_hub1 hb hpos t).add (((hasDerivAt_hub hb hpos t).pow 2).const_mul 2)).const_mul
      (-6)).congr_deriv (by simp only [dscalS]; ring)
  exact h.deriv

lemma deriv_dscalS : deriv (dscalS b) = ddscalS b := by
  funext t
  have h : HasDerivAt (fun t => -6 * (deriv (deriv (hub b)) t + 4 * hub b t * deriv (hub b) t))
      (ddscalS b t) t :=
    (((hasDerivAt_hub2 hb hpos t).add ((((hasDerivAt_hub hb hpos t).const_mul 4).mul
      (hasDerivAt_hub1 hb hpos t)))).const_mul (-6)).congr_deriv (by simp only [ddscalS]; ring)
  exact h.deriv

lemma hess_scalS (y : Pt) (i j : Fin 4) :
    hess (stat b) (lift1 (scalS b)) y i j =
      (if i = 1 ∧ j = 1 then ddscalS b (y 1) else 0) - GamS b (y 1) 1 i j * dscalS b (y 1) := by
  simp only [hess, pd_lift1, gam_stat_apply hb hpos, deriv_scalS hb hpos]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, lift1, deriv_dscalS hb hpos]

lemma box_scalS (y : Pt) :
    box (stat b) (lift1 (scalS b)) y = ddscalS b (y 1) + 3 * hub b (y 1) * dscalS b (y 1) := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp [box, hess_scalS hb hpos, stat_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, GamS]
  field_simp
  ring

lemma H1_stat (y : Pt) (i j : Fin 4) :
    H1 (stat b) y i j = if i = j then
      (if i = 0 then
        -6 * (18 * hub b (y 1) ^ 2 * deriv (hub b) (y 1)
          + 12 * hub b (y 1) * deriv (deriv (hub b)) (y 1) + 9 * deriv (hub b) (y 1) ^ 2
          + 2 * deriv (deriv (deriv (hub b))) (y 1)) * b (y 1) ^ 2
       else if i = 1 then
        18 * (6 * hub b (y 1) ^ 2 * deriv (hub b) (y 1)
          + 2 * hub b (y 1) * deriv (deriv (hub b)) (y 1) - deriv (hub b) (y 1) ^ 2)
       else 6 * (18 * hub b (y 1) ^ 2 * deriv (hub b) (y 1)
          + 12 * hub b (y 1) * deriv (deriv (hub b)) (y 1) + 9 * deriv (hub b) (y 1) ^ 2
          + 2 * deriv (deriv (deriv (hub b))) (y 1)) * b (y 1) ^ 2)
    else 0 := by
  simp only [H1, scal_stat hb hpos, hess_scalS hb hpos, box_scalS hb hpos, ric_stat hb hpos,
    stat_apply, lift1]
  fin_cases i <;> fin_cases j <;> simp [GamS, gS, RicS, scalS, dscalS, ddscalS] <;> ring

lemma ricSq_stat (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (stat b y)⁻¹ c e * (stat b y)⁻¹ d f * Ric (stat b) y c d
        * Ric (stat b) y e f)
      = 36 * hub b (y 1) ^ 4 + 36 * hub b (y 1) ^ 2 * deriv (hub b) (y 1)
        + 12 * deriv (hub b) (y 1) ^ 2 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp [ric_stat hb hpos, stat_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicS]
  field_simp
  ring

lemma H3_stat (y : Pt) (i j : Fin 4) :
    H3 (stat b) y i j = if i = j then
      (if i = 0 then
        -(hub b (y 1) ^ 2 * (3 * hub b (y 1) ^ 2 + 4 * deriv (hub b) (y 1))) * b (y 1) ^ 2
       else if i = 1 then 3 * hub b (y 1) ^ 4
       else hub b (y 1) ^ 2 * (3 * hub b (y 1) ^ 2 + 4 * deriv (hub b) (y 1)) * b (y 1) ^ 2)
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [H3, ricSq_stat hb hpos]
  simp only [ric_stat hb hpos, scal_stat hb hpos, stat_apply, stat_inv b hpos, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gS, RicS, scalS] <;>
    (try field_simp) <;> ring

lemma TQ_stat (α β : ℝ) (y : Pt) (i j : Fin 4) :
    TQ α β (stat b) y i j = if i = j then
      (if i = 0 then
        -(pQ α β (hub b (y 1)) (deriv (hub b) (y 1)) (deriv (deriv (hub b)) (y 1))
          (deriv (deriv (deriv (hub b))) (y 1))) * b (y 1) ^ 2
       else if i = 1 then
        -(rhoQ α β (hub b (y 1)) (deriv (hub b) (y 1)) (deriv (deriv (hub b)) (y 1)))
       else pQ α β (hub b (y 1)) (deriv (hub b) (y 1)) (deriv (deriv (hub b)) (y 1))
          (deriv (deriv (deriv (hub b))) (y 1)) * b (y 1) ^ 2)
    else 0 := by
  simp only [TQ, H1_stat hb hpos, H3_stat hb hpos, rhoQ, pQ]
  split_ifs <;> ring

end

/-! ### E. Static metric: spacetime, conservation, null rays, achronality -/

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma isSpacetime_stat : IsSpacetime (stat b) where
  smooth := fun i j => by
    rw [stat_eq]
    apply contDiff_lift1
    unfold gS
    by_cases hij : i = j
    · by_cases hi : i = 0
      · simp only [hij.symm, hi, ite_true]; exact (hb.pow 2).neg
      · by_cases hi1 : i = 1
        · simp only [hij.symm, hi1, ite_true]
          exact contDiff_const
        · simp only [hij.symm, hi, hi1, ite_true, ite_false]; exact hb.pow 2
    · simp only [hij, ite_false]; exact contDiff_const
  lorentz := fun x => ⟨Matrix.diagonal ![(b (x 1))⁻¹, 1, (b (x 1))⁻¹, (b (x 1))⁻¹], by
    have h : b (x 1) ≠ 0 := (hpos _).ne'
    rw [Matrix.diagonal_transpose, stat, Matrix.diagonal_mul_diagonal,
      Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp <;> field_simp⟩
  time := fun x => by
    rw [stat_inv b hpos]
    have := hpos (x 1)
    simp
    positivity

lemma divS_diagT (p0 p1 p2 : ℝ → ℝ) (x : Pt) (c : Fin 4) :
    divS (stat b) (diagT p0 p1 p2) x c =
      if c = 1 then deriv p1 (x 1) + 3 * hub b (x 1) * p1 (x 1)
        + hub b (x 1) * (p0 (x 1) - 2 * p2 (x 1)) / b (x 1) ^ 2
      else 0 := by
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  simp only [divS, diagT_eq, pd_lift1, gam_stat_apply hb hpos, stat_inv b hpos, lift1]
  fin_cases c <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, GamS, diagT] <;> field_simp <;> ring

lemma isStressTensor_diagT {p0 p1 p2 : ℝ → ℝ} (h0 : ContDiff ℝ ∞ p0) (h1 : ContDiff ℝ ∞ p1)
    (h2 : ContDiff ℝ ∞ p2)
    (hc : ∀ t, deriv p1 t + 3 * hub b t * p1 t + hub b t * (p0 t - 2 * p2 t) / b t ^ 2 = 0) :
    IsStressTensor (stat b) (diagT p0 p1 p2) where
  smooth := fun i j => by
    rw [diagT_eq]
    apply contDiff_lift1
    by_cases hij : i = j
    · by_cases hi : i = 0
      · simp only [hij.symm, hi, ite_true]; exact h0
      · by_cases hi1 : i = 1
        · simp only [hij.symm, hi1, ite_true]
          exact h1
        · simp only [hij.symm, hi, hi1, ite_true, ite_false]; exact h2
    · simp only [hij, ite_false]; exact contDiff_const
  symm := fun x i j => by
    unfold diagT
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij]
  conserved := fun x c => by
    rw [divS_diagT hb hpos, hc]
    simp

lemma ein_stat_eq_diag : Ein (stat b) =
    diagT (fun s => -(3 * hub b s ^ 2 + 2 * deriv (hub b) s) * b s ^ 2)
      (fun s => 3 * hub b s ^ 2)
      (fun s => (3 * hub b s ^ 2 + 2 * deriv (hub b) s) * b s ^ 2) := by
  funext y i j
  rw [ein_stat hb hpos]
  rfl

lemma isStressTensor_ein_stat : IsStressTensor (stat b) (Ein (stat b)) := by
  rw [ein_stat_eq_diag hb hpos]
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  refine isStressTensor_diagT hb hpos (by fun_prop) (by fun_prop) (by fun_prop) ?_
  intro t
  have hne : b t ≠ 0 := (hpos t).ne'
  have h : HasDerivAt (fun t => 3 * hub b t ^ 2) (6 * hub b t * deriv (hub b) t) t :=
    (((hasDerivAt_hub hb hpos t).pow 2).const_mul 3).congr_deriv (by ring)
  rw [h.deriv]
  field_simp
  ring

/-- Static metric: conformally flat, `g = b² φ^* η` with `φ = (x⁰, ∫ dx¹/b, x², x³)`. -/
lemma confFlat_stat : ConfFlat (stat b) := by
  have hc : Continuous (fun s => 1 / b s) :=
    continuous_const.div hb.continuous (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / b s) (1 / b t) t :=
    fun t => (hc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hηs : ContDiff ℝ ∞ (fun t => ∫ s in (0:ℝ)..t, 1 / b s) := by
    refine contDiff_infty_iff_deriv.2 ⟨fun t => (hη t).differentiableAt, ?_⟩
    rw [show deriv (fun t => ∫ s in (0:ℝ)..t, 1 / b s) = fun t => 1 / b t from
      funext fun t => (hη t).deriv]
    exact contDiff_const.div hb (fun t => (hpos t).ne')
  refine ⟨lift1 b, fun x => ![x 0, ∫ s in (0:ℝ)..(x 1), 1 / b s, x 2, x 3], fun x => hpos _,
    contDiff_lift1 hb, ?_, ?_⟩
  · intro c
    fin_cases c
    · exact contDiff_coord 0
    · exact contDiff_lift1 hηs
    · exact contDiff_coord 2
    · exact contDiff_coord 3
  · intro x i j
    have hne : b (x 1) ≠ 0 := (hpos _).ne'
    have p0 : ∀ μ : Fin 4, pd μ (fun y : Pt => ∫ s in (0:ℝ)..(y 1), 1 / b s) x =
        if μ = 1 then 1 / b (x 1) else 0 := fun μ => by
      rw [pd_space1 (fun t => ∫ s in (0:ℝ)..t, 1 / b s) μ x, (hη (x 1)).deriv]
    simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, p0, pd_coord, stat_apply, lift1]
    fin_cases i <;> fin_cases j <;> simp [gS, Matrix.diagonal_apply, pd_coord, p0] <;> field_simp

/-- Components of the null field `k = (1/b², 1/b, 0, 0)` as functions of `x¹`. -/
def kFS (b : ℝ → ℝ) (s : ℝ) : Fin 4 → ℝ := ![1 / b s ^ 2, 1 / b s, 0, 0]

def dkFS (b : ℝ → ℝ) (s : ℝ) : Fin 4 → ℝ := ![-2 * hub b s / b s ^ 2, -(hub b s) / b s, 0, 0]

lemma hasDerivAt_kFS (t : ℝ) (i : Fin 4) : HasDerivAt (fun s => kFS b s i) (dkFS b t i) t := by
  have h : b t ≠ 0 := (hpos t).ne'
  have h0 : HasDerivAt (fun s => 1 / b s) (-(hub b t) / b t) t := by
    have := (hasDerivAt_a hb hpos t).inv h
    simp only [one_div]
    refine this.congr_deriv ?_
    field_simp
  have h1 : HasDerivAt (fun s => 1 / b s ^ 2) (-2 * hub b t / b t ^ 2) t := by
    have hp : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
      ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
    have := hp.inv (pow_ne_zero 2 h)
    simp only [one_div]
    refine this.congr_deriv ?_
    field_simp
  fin_cases i
  · exact h1
  · exact h0
  · exact hasDerivAt_const t 0
  · exact hasDerivAt_const t 0

variable {τ ξ : ℝ → ℝ} (hτ : ∀ l, HasDerivAt τ (1 / b (τ l)) l)
  (hξ : ∀ l, HasDerivAt ξ (1 / b (τ l) ^ 2) l)
include hτ hξ

omit hb hpos in
lemma vel_curveS (l : ℝ) : vel (fun l => ![ξ l, τ l, 0, 0]) l = kFS b (τ l) := by
  funext i
  fin_cases i
  · exact (hξ l).deriv
  · exact (hτ l).deriv
  · exact deriv_const l 0
  · exact deriv_const l 0

lemma geodesic_curveS : IsCompleteGeodesic (stat b) (fun l => ![ξ l, τ l, 0, 0]) := by
  intro l i
  have hal : b (τ l) ≠ 0 := (hpos _).ne'
  refine ⟨?_, ?_⟩
  · fin_cases i
    · exact (hξ l).differentiableAt
    · exact (hτ l).differentiableAt
    · exact differentiableAt_const 0
    · exact differentiableAt_const 0
  · have e : (fun s => vel (fun l => ![ξ l, τ l, 0, 0]) s i) = fun s => kFS b (τ s) i := by
      funext s
      rw [vel_curveS hτ hξ]
    rw [e, vel_curveS hτ hξ]
    have key := (hasDerivAt_kFS hb hpos (τ l) i).comp l (hτ l)
    refine key.congr_deriv ?_
    simp only [gam_stat_apply hb hpos]
    fin_cases i <;> simp [Fin.sum_univ_four, kFS, GamS, dkFS] <;> field_simp <;> ring

omit hb in
lemma null_curveS : IsNull (stat b) (fun l => ![ξ l, τ l, 0, 0]) := by
  intro l
  have hal : b (τ l) ≠ 0 := (hpos _).ne'
  rw [vel_curveS hτ hξ]
  refine ⟨fun h0 => ?_, ?_⟩
  · have := congrFun h0 1
    simp [kFS, hal] at this
  · simp [stat_apply, gS, kFS, Fin.sum_univ_four]
    field_simp
    ring

lemma along_ein_curveS (l : ℝ) :
    along (Ein (stat b)) (fun l => ![ξ l, τ l, 0, 0]) l
      = -2 * deriv (hub b) (τ l) / b (τ l) ^ 2 := by
  have hal : b (τ l) ≠ 0 := (hpos _).ne'
  simp only [along, vel_curveS hτ hξ, ein_stat hb hpos]
  simp [Fin.sum_univ_four, kFS]
  field_simp
  ring

end

/-- Achronality of the rays `x⁰ = ζ(x¹)` of the static chart (`ζ' = 1/b`, `ζ` Lipschitz). -/
lemma achronal_stat {b ζ : ℝ → ℝ} {K : NNReal} (hpos : ∀ t, 0 < b t)
    (hζ : ∀ t, HasDerivAt ζ (1 / b t) t) (hL : LipschitzWith K ζ)
    {τ ξ : ℝ → ℝ} (hξ : ∀ l, ξ l = ζ (τ l)) :
    Achronal (stat b) (fun l => ![ξ l, τ l, 0, 0]) := by
  rintro c s₁ s₂ hlt ⟨hac, htl⟩ ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have hFac : AbsolutelyContinuousOnInterval (fun s => ζ (c s 1) - c s 0) s₁ s₂ :=
    (hL.comp_absolutelyContinuousOnInterval (hac 1)).sub (hac 0)
  have hneg : ∀ᵐ s : ℝ, s ∈ Set.Icc s₁ s₂ → deriv (fun s => ζ (c s 1) - c s 0) s < 0 := by
    filter_upwards [htl, (hac 0).ae_differentiableAt, (hac 1).ae_differentiableAt]
      with s hs d0 d1 hsI
    have hsU : s ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le hlt.le]; exact hsI
    obtain ⟨hv0, hm⟩ := hs hsI
    have D0 := (d0 hsU).hasDerivAt
    have D1 := (d1 hsU).hasDerivAt
    have D2 := (hζ (c s 1)).comp s D1
    have hF : HasDerivAt (fun s => ζ (c s 1) - c s 0)
        (1 / b (c s 1) * deriv (fun s => c s 1) s - deriv (fun s => c s 0) s) s :=
      D2.sub D0
    rw [hF.deriv]
    have hC : 0 < b (c s 1) := hpos _
    have e : (∑ i, ∑ j, stat b (c s) i j * vel c s i * vel c s j)
        = -(b (c s 1) ^ 2 * vel c s 0 ^ 2) + vel c s 1 ^ 2 + b (c s 1) ^ 2 *
          (vel c s 2 ^ 2 + vel c s 3 ^ 2) := by
      simp [stat_apply, gS, Fin.sum_univ_four]
      ring
    rw [e] at hm
    have hv0' : 0 < deriv (fun s => c s 0) s := hv0
    have hm' : -(b (c s 1) ^ 2 * deriv (fun s => c s 0) s ^ 2) + deriv (fun s => c s 1) s ^ 2
        + b (c s 1) ^ 2 * (vel c s 2 ^ 2 + vel c s 3 ^ 2) < 0 := hm
    have key : deriv (fun s => c s 1) s < b (c s 1) * deriv (fun s => c s 0) s := by
      by_contra hge
      have hge := not_lt.mp hge
      have h2 : (b (c s 1) * deriv (fun s => c s 0) s) ^ 2 ≤ deriv (fun s => c s 1) s ^ 2 :=
        pow_le_pow_left₀ (mul_nonneg hC.le hv0'.le) hge 2
      nlinarith [mul_nonneg (sq_nonneg (b (c s 1))) (sq_nonneg (vel c s 2)),
        mul_nonneg (sq_nonneg (b (c s 1))) (sq_nonneg (vel c s 3))]
    have key2 : deriv (fun s => c s 1) s / b (c s 1) < deriv (fun s => c s 0) s := by
      rw [div_lt_iff₀ hC]
      linarith
    have e2 : 1 / b (c s 1) * deriv (fun s => c s 1) s
        = deriv (fun s => c s 1) s / b (c s 1) := by ring
    rw [e2]
    linarith
  have hlt' := ac_lt hlt hFac hneg
  have z1 : ζ (c s₁ 1) - c s₁ 0 = 0 := by
    rw [← e₁]; simp [hξ]
  have z2 : ζ (c s₂ 1) - c s₂ 0 = 0 := by
    rw [← e₂]; simp [hξ]
  simp only [z1, z2, lt_self_iff_false] at hlt'

/-- A static chart with `b ≥ 1`, `K' > 0` and bounded `K = b'/b` whose Einstein tensor is
admitted by the matter law `T` refutes `MC[T, A_true]`. -/
lemma stat_counter {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (h1 : ∀ t, 1 ≤ b t) {C : ℝ}
    (hq0 : ∀ t, 0 < deriv (hub b) t) (hB : ∀ t, |hub b t| ≤ C) (T : MatterLaw)
    (hmem : Ein (stat b) ∈ T (stat b)) : ¬ MC T A_true := by
  have hpos : ∀ t, 0 < b t := fun t => lt_of_lt_of_le one_pos (h1 t)
  obtain ⟨τ, hτ, htop, hbot⟩ := exists_tau hb.continuous h1
  have hηc : Continuous (fun s => 1 / b s) :=
    continuous_const.div hb.continuous (fun t => (hpos t).ne')
  have hη : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, 1 / b s) (1 / b t) t :=
    fun t => (hηc.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hξ : ∀ l, HasDerivAt (fun l => ∫ s in (0:ℝ)..(τ l), 1 / b s) (1 / b (τ l) ^ 2) l :=
    fun l => ((hη (τ l)).comp l (hτ l)).congr_deriv (by
      have := (hpos (τ l)).ne'
      field_simp)
  have hLip : LipschitzWith 1 (fun t => ∫ s in (0:ℝ)..t, 1 / b s) := by
    refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hη t).differentiableAt) (fun t => ?_)
    rw [(hη t).deriv, ← NNReal.coe_le_coe, coe_nnnorm, Real.norm_eq_abs,
      abs_of_pos (by have := hpos t; positivity), NNReal.coe_one, div_le_one (hpos t)]
    exact h1 t
  have hach := achronal_stat (b := b) (ζ := fun t => ∫ s in (0:ℝ)..t, 1 / b s) (K := 1) hpos hη
    hLip (τ := τ) (ξ := fun l => ∫ s in (0:ℝ)..(τ l), 1 / b s) (fun l => rfl)
  have hal : along (Ein (stat b)) (fun l => ![(∫ s in (0:ℝ)..(τ l), 1 / b s), τ l, 0, 0])
      = fun l => -2 * deriv (hub b) (τ l) / b (τ l) ^ 2 :=
    funext fun l => along_ein_curveS hb hpos hτ hξ l
  obtain ⟨hint, hneg⟩ := anec_neg_of_profile hb.continuous h1
    ((contDiff_infty_iff_deriv.1 (hub_contDiff hb hpos)).2).continuous hq0
    (fun t => hasDerivAt_hub hb hpos t) hB hτ htop hbot
  intro hMC
  have := hMC (stat b) (Ein (stat b)) _ (isSpacetime_stat hb hpos) hmem (fun x i j => rfl) trivial
    (geodesic_curveS hb hpos hτ hξ) (null_curveS hpos hτ hξ) hach (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### F. The classical part on the static metric and the static witnesses -/

/-- Transverse pressure `σ` of the classical part `Ein − TQ` on the static metric
(`S_cl = diag(-σ b², π, σ b², σ b²)`; the energy density is `-σ`). -/
def sigS (α β : ℝ) (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  3 * hub b s ^ 2 + 2 * deriv (hub b) s
    - pQ α β (hub b s) (deriv (hub b) s) (deriv (deriv (hub b)) s)
        (deriv (deriv (deriv (hub b))) s)

/-- Pressure `π` along `x¹` of the classical part on the static metric. -/
def piS (α β : ℝ) (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  3 * hub b s ^ 2 + rhoQ α β (hub b s) (deriv (hub b) s) (deriv (deriv (hub b)) s)

def SclS (α β : ℝ) (b : ℝ → ℝ) : Stress :=
  fun x i j => Ein (stat b) x i j - TQ α β (stat b) x i j

lemma piS_sub (α β : ℝ) (b : ℝ → ℝ) (t : ℝ) :
    piS α β b t - sigS α β b t = Nfun (-α) (-β) b t := by
  simp only [piS, sigS, Nfun, rhoQ, pQ]
  ring

lemma wec_diagT {b σ pr : ℝ → ℝ} (h0 : ∀ t, σ t ≤ 0) (h1 : ∀ t, 0 ≤ pr t - σ t) :
    WEC (stat b) (diagT (fun s => -(σ s) * b s ^ 2) pr (fun s => σ s * b s ^ 2)) := by
  intro x v hv
  have e1 : (∑ i, ∑ j, stat b x i j * v i * v j)
      = -(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2 + b (x 1) ^ 2 * (v 2 ^ 2 + v 3 ^ 2) := by
    simp [stat_apply, gS, Fin.sum_univ_four]
    ring
  have e2 : (∑ i, ∑ j, diagT (fun s => -(σ s) * b s ^ 2) pr (fun s => σ s * b s ^ 2) x i j
        * v i * v j)
      = σ (x 1) * (-(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2 + b (x 1) ^ 2 * (v 2 ^ 2 + v 3 ^ 2))
        + (pr (x 1) - σ (x 1)) * v 1 ^ 2 := by
    simp [diagT, Fin.sum_univ_four]
    ring
  rw [e1] at hv
  rw [e2]
  exact add_nonneg (mul_nonneg_of_nonpos_of_nonpos (h0 _) hv) (mul_nonneg (h1 _) (sq_nonneg _))

lemma nec_diagT {b σ pr : ℝ → ℝ} (h1 : ∀ t, 0 ≤ pr t - σ t) :
    NEC (stat b) (diagT (fun s => -(σ s) * b s ^ 2) pr (fun s => σ s * b s ^ 2)) := by
  intro x v hv
  have e1 : (∑ i, ∑ j, stat b x i j * v i * v j)
      = -(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2 + b (x 1) ^ 2 * (v 2 ^ 2 + v 3 ^ 2) := by
    simp [stat_apply, gS, Fin.sum_univ_four]
    ring
  have e2 : (∑ i, ∑ j, diagT (fun s => -(σ s) * b s ^ 2) pr (fun s => σ s * b s ^ 2) x i j
        * v i * v j)
      = σ (x 1) * (-(b (x 1) ^ 2 * v 0 ^ 2) + v 1 ^ 2 + b (x 1) ^ 2 * (v 2 ^ 2 + v 3 ^ 2))
        + (pr (x 1) - σ (x 1)) * v 1 ^ 2 := by
    simp [diagT, Fin.sum_univ_four]
    ring
  rw [e1] at hv
  rw [e2, hv, mul_zero, zero_add]
  exact mul_nonneg (h1 _) (sq_nonneg _)

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma SclS_eq (α β : ℝ) : SclS α β b =
    diagT (fun s => -(sigS α β b s) * b s ^ 2) (piS α β b) (fun s => sigS α β b s * b s ^ 2) := by
  funext y i j
  simp only [SclS, ein_stat hb hpos, TQ_stat hb hpos, diagT, sigS, piS]
  split_ifs <;> ring

lemma isStressTensor_SclS (α β : ℝ) : IsStressTensor (stat b) (SclS α β b) := by
  rw [SclS_eq hb hpos]
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  have hH2 : ContDiff ℝ ∞ (deriv (deriv (hub b))) := (contDiff_infty_iff_deriv.1 hH1).2
  have hH3 : ContDiff ℝ ∞ (deriv (deriv (deriv (hub b)))) := (contDiff_infty_iff_deriv.1 hH2).2
  refine isStressTensor_diagT hb hpos ?_ ?_ ?_ ?_
  · unfold sigS pQ
    fun_prop
  · unfold piS rhoQ
    fun_prop
  · unfold sigS pQ
    fun_prop
  · intro t
    have hne : b t ≠ 0 := (hpos t).ne'
    have h0 := hasDerivAt_hub hb hpos t
    have h1 := hasDerivAt_hub1 hb hpos t
    have h2 := hasDerivAt_hub2 hb hpos t
    have e1 : HasDerivAt (fun t => 3 * hub b t ^ 2) (6 * hub b t * deriv (hub b) t) t :=
      ((h0.pow 2).const_mul 3).congr_deriv (by ring)
    have e2 : HasDerivAt (fun t => 3 * β * hub b t ^ 4)
        (12 * β * hub b t ^ 3 * deriv (hub b) t) t :=
      ((h0.pow 4).const_mul (3 * β)).congr_deriv (by ring)
    have e3 : HasDerivAt (fun t => 18 * (hub b t ^ 2 * deriv (hub b) t))
        (36 * hub b t * deriv (hub b) t ^ 2 + 18 * hub b t ^ 2 * deriv (deriv (hub b)) t) t :=
      (((h0.pow 2).mul h1).const_mul 18).congr_deriv (by simp only [Pi.pow_apply]; ring)
    have e4 : HasDerivAt (fun t => 6 * (hub b t * deriv (deriv (hub b)) t))
        (6 * deriv (hub b) t * deriv (deriv (hub b)) t
          + 6 * hub b t * deriv (deriv (deriv (hub b))) t) t :=
      ((h0.mul h2).const_mul 6).congr_deriv (by ring)
    have e5 : HasDerivAt (fun t => 3 * deriv (hub b) t ^ 2)
        (6 * deriv (hub b) t * deriv (deriv (hub b)) t) t :=
      ((h1.pow 2).const_mul 3).congr_deriv (by ring)
    have hd : HasDerivAt (fun t => 3 * hub b t ^ 2 + (3 * β * hub b t ^ 4 +
          α * (18 * (hub b t ^ 2 * deriv (hub b) t) + 6 * (hub b t * deriv (deriv (hub b)) t)
            - 3 * deriv (hub b) t ^ 2)))
        (6 * hub b t * deriv (hub b) t + (12 * β * hub b t ^ 3 * deriv (hub b) t +
          α * (36 * hub b t * deriv (hub b) t ^ 2 + 18 * hub b t ^ 2 * deriv (deriv (hub b)) t
            + 6 * hub b t * deriv (deriv (deriv (hub b))) t))) t :=
      (e1.add (e2.add (((e3.add e4).sub e5).const_mul α))).congr_deriv (by ring)
    have hf : piS α β b = fun t => 3 * hub b t ^ 2 + (3 * β * hub b t ^ 4 +
          α * (18 * (hub b t ^ 2 * deriv (hub b) t) + 6 * (hub b t * deriv (deriv (hub b)) t)
            - 3 * deriv (hub b) t ^ 2)) := by
      funext s
      simp only [piS, rhoQ]
      ring
    rw [hf, hd.deriv]
    simp only [sigS, pQ]
    field_simp
    ring

lemma ein_stat_mem_anom {α β : ℝ} (hN : ∀ t, 0 ≤ Nfun (-α) (-β) b t) :
    Ein (stat b) ∈ T_anom α β (stat b) := by
  refine ⟨confFlat_stat hb hpos, isStressTensor_ein_stat hb hpos, SclS α β b,
    ⟨isStressTensor_SclS hb hpos α β, ?_⟩, fun x i j => by simp [SclS]⟩
  rw [SclS_eq hb hpos]
  exact nec_diagT (fun t => by rw [piS_sub]; exact hN t)

lemma ein_stat_mem_anomW {α β : ℝ} (hN : ∀ t, 0 ≤ Nfun (-α) (-β) b t)
    (hσ : ∀ t, sigS α β b t ≤ 0) : Ein (stat b) ∈ T_anomW α β (stat b) := by
  refine ⟨confFlat_stat hb hpos, isStressTensor_ein_stat hb hpos, SclS α β b,
    ⟨isStressTensor_SclS hb hpos α β, ?_⟩, fun x i j => by simp [SclS]⟩
  rw [SclS_eq hb hpos]
  exact wec_diagT hσ (fun t => by rw [piS_sub]; exact hN t)

end

lemma sigS_aP (α β h : ℝ) {m : ℝ} (hm : m ≠ 0) (t : ℝ) :
    -(sigS α β (aP h m) t) = h * m * (α * m * (4 * m - 9 * h) - 2) * (1 - Th m t ^ 2) ^ 2
      + (-2 * α * h * m * (2 * m - 3 * h) ^ 2 - 4 * β * h ^ 3 * m - 2 * h * m - 3 * h ^ 2)
          * (Th m t ^ 2 * (1 - Th m t ^ 2))
      + (-3 * h ^ 2 * (1 + β * h ^ 2)) * (Th m t ^ 2) ^ 2 := by
  simp only [sigS, pQ, hub_aP h hm, d1_aP, d2_aP, d3_aP]
  ring

/-- Static family, null-energy law. -/
lemma stat_family_nec {α β h m : ℝ} (hh : 0 < h) (hm : 0 < m)
    (h0 : 0 ≤ -2 + 4 * (-α) * m * (3 * h - m))
    (h1 : 0 ≤ -2 + 4 * (-β) * h ^ 2 + 4 * (-α) * m * (2 * m - 3 * h)) :
    ¬ MC (T_anom α β) A_true :=
  stat_counter (aP_contDiff h m) (aP_ge hh.le hm) (deriv_hub_aP_pos hh hm) (hub_aP_abs hh hm) _
    (ein_stat_mem_anom (aP_contDiff h m) (fun t => lt_of_lt_of_le one_pos (aP_ge hh.le hm t))
      (Nfun_aP_nonneg hh hm h0 h1))

/-- Static family, weak-energy law. -/
lemma stat_family_wec {α β h m : ℝ} (hh : 0 < h) (hm : 0 < m)
    (h0 : 0 ≤ -2 + 4 * (-α) * m * (3 * h - m))
    (h1 : 0 ≤ -2 + 4 * (-β) * h ^ 2 + 4 * (-α) * m * (2 * m - 3 * h))
    (t0 : 0 ≤ α * m * (4 * m - 9 * h) - 2)
    (c1 : 0 ≤ -2 * α * h * m * (2 * m - 3 * h) ^ 2 - 4 * β * h ^ 3 * m - 2 * h * m - 3 * h ^ 2)
    (t2 : 1 + β * h ^ 2 ≤ 0) :
    ¬ MC (T_anomW α β) A_true := by
  refine stat_counter (aP_contDiff h m) (aP_ge hh.le hm) (deriv_hub_aP_pos hh hm)
    (hub_aP_abs hh hm) _
    (ein_stat_mem_anomW (aP_contDiff h m) (fun t => lt_of_lt_of_le one_pos (aP_ge hh.le hm t))
      (Nfun_aP_nonneg hh hm h0 h1) (fun t => ?_))
  have key := sigS_aP α β h hm.ne' t
  have hx := Th_sq_lt m t
  have hx0 := sq_nonneg (Th m t)
  have s1 : 0 ≤ h * m * (α * m * (4 * m - 9 * h) - 2) * (1 - Th m t ^ 2) ^ 2 :=
    mul_nonneg (mul_nonneg (mul_nonneg hh.le hm.le) t0) (sq_nonneg _)
  have s2 : 0 ≤ (-2 * α * h * m * (2 * m - 3 * h) ^ 2 - 4 * β * h ^ 3 * m - 2 * h * m
      - 3 * h ^ 2) * (Th m t ^ 2 * (1 - Th m t ^ 2)) :=
    mul_nonneg c1 (mul_nonneg hx0 (by linarith))
  have s3 : 0 ≤ (-3 * h ^ 2 * (1 + β * h ^ 2)) * (Th m t ^ 2) ^ 2 :=
    mul_nonneg (by nlinarith [sq_nonneg h]) (sq_nonneg _)
  linarith

/-! ### G. The classification clauses with witnesses -/

lemma clause_N1 (α β : ℝ) (hα : α ≠ 0) (hd : β + 9 * α ≠ 0) : ¬ MC (T_anom α β) A_true := by
  rcases lt_or_gt_of_ne hd with hd | hd
  · -- β + 9α < 0: static family
    have hd' : 0 < -β + 9 * -α := by linarith
    rcases lt_or_gt_of_ne hα with hα | hα
    · obtain ⟨h, m, hh, hm, h0, h1, -⟩ := params_pos (α := -α) (β := -β) (by linarith) hd'
      exact stat_family_nec hh hm h0 h1
    · obtain ⟨h, m, hh, hm, h0, h1⟩ := params_neg (α := -α) (β := -β) (by linarith) hd'
      exact stat_family_nec hh hm h0 h1
  · rcases lt_or_gt_of_ne hα with hα | hα
    · obtain ⟨h, m, hh, hm, h0, h1⟩ := params_neg hα hd
      exact frw_family_nec hh hm h0 h1
    · obtain ⟨h, m, hh, hm, h0, h1, -⟩ := params_pos hα hd
      exact frw_family_nec hh hm h0 h1

lemma clause_W1 (α β : ℝ) (hα : 0 < α) (h1 : -9 * α < β) (h2 : β ≤ 9 / 2 * α) :
    ¬ MC (T_anomW α β) A_true := by
  rcases le_or_gt β 0 with hβ | hβ
  · obtain ⟨h, m, hh, hm, h0, h1', hr⟩ := params_pos hα (by linarith : 0 < β + 9 * α)
    exact frw_family_wec hα hh hm h0 h1' hr
      (le_trans (mul_nonpos_of_nonpos_of_nonneg hβ (sq_nonneg h)) zero_le_one)
  · have hs : 0 < Real.sqrt β := Real.sqrt_pos.mpr hβ
    have hh : 0 < (Real.sqrt β)⁻¹ := inv_pos.mpr hs
    have hsq : β * ((Real.sqrt β)⁻¹) ^ 2 = 1 := by
      rw [inv_pow, Real.sq_sqrt hβ.le]
      field_simp
    set h := (Real.sqrt β)⁻¹ with hhdef
    have hA : 2 ≤ 9 * α * h ^ 2 := by
      have : 0 ≤ (9 * α - 2 * β) * h ^ 2 := mul_nonneg (by linarith) (sq_nonneg h)
      nlinarith
    refine frw_family_wec (h := h) (m := 3 * h / 2) hα hh (by positivity) ?_ ?_ (by linarith)
      hsq.le
    · have e : 4 * α * (3 * h / 2) * (3 * h - 3 * h / 2) = 9 * α * h ^ 2 := by ring
      rw [e]
      linarith
    · have e : 4 * α * (3 * h / 2) * (2 * (3 * h / 2) - 3 * h) = 0 := by ring
      rw [e]
      linarith

lemma clause_W2 (α β : ℝ) (hα : 0 < α) (hβ : β < -9 * α) : ¬ MC (T_anomW α β) A_true := by
  obtain ⟨h, m, hh, hm, h0, h1⟩ := params_neg (α := -α) (β := -β) (by linarith) (by linarith)
  have hp : 0 < α * m * h := by positivity
  have hp2 : 0 ≤ α * m ^ 2 := by positivity
  have t0 : 0 ≤ α * m * (4 * m - 9 * h) - 2 := by nlinarith
  have t2 : 1 + β * h ^ 2 ≤ 0 := by nlinarith
  refine stat_family_wec hh hm h0 h1 t0 ?_ t2
  have p1 : 0 ≤ h * m * (-2 + 4 * -β * h ^ 2 + 4 * -α * m * (2 * m - 3 * h)) :=
    mul_nonneg (mul_pos hh hm).le h1
  have p2 : 0 ≤ h ^ 2 * (4 * α * m ^ 2 - 6 * α * m * h - 1) :=
    mul_nonneg (sq_nonneg h) (by nlinarith)
  nlinarith

lemma clause_W3 (α β : ℝ) (hα : α < 0) (hβ : β < 0) : ¬ MC (T_anomW α β) A_true := by
  have ha' : 0 < -α := by linarith
  have hb' : 0 < -β := by linarith
  have hαne : α ≠ 0 := hα.ne
  have hβne : β ≠ 0 := hβ.ne
  set h := 1 + 1 / (-α) + 1 / (-β) with hhdef
  have hh1 : 1 ≤ h := by
    have : 0 < 1 / (-α) := by positivity
    have : 0 < 1 / (-β) := by positivity
    linarith
  have hh : 0 < h := by linarith
  have hhα : 1 ≤ h * (-α) := by
    have e : h * (-α) = -α + 1 + (-α) / (-β) := by rw [hhdef]; field_simp; ring
    have : 0 < (-α) / (-β) := by positivity
    linarith
  have hhβ : 1 ≤ h * (-β) := by
    have e : h * (-β) = -β + (-β) / (-α) + 1 := by rw [hhdef]; field_simp; ring
    have : 0 < (-β) / (-α) := by positivity
    linarith
  have hA : 1 ≤ -α * h ^ 2 := by nlinarith
  have hB : 1 ≤ -β * h ^ 2 := by nlinarith
  refine stat_family_wec (h := h) (m := 3 * h / 2) hh (by positivity) ?_ ?_ ?_ ?_ (by linarith)
  · have e : 4 * -α * (3 * h / 2) * (3 * h - 3 * h / 2) = 9 * (-α * h ^ 2) := by ring
    rw [e]
    linarith
  · have e : 4 * -α * (3 * h / 2) * (2 * (3 * h / 2) - 3 * h) = 0 := by ring
    rw [e]
    linarith
  · have e : α * (3 * h / 2) * (4 * (3 * h / 2) - 9 * h) = 9 / 2 * (-α * h ^ 2) := by ring
    rw [e]
    linarith
  · have e : -2 * α * h * (3 * h / 2) * (2 * (3 * h / 2) - 3 * h) ^ 2 - 4 * β * h ^ 3 * (3 * h / 2)
        - 2 * h * (3 * h / 2) - 3 * h ^ 2 = 6 * h ^ 2 * (-β * h ^ 2 - 1) := by ring
    rw [e]
    exact mul_nonneg (by positivity) (by linarith)

/-! ### H. `α = 0` on flat FRW; no bounce for `α < 0` under the weak energy condition -/

lemma scl_eq_of_onshell {a : ℝ → ℝ} {α β : ℝ} {S Scl : Stress} (hE : FieldEq (frw a) S)
    (hdec : ∀ (x : Pt) (i j : Fin 4), S x i j = Scl x i j + TQ α β (frw a) x i j) :
    Scl = SclF α β a := by
  funext x i j
  have h1 := hdec x i j
  have h2 := hE x i j
  simp only [SclF]
  linarith

section
variable {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (hpos : ∀ t, 0 < a t)
include ha hpos

lemma Nfun_nonneg_of_mem {α β : ℝ} {S : Stress} (hS : S ∈ T_anom α β (frw a))
    (hE : FieldEq (frw a) S) (t : ℝ) : 0 ≤ Nfun α β a t := by
  obtain ⟨-, -, Scl, ⟨-, hnec⟩, hdec⟩ := hS
  rw [scl_eq_of_onshell hE hdec, SclF_eq ha hpos] at hnec
  have hne : a t ≠ 0 := (hpos t).ne'
  have h := hnec (fun _ => t) ![1, 1 / a t, 0, 0] (by
    simp [frw_apply, gF, Fin.sum_univ_four] <;> (try field_simp) <;> (try ring))
  rw [← rhoCl_add hpos]
  have e : (∑ i, ∑ j, diagS (rhoCl α β a) (PCl α β a) (fun _ => t) i j
      * (![1, 1 / a t, 0, 0] : Fin 4 → ℝ) i * (![1, 1 / a t, 0, 0] : Fin 4 → ℝ) j)
      = rhoCl α β a t + PCl α β a t / a t ^ 2 := by
    simp [diagS, Fin.sum_univ_four] <;> (try field_simp) <;> (try ring)
  rw [e] at h
  exact h

/-- Null geodesics of flat FRW: `a(t) dt/dl` is a non-zero constant, and
`G_ab k^a k^b = -2 Ḣ (dt/dl)²`. -/
lemma frw_null_geodesic {Γ : ℝ → Pt} (hgeo : IsCompleteGeodesic (frw a) Γ)
    (hnull : IsNull (frw a) Γ) :
    (∃ q0 c : ℝ, q0 ≠ 0 ∧ ∀ l, (∫ s in (0:ℝ)..(Γ l 0), a s) = q0 * l + c) ∧
    ∀ l, along (Ein (frw a)) Γ l = -2 * deriv (hub a) (Γ l 0) * vel Γ l 0 ^ 2 := by
  have hnl : ∀ l, -(vel Γ l 0 ^ 2) + a (Γ l 0) ^ 2 *
      (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2) = 0 := fun l => by
    have h := (hnull l).2
    have e : (∑ i, ∑ j, frw a (Γ l) i j * vel Γ l i * vel Γ l j) = -(vel Γ l 0 ^ 2)
        + a (Γ l 0) ^ 2 * (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2) := by
      simp [frw_apply, gF, Fin.sum_univ_four]
      ring
    rw [e] at h
    exact h
  constructor
  · have hτ : ∀ l, HasDerivAt (fun s => Γ s 0) (vel Γ l 0) l := fun l => (hgeo l 0).1.hasDerivAt
    have hv0 : ∀ l, HasDerivAt (fun s => vel Γ s 0) (-(a (Γ l 0) ^ 2 * hub a (Γ l 0) *
        (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2))) l := fun l => by
      have h := (hgeo l 0).2
      refine h.congr_deriv ?_
      simp only [gam_frw_apply ha hpos]
      simp [Fin.sum_univ_four, GamF]
      ring
    have hq : ∀ l, HasDerivAt (fun s => a (Γ s 0) * vel Γ s 0) 0 l := fun l => by
      have h1 : HasDerivAt (fun s => a (Γ s 0) * vel Γ s 0)
          (hub a (Γ l 0) * a (Γ l 0) * vel Γ l 0 * vel Γ l 0 + a (Γ l 0) *
            (-(a (Γ l 0) ^ 2 * hub a (Γ l 0) *
              (vel Γ l 1 ^ 2 + vel Γ l 2 ^ 2 + vel Γ l 3 ^ 2)))) l :=
        ((hasDerivAt_a ha hpos (Γ l 0)).comp l (hτ l)).mul (hv0 l)
      refine h1.congr_deriv ?_
      linear_combination (-(a (Γ l 0) * hub a (Γ l 0))) * hnl l
    have hqc : ∀ l, a (Γ l 0) * vel Γ l 0 = a (Γ 0 0) * vel Γ 0 0 := fun l =>
      is_const_of_deriv_eq_zero (fun l => (hq l).differentiableAt) (fun l => (hq l).deriv) l 0
    have hv00 : vel Γ 0 0 ≠ 0 := by
      intro h0
      have h1 := hnl 0
      rw [h0] at h1
      have ha2 : 0 < a (Γ 0 0) ^ 2 := by have := hpos (Γ 0 0); positivity
      have hsum : vel Γ 0 1 ^ 2 + vel Γ 0 2 ^ 2 + vel Γ 0 3 ^ 2 = 0 := by
        have : a (Γ 0 0) ^ 2 * (vel Γ 0 1 ^ 2 + vel Γ 0 2 ^ 2 + vel Γ 0 3 ^ 2) = 0 := by
          linarith
        rcases mul_eq_zero.mp this with h | h
        · exact absurd h ha2.ne'
        · exact h
      have z1 : vel Γ 0 1 = 0 := by
        have : vel Γ 0 1 ^ 2 = 0 := by
          nlinarith [sq_nonneg (vel Γ 0 1), sq_nonneg (vel Γ 0 2), sq_nonneg (vel Γ 0 3)]
        exact pow_eq_zero_iff two_ne_zero |>.mp this
      have z2 : vel Γ 0 2 = 0 := by
        have : vel Γ 0 2 ^ 2 = 0 := by
          nlinarith [sq_nonneg (vel Γ 0 1), sq_nonneg (vel Γ 0 2), sq_nonneg (vel Γ 0 3)]
        exact pow_eq_zero_iff two_ne_zero |>.mp this
      have z3 : vel Γ 0 3 = 0 := by
        have : vel Γ 0 3 ^ 2 = 0 := by
          nlinarith [sq_nonneg (vel Γ 0 1), sq_nonneg (vel Γ 0 2), sq_nonneg (vel Γ 0 3)]
        exact pow_eq_zero_iff two_ne_zero |>.mp this
      apply (hnull 0).1
      funext i
      fin_cases i
      · exact h0
      · exact z1
      · exact z2
      · exact z3
    have hL : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, a s) (a t) t :=
      fun t => (ha.continuous.integral_hasStrictDerivAt 0 t).hasDerivAt
    have hLτ : ∀ l, HasDerivAt (fun l => (∫ s in (0:ℝ)..(Γ l 0), a s)
        - a (Γ 0 0) * vel Γ 0 0 * l) 0 l := fun l => by
      have hLl := hL (Γ l 0)
      have h1 : HasDerivAt (fun l => ∫ s in (0:ℝ)..(Γ l 0), a s) (a (Γ l 0) * vel Γ l 0) l :=
        HasDerivAt.comp (h := fun s => Γ s 0) (h₂ := fun t => ∫ s in (0:ℝ)..t, a s) l hLl (hτ l)
      have h2 : HasDerivAt (fun l => a (Γ 0 0) * vel Γ 0 0 * l) (a (Γ 0 0) * vel Γ 0 0) l := by
        simpa using (hasDerivAt_id' l).const_mul (a (Γ 0 0) * vel Γ 0 0)
      refine (h1.sub h2).congr_deriv ?_
      rw [hqc l]
      ring
    refine ⟨a (Γ 0 0) * vel Γ 0 0, ∫ s in (0:ℝ)..(Γ 0 0), a s,
      mul_ne_zero (hpos _).ne' hv00, fun l => ?_⟩
    have := is_const_of_deriv_eq_zero (fun l => (hLτ l).differentiableAt)
      (fun l => (hLτ l).deriv) l 0
    simp only [mul_zero, sub_zero] at this
    linarith
  · intro l
    simp only [along, ein_frw ha hpos]
    simp [Fin.sum_univ_four]
    linear_combination (-(2 * deriv (hub a) (Γ l 0) + 3 * hub a (Γ l 0) ^ 2)) * hnl l

/-- `α = 0`: `N = Ḣ (4βH² − 2) ≥ 0` on a flat FRW chart that carries a complete null geodesic
forces `Ḣ ≤ 0`. -/
lemma frw_alpha0_Hdot_nonpos {β : ℝ} (hN : ∀ t, 0 ≤ Nfun 0 β a t) {q0 c : ℝ} (hq0 : q0 ≠ 0)
    {τ : ℝ → ℝ} (hLτ : ∀ l, (∫ s in (0:ℝ)..(τ l), a s) = q0 * l + c) :
    ∀ t, deriv (hub a) t ≤ 0 := by
  have hNe : ∀ t, Nfun 0 β a t = deriv (hub a) t * (4 * β * hub a t ^ 2 - 2) := fun t => by
    simp only [Nfun]
    ring
  by_contra hcon
  obtain ⟨t0, ht0⟩ := not_forall.mp hcon
  have ht0 : 0 < deriv (hub a) t0 := not_le.mp ht0
  have hf0 : 0 ≤ 4 * β * hub a t0 ^ 2 - 2 := by
    by_contra h
    have h1 := mul_neg_of_pos_of_neg ht0 (not_le.mp h)
    have h2 := hN t0
    rw [hNe] at h2
    linarith
  have hβ : 0 < β := by
    by_contra h
    have : β * hub a t0 ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (not_lt.mp h) (sq_nonneg _)
    linarith
  set Hs := Real.sqrt (1 / (2 * β)) with hHsdef
  have hHs0 : 0 < Hs := Real.sqrt_pos.mpr (by positivity)
  have hHs2 : 2 * β * Hs ^ 2 = 1 := by
    rw [hHsdef, Real.sq_sqrt (by positivity)]
    field_simp
  have hH := hasDerivAt_hub ha hpos
  have hΨ : ∀ t, HasDerivAt (fun t => 4 * β / 3 * hub a t ^ 3 - 2 * hub a t) (Nfun 0 β a t) t :=
    fun t => ((((hH t).pow 3).const_mul (4 * β / 3)).sub ((hH t).const_mul 2)).congr_deriv (by
      rw [hNe]; ring)
  have hmono : Monotone (fun t => 4 * β / 3 * hub a t ^ 3 - 2 * hub a t) :=
    monotone_of_deriv_nonneg (fun t => (hΨ t).differentiableAt)
      (fun t => by rw [(hΨ t).deriv]; exact hN t)
  have hcont : Continuous (hub a) := (hub_contDiff ha hpos).continuous
  have hL : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, a s) (a t) t :=
    fun t => (ha.continuous.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hLmono : Monotone (fun t => ∫ s in (0:ℝ)..t, a s) :=
    monotone_of_deriv_nonneg (fun t => (hL t).differentiableAt)
      (fun t => by rw [(hL t).deriv]; exact (hpos t).le)
  have eΨs : 4 * β / 3 * Hs ^ 3 - 2 * Hs = -(4 / 3) * Hs := by
    linear_combination (2 / 3 * Hs) * hHs2
  have eΨn : 4 * β / 3 * (-Hs) ^ 3 - 2 * (-Hs) = 4 / 3 * Hs := by
    linear_combination (-(2 / 3) * Hs) * hHs2
  rcases le_or_gt 0 (hub a t0) with hp | hn
  · have hge : Hs ≤ hub a t0 := by
      by_contra h
      have h := not_le.mp h
      nlinarith
    have claim : ∀ t, t ≤ t0 → Hs ≤ hub a t := by
      intro t1 ht1
      by_contra hlt
      have hlt := not_le.mp hlt
      obtain ⟨t2, ht2, e2⟩ := intermediate_value_Icc ht1 hcont.continuousOn ⟨hlt.le, hge⟩
      have m12 : 4 * β / 3 * hub a t1 ^ 3 - 2 * hub a t1
          ≤ 4 * β / 3 * hub a t2 ^ 3 - 2 * hub a t2 := hmono ht2.1
      rw [e2] at m12
      rcases le_or_gt 0 (hub a t1) with h1p | h1n
      · have k1 : hub a t1 ^ 2 + hub a t1 * Hs + Hs ^ 2 < 3 * Hs ^ 2 := by nlinarith
        have k2 := mul_lt_mul_of_pos_left k1 hβ
        have k3 : 0 < (Hs - hub a t1) *
            (2 - 4 * β / 3 * (hub a t1 ^ 2 + hub a t1 * Hs + Hs ^ 2)) :=
          mul_pos (by linarith) (by linarith)
        nlinarith
      · obtain ⟨t3, ht3, e3⟩ := intermediate_value_Icc ht2.1 hcont.continuousOn
          ⟨h1n.le, by rw [e2]; exact hHs0.le⟩
        have m32 : 4 * β / 3 * hub a t3 ^ 3 - 2 * hub a t3
            ≤ 4 * β / 3 * hub a t2 ^ 3 - 2 * hub a t2 := hmono ht3.2
        rw [e2, e3, eΨs] at m32
        norm_num at m32
        linarith
    have hW : ∀ t, HasDerivAt (fun t => (∫ s in (0:ℝ)..t, a s) - a t / Hs)
        (a t - hub a t * a t / Hs) t := fun t => (hL t).sub ((hasDerivAt_a ha hpos t).div_const Hs)
    have hWanti : AntitoneOn (fun t => (∫ s in (0:ℝ)..t, a s) - a t / Hs) (Set.Iic t0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Iic t0)
      · exact fun t _ => (hW t).continuousAt.continuousWithinAt
      · exact fun t _ => (hW t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        rw [(hW t).deriv, sub_nonpos, le_div_iff₀ hHs0]
        have := claim t ht.le
        nlinarith [hpos t]
    have hbound : ∀ t, (∫ s in (0:ℝ)..t0, a s) - a t0 / Hs ≤ ∫ s in (0:ℝ)..t, a s := by
      intro t
      have p0 : 0 < a t0 / Hs := div_pos (hpos t0) hHs0
      rcases le_total t t0 with h | h
      · have := hWanti (Set.mem_Iic.mpr h) (Set.mem_Iic.mpr le_rfl) h
        have pt : 0 < a t / Hs := div_pos (hpos t) hHs0
        simp only at this
        linarith
      · have := hLmono h
        simp only at this
        linarith
    have h1 := hLτ (((∫ s in (0:ℝ)..t0, a s) - a t0 / Hs - c - 1) / q0)
    have h2 := hbound (τ (((∫ s in (0:ℝ)..t0, a s) - a t0 / Hs - c - 1) / q0))
    rw [h1, mul_div_cancel₀ _ hq0] at h2
    linarith
  · have hge : hub a t0 ≤ -Hs := by
      by_contra h
      have h := not_le.mp h
      nlinarith
    have claim : ∀ t, t0 ≤ t → hub a t ≤ -Hs := by
      intro t1 ht1
      by_contra hlt
      have hlt := not_le.mp hlt
      obtain ⟨t2, ht2, e2⟩ := intermediate_value_Icc ht1 hcont.continuousOn ⟨hge, hlt.le⟩
      have m21 : 4 * β / 3 * hub a t2 ^ 3 - 2 * hub a t2
          ≤ 4 * β / 3 * hub a t1 ^ 3 - 2 * hub a t1 := hmono ht2.2
      rw [e2] at m21
      rcases le_or_gt (hub a t1) 0 with h1p | h1n
      · have k1 : hub a t1 ^ 2 - hub a t1 * Hs + Hs ^ 2 < 3 * Hs ^ 2 := by nlinarith
        have k2 := mul_lt_mul_of_pos_left k1 hβ
        have k3 : 0 < (Hs + hub a t1) *
            (2 - 4 * β / 3 * (hub a t1 ^ 2 - hub a t1 * Hs + Hs ^ 2)) :=
          mul_pos (by linarith) (by linarith)
        nlinarith
      · obtain ⟨t3, ht3, e3⟩ := intermediate_value_Icc ht2.2 hcont.continuousOn
          ⟨by rw [e2]; linarith, h1n.le⟩
        have m23 : 4 * β / 3 * hub a t2 ^ 3 - 2 * hub a t2
            ≤ 4 * β / 3 * hub a t3 ^ 3 - 2 * hub a t3 := hmono ht3.1
        rw [e2, e3, eΨn] at m23
        norm_num at m23
        linarith
    have hW : ∀ t, HasDerivAt (fun t => (∫ s in (0:ℝ)..t, a s) + a t / Hs)
        (a t + hub a t * a t / Hs) t := fun t => (hL t).add ((hasDerivAt_a ha hpos t).div_const Hs)
    have hWanti : AntitoneOn (fun t => (∫ s in (0:ℝ)..t, a s) + a t / Hs) (Set.Ici t0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Ici t0)
      · exact fun t _ => (hW t).continuousAt.continuousWithinAt
      · exact fun t _ => (hW t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hW t).deriv]
        have := claim t ht.le
        have e : a t + hub a t * a t / Hs = a t * (Hs + hub a t) / Hs := by field_simp
        rw [e]
        exact div_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonneg_of_nonpos (hpos t).le (by linarith)) hHs0.le
    have hbound : ∀ t, (∫ s in (0:ℝ)..t, a s) ≤ (∫ s in (0:ℝ)..t0, a s) + a t0 / Hs := by
      intro t
      have p0 : 0 < a t0 / Hs := div_pos (hpos t0) hHs0
      rcases le_total t0 t with h | h
      · have := hWanti (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr h) h
        have pt : 0 < a t / Hs := div_pos (hpos t) hHs0
        simp only at this
        linarith
      · have := hLmono h
        simp only at this
        linarith
    have h1 := hLτ (((∫ s in (0:ℝ)..t0, a s) + a t0 / Hs - c + 1) / q0)
    have h2 := hbound (τ (((∫ s in (0:ℝ)..t0, a s) + a t0 / Hs - c + 1) / q0))
    rw [h1, mul_div_cancel₀ _ hq0] at h2
    linarith

end

lemma clause_N3 (β : ℝ) : MC (T_anom 0 β) A_frw := by
  rintro g S Γ hg hS hE ⟨a, ha, hpos, rfl⟩ hgeo hnull hach hint
  have hSE : S = Ein (frw a) := by
    funext x i j
    exact (hE x i j).symm
  obtain ⟨⟨q0, c, hq0, hLτ⟩, hal⟩ := frw_null_geodesic ha hpos hgeo hnull
  have hH := frw_alpha0_Hdot_nonpos ha hpos (fun t => Nfun_nonneg_of_mem ha hpos hS hE t) hq0 hLτ
  unfold anec
  refine integral_nonneg fun l => ?_
  rw [hSE, hal l]
  have := hH (Γ l 0)
  exact mul_nonneg (by linarith) (sq_nonneg _)

lemma clause_W5 (α β : ℝ) (a : ℝ → ℝ) (S : Stress) (hα : α < 0) (ha : ContDiff ℝ ∞ a)
    (hpos : ∀ t, 0 < a t) (hS : S ∈ T_anomW α β (frw a)) (hE : FieldEq (frw a) S) (t : ℝ)
    (ht : deriv a t = 0) : deriv (deriv a) t = 0 := by
  obtain ⟨-, -, Scl, ⟨-, hwec⟩, hdec⟩ := hS
  rw [scl_eq_of_onshell hE hdec, SclF_eq ha hpos] at hwec
  have h := hwec (fun _ => t) ![1, 0, 0, 0] (by simp [frw_apply, gF, Fin.sum_univ_four])
  have e : (∑ i, ∑ j, diagS (rhoCl α β a) (PCl α β a) (fun _ => t) i j
      * (![1, 0, 0, 0] : Fin 4 → ℝ) i * (![1, 0, 0, 0] : Fin 4 → ℝ) j) = rhoCl α β a t := by
    simp [diagS, Fin.sum_univ_four]
  rw [e] at h
  have hH0 : hub a t = 0 := by simp [hub, ht]
  have hρ : rhoCl α β a t = 3 * α * deriv (hub a) t ^ 2 := by
    simp only [rhoCl, rhoQ, hH0]
    ring
  rw [hρ] at h
  have hd0 : deriv (hub a) t = 0 := by
    by_contra hc
    have hc2 : 0 < deriv (hub a) t ^ 2 := by positivity
    have := mul_neg_of_neg_of_pos hα hc2
    linarith
  have hda : HasDerivAt (deriv a) (deriv (deriv a) t) t :=
    ((contDiff_infty_iff_deriv.1 (contDiff_infty_iff_deriv.1 ha).2).1 t).hasDerivAt
  have hat : HasDerivAt a (deriv a t) t := ((contDiff_infty_iff_deriv.1 ha).1 t).hasDerivAt
  have hq : HasDerivAt (hub a) ((deriv (deriv a) t * a t - deriv a t * deriv a t) / a t ^ 2) t :=
    hda.div hat (hpos t).ne'
  have h3 := hq.deriv
  rw [hd0, ht] at h3
  have hne : a t ≠ 0 := (hpos t).ne'
  rcases div_eq_zero_iff.mp h3.symm with h4 | h4
  · have h5 : deriv (deriv a) t * a t = 0 := by linarith
    exact (mul_eq_zero.mp h5).resolve_right hne
  · exact absurd h4 (pow_ne_zero 2 hne)

/-! ## Stage 2a. The static AdS₃-sliced metric `diag(-b(x¹)² e^{-2x²}, 1, b², b² e^{-2x²})` -/

/-- `Ex w = e^{-2w}`. -/
def Ex (w : ℝ) : ℝ := Real.exp (-2 * w)

lemma Ex_pos (w : ℝ) : 0 < Ex w := Real.exp_pos _

lemma hasDerivAt_Ex (w : ℝ) : HasDerivAt Ex (-2 * Ex w) w := by
  have h : HasDerivAt (fun w : ℝ => -2 * w) (-2) w := by
    simpa using (hasDerivAt_id' w).const_mul (-2 : ℝ)
  have := h.exp
  unfold Ex
  refine this.congr_deriv ?_
  ring

lemma deriv_Ex : deriv Ex = fun w => -2 * Ex w := funext fun w => (hasDerivAt_Ex w).deriv

/-- `g = diag(-b(x¹)² e^{-2x²}, 1, b(x¹)², b(x¹)² e^{-2x²})`. -/
def adsm (b : ℝ → ℝ) : Metric :=
  fun x => Matrix.diagonal ![-(b (x 1) ^ 2 * Ex (x 2)), 1, b (x 1) ^ 2, b (x 1) ^ 2 * Ex (x 2)]

/-- Product of a function of `x¹` and a function of `x²`. -/
def lift2 (F G : ℝ → ℝ) : Pt → ℝ := fun y => F (y 1) * G (y 2)

lemma pd_lift2 (F G : ℝ → ℝ) (μ : Fin 4) :
    pd μ (lift2 F G) = lift2 (if μ = 1 then deriv F else if μ = 2 then F else fun _ => 0)
      (if μ = 2 then deriv G else G) := by
  funext x
  unfold pd lift2
  fin_cases μ
  · have h1 : ∀ s, Function.update x 0 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 0 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    simp [h1, h2]
  · have h2 : ∀ s, Function.update x 1 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    simp [h2]
  · have h1 : ∀ s, Function.update x 2 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    simp [h1]
  · have h1 : ∀ s, Function.update x 3 s 1 = x 1 := fun s => Function.update_of_ne (by decide) _ _
    have h2 : ∀ s, Function.update x 3 s 2 = x 2 := fun s => Function.update_of_ne (by decide) _ _
    simp [h1, h2]

/-- `x¹`-factor of the metric components. -/
def gB (b : ℝ → ℝ) (i j : Fin 4) : ℝ → ℝ :=
  fun s => if i = j then (if i = 0 then -(b s ^ 2) else if i = 1 then 1 else b s ^ 2) else 0

/-- `x²`-factor of the metric components. -/
def gE (i j : Fin 4) : ℝ → ℝ :=
  fun w => if i = j ∧ (i = 0 ∨ i = 3) then Ex w else 1

lemma adsm_eq (b : ℝ → ℝ) (i j : Fin 4) :
    (fun y => adsm b y i j) = lift2 (gB b i j) (gE i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [adsm, lift2, gB, gE, Matrix.diagonal_apply]

lemma adsm_apply (b : ℝ → ℝ) (y : Pt) (i j : Fin 4) :
    adsm b y i j = gB b i j (y 1) * gE i j (y 2) := congrFun (adsm_eq b i j) y

lemma adsm_inv (b : ℝ → ℝ) (hpos : ∀ t, 0 < b t) (x : Pt) :
    (adsm b x)⁻¹ = Matrix.diagonal ![-(b (x 1) ^ 2 * Ex (x 2))⁻¹, 1, (b (x 1) ^ 2)⁻¹,
      (b (x 1) ^ 2 * Ex (x 2))⁻¹] := by
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  have he : Ex (x 2) ≠ 0 := (Ex_pos _).ne'
  apply Matrix.inv_eq_right_inv
  rw [adsm, Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext i
  fin_cases i <;> simp [h, he] <;> field_simp

lemma deriv_gE (i j : Fin 4) :
    deriv (gE i j) = fun w => if i = j ∧ (i = 0 ∨ i = 3) then -2 * Ex w else 0 := by
  funext w
  unfold gE
  split_ifs
  · exact (hasDerivAt_Ex w).deriv
  · exact deriv_const w 1

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma deriv_gB (i j : Fin 4) :
    deriv (gB b i j) = fun t => if i = j ∧ i ≠ 1 then
      (if i = 0 then -(2 * b t ^ 2 * hub b t) else 2 * b t ^ 2 * hub b t) else 0 := by
  funext t
  have h2 : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
    ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
  have h3 : HasDerivAt (fun s => -(b s ^ 2)) (-(2 * b t ^ 2 * hub b t)) t := h2.neg
  unfold gB
  fin_cases i <;> fin_cases j <;> simp [h2.deriv, h3.deriv]

/-- `x¹`-factor of the Christoffel symbols. -/
def GF (b : ℝ → ℝ) (i j k : Fin 4) : ℝ → ℝ := fun s =>
  if i = 0 then
    (if (j = 0 ∧ k = 1) ∨ (j = 1 ∧ k = 0) then hub b s
     else if (j = 0 ∧ k = 2) ∨ (j = 2 ∧ k = 0) then -1 else 0)
  else if i = 1 then
    (if j = k then (if j = 0 then b s ^ 2 * hub b s else if j = 1 then 0
      else -(b s ^ 2 * hub b s)) else 0)
  else if i = 2 then
    (if j = k then (if j = 0 then -1 else if j = 3 then 1 else 0)
     else if (j = 1 ∧ k = 2) ∨ (j = 2 ∧ k = 1) then hub b s else 0)
  else
    (if (j = 1 ∧ k = 3) ∨ (j = 3 ∧ k = 1) then hub b s
     else if (j = 2 ∧ k = 3) ∨ (j = 3 ∧ k = 2) then -1 else 0)

/-- `x²`-factor of the Christoffel symbols. -/
def GG (i j k : Fin 4) : ℝ → ℝ := fun w =>
  if (i = 1 ∨ i = 2) ∧ j = k ∧ (j = 0 ∨ j = 3) then Ex w else 1

omit hb hpos in
lemma deriv_GG (i j k : Fin 4) :
    deriv (GG i j k) = fun w =>
      if (i = 1 ∨ i = 2) ∧ j = k ∧ (j = 0 ∨ j = 3) then -2 * Ex w else 0 := by
  funext w
  unfold GG
  split_ifs
  · exact (hasDerivAt_Ex w).deriv
  · exact deriv_const w 1

lemma gam_ads (i j k : Fin 4) :
    (fun y => Gam (adsm b) y i j k) = lift2 (GF b i j k) (GG i j k) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp only [Gam, adsm_eq, pd_lift2, adsm_inv b hpos, lift2, deriv_gB hb hpos, deriv_gE]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gB, gE, GF, GG] <;>
    (try field_simp) <;> (try ring)

lemma gam_ads_apply (y : Pt) (i j k : Fin 4) :
    Gam (adsm b) y i j k = GF b i j k (y 1) * GG i j k (y 2) :=
  congrFun (gam_ads hb hpos i j k) y

/-- Derivative of the `x¹`-factor of the Christoffel symbols. -/
def dGF (b : ℝ → ℝ) (i j k : Fin 4) : ℝ → ℝ := fun s =>
  if i = 0 then
    (if (j = 0 ∧ k = 1) ∨ (j = 1 ∧ k = 0) then deriv (hub b) s else 0)
  else if i = 1 then
    (if j = k then (if j = 0 then b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s) else if j = 1 then 0
      else -(b s ^ 2 * (2 * hub b s ^ 2 + deriv (hub b) s))) else 0)
  else if i = 2 then
    (if j = k then 0
     else if (j = 1 ∧ k = 2) ∨ (j = 2 ∧ k = 1) then deriv (hub b) s else 0)
  else
    (if (j = 1 ∧ k = 3) ∨ (j = 3 ∧ k = 1) then deriv (hub b) s else 0)

lemma deriv_GF (i j k : Fin 4) : deriv (GF b i j k) = dGF b i j k := by
  funext t
  have h1 : HasDerivAt (fun s => b s ^ 2 * hub b s)
      (b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t)) t :=
    (((hasDerivAt_a hb hpos t).pow 2).mul (hasDerivAt_hub hb hpos t)).congr_deriv
      (by simp only [Pi.pow_apply]; ring)
  have h1n : HasDerivAt (fun s => -(b s ^ 2 * hub b s))
      (-(b t ^ 2 * (2 * hub b t ^ 2 + deriv (hub b) t))) t := h1.neg
  have h2 : deriv (fun s => hub b s) t = deriv (hub b) t := rfl
  have h3 : ∀ c : ℝ, deriv (fun _ : ℝ => c) t = 0 := fun c => deriv_const t c
  unfold GF dGF
  split_ifs <;> first | exact h1.deriv | exact h1n.deriv | exact h2 | exact h3 _

/-- Ricci tensor of the AdS₃-sliced metric as a function of `(x¹, x²)`. -/
def RicA (b : ℝ → ℝ) (s w : ℝ) (i j : Fin 4) : ℝ :=
  if i = j then
    (if i = 0 then (3 * hub b s ^ 2 * b s ^ 2 + b s ^ 2 * deriv (hub b) s + 2) * Ex w
     else if i = 1 then -3 * (hub b s ^ 2 + deriv (hub b) s)
     else if i = 2 then -(3 * hub b s ^ 2 * b s ^ 2 + b s ^ 2 * deriv (hub b) s + 2)
     else -(3 * hub b s ^ 2 * b s ^ 2 + b s ^ 2 * deriv (hub b) s + 2) * Ex w)
  else 0

lemma ric_ads (y : Pt) (i j : Fin 4) : Ric (adsm b) y i j = RicA b (y 1) (y 2) i j := by
  simp only [Ric, Riem, gam_ads hb hpos, pd_lift2, deriv_GF hb hpos, deriv_GG]
  simp only [gam_ads_apply hb hpos, lift2]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, GF, dGF, GG, RicA] <;> ring

def scalA (b : ℝ → ℝ) (s : ℝ) : ℝ := -6 * (deriv (hub b) s + 2 * hub b s ^ 2 + 1 / b s ^ 2)

lemma scal_ads : scal (adsm b) = lift1 (scalA b) := by
  funext y
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp [scal, ric_ads hb hpos, adsm_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicA,
    lift1, scalA]
  field_simp
  ring

end

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

/-- The Einstein tensor is `σ_E g + (π_E − σ_E) dx¹ ⊗ dx¹`. -/
lemma ein_ads (y : Pt) (i j : Fin 4) :
    Ein (adsm b) y i j = if i = j then
      (if i = 1 then 3 * (hub b (y 1) ^ 2 + 1 / b (y 1) ^ 2)
       else (3 * hub b (y 1) ^ 2 + 2 * deriv (hub b) (y 1) + 1 / b (y 1) ^ 2)
         * (gB b i i (y 1) * gE i i (y 2)))
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [Ein, ric_ads hb hpos, scal_ads hb hpos, adsm_apply, lift1, scalA]
  fin_cases i <;> fin_cases j <;> simp [RicA, gB, gE] <;> field_simp <;> ring

def dscalA (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (hub b)) s + 4 * hub b s * deriv (hub b) s - 2 * hub b s / b s ^ 2)

def ddscalA (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * (deriv (deriv (deriv (hub b))) s + 4 * deriv (hub b) s ^ 2
    + 4 * hub b s * deriv (deriv (hub b)) s - 2 * deriv (hub b) s / b s ^ 2
    + 4 * hub b s ^ 2 / b s ^ 2)

lemma hasDerivAt_u (t : ℝ) : HasDerivAt (fun s => 1 / b s ^ 2) (-2 * hub b t / b t ^ 2) t := by
  have h : b t ≠ 0 := (hpos t).ne'
  have hp : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
    ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
  have := hp.inv (pow_ne_zero 2 h)
  simp only [one_div]
  refine this.congr_deriv ?_
  field_simp

lemma deriv_scalA : deriv (scalA b) = dscalA b := by
  funext t
  have h : HasDerivAt (fun t => -6 * (deriv (hub b) t + 2 * hub b t ^ 2 + 1 / b t ^ 2))
      (dscalA b t) t :=
    ((((hasDerivAt_hub1 hb hpos t).add (((hasDerivAt_hub hb hpos t).pow 2).const_mul 2)).add
      (hasDerivAt_u hb hpos t)).const_mul (-6)).congr_deriv (by simp only [dscalA]; ring)
  exact h.deriv

lemma deriv_dscalA : deriv (dscalA b) = ddscalA b := by
  funext t
  have hne : b t ≠ 0 := (hpos t).ne'
  have hKu : HasDerivAt (fun t => hub b t * (1 / b t ^ 2))
      (deriv (hub b) t * (1 / b t ^ 2) + hub b t * (-2 * hub b t / b t ^ 2)) t :=
    (hasDerivAt_hub hb hpos t).mul (hasDerivAt_u hb hpos t)
  have h : HasDerivAt (fun t => -6 * (deriv (deriv (hub b)) t + 4 * hub b t * deriv (hub b) t
        - 2 * (hub b t * (1 / b t ^ 2)))) (ddscalA b t) t :=
    ((((hasDerivAt_hub2 hb hpos t).add ((((hasDerivAt_hub hb hpos t).const_mul 4).mul
      (hasDerivAt_hub1 hb hpos t)))).sub (hKu.const_mul 2)).const_mul (-6)).congr_deriv (by
        simp only [ddscalA]; ring)
  have hf : dscalA b = fun t => -6 * (deriv (deriv (hub b)) t + 4 * hub b t * deriv (hub b) t
        - 2 * (hub b t * (1 / b t ^ 2))) := by
    funext s
    simp only [dscalA]
    ring
  rw [hf]
  exact h.deriv

lemma hess_scalA (y : Pt) (i j : Fin 4) :
    hess (adsm b) (lift1 (scalA b)) y i j =
      (if i = 1 ∧ j = 1 then ddscalA b (y 1) else 0)
        - GF b 1 i j (y 1) * GG 1 i j (y 2) * dscalA b (y 1) := by
  simp only [hess, pd_lift1, gam_ads_apply hb hpos, deriv_scalA hb hpos]
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, lift1, deriv_dscalA hb hpos]

lemma box_scalA (y : Pt) :
    box (adsm b) (lift1 (scalA b)) y = ddscalA b (y 1) + 3 * hub b (y 1) * dscalA b (y 1) := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp [box, hess_scalA hb hpos, adsm_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, GF, GG]
  field_simp
  ring

/-- `H1_ii / g_ii` for `i ≠ 1`. -/
def h1A (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -6 * ((1 / b s ^ 2) ^ 2 + 2 * (1 / b s ^ 2) * hub b s ^ 2 + 4 * (1 / b s ^ 2) * deriv (hub b) s
    - 18 * hub b s ^ 2 * deriv (hub b) s - 12 * hub b s * deriv (deriv (hub b)) s
    - 9 * deriv (hub b) s ^ 2 - 2 * deriv (deriv (deriv (hub b))) s)

/-- `H1_11`. -/
def h1A1 (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  18 * ((1 / b s ^ 2) ^ 2 - 2 * (1 / b s ^ 2) * hub b s ^ 2 + 6 * hub b s ^ 2 * deriv (hub b) s
    + 2 * hub b s * deriv (deriv (hub b)) s - deriv (hub b) s ^ 2)

lemma H1_ads (y : Pt) (i j : Fin 4) :
    H1 (adsm b) y i j = if i = j then
      (if i = 1 then h1A1 b (y 1) else h1A b (y 1) * (gB b i i (y 1) * gE i i (y 2)))
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  simp only [H1, scal_ads hb hpos, hess_scalA hb hpos, box_scalA hb hpos, ric_ads hb hpos,
    adsm_apply, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [GF, GG, gB, gE, RicA, scalA, dscalA, ddscalA, h1A, h1A1] <;> field_simp <;> ring

lemma ricSq_ads (y : Pt) :
    (∑ c, ∑ d, ∑ e, ∑ f, (adsm b y)⁻¹ c e * (adsm b y)⁻¹ d f * Ric (adsm b) y c d
        * Ric (adsm b) y e f)
      = 12 * ((1 / b (y 1) ^ 2) ^ 2 + 3 * (1 / b (y 1) ^ 2) * hub b (y 1) ^ 2
        + (1 / b (y 1) ^ 2) * deriv (hub b) (y 1) + 3 * hub b (y 1) ^ 4
        + 3 * hub b (y 1) ^ 2 * deriv (hub b) (y 1) + deriv (hub b) (y 1) ^ 2) := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp [ric_ads hb hpos, adsm_inv b hpos, Fin.sum_univ_four, Matrix.diagonal_apply, RicA]
  field_simp
  ring

/-- `H3_ii / g_ii` for `i ≠ 1`. -/
def h3A (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  -((1 / b s ^ 2 + hub b s ^ 2) * (1 / b s ^ 2 - 3 * hub b s ^ 2 - 4 * deriv (hub b) s))

lemma H3_ads (y : Pt) (i j : Fin 4) :
    H3 (adsm b) y i j = if i = j then
      (if i = 1 then 3 * (1 / b (y 1) ^ 2 + hub b (y 1) ^ 2) ^ 2
       else h3A b (y 1) * (gB b i i (y 1) * gE i i (y 2)))
    else 0 := by
  have h : b (y 1) ≠ 0 := (hpos _).ne'
  have he : Ex (y 2) ≠ 0 := (Ex_pos _).ne'
  simp only [H3, ricSq_ads hb hpos]
  simp only [ric_ads hb hpos, scal_ads hb hpos, adsm_apply, adsm_inv b hpos, lift1]
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, gB, gE, RicA, scalA, h3A] <;>
    (try field_simp) <;> ring

end

/-! ### AdS₃-sliced metric: classical part, conservation, energy conditions -/

/-- Tensor `σ g + (π − σ) dx¹ ⊗ dx¹` on the AdS₃-sliced metric (`σ, π` functions of `x¹`). -/
def diagA (σ pr : ℝ → ℝ) (b : ℝ → ℝ) : Stress :=
  fun y i j => if i = j then
    (if i = 1 then pr (y 1) else σ (y 1) * (gB b i i (y 1) * gE i i (y 2))) else 0

lemma diagA_eq (σ pr b : ℝ → ℝ) (i j : Fin 4) :
    (fun y => diagA σ pr b y i j) =
      lift2 (fun s => if i = j then (if i = 1 then pr s else σ s * gB b i i s) else 0)
        (gE i j) := by
  funext y
  fin_cases i <;> fin_cases j <;> simp [diagA, lift2, gE, gB] <;> ring

lemma Ex_eq (w : ℝ) : Ex w = Real.exp (-w) ^ 2 := by
  unfold Ex
  rw [← Real.exp_nat_mul]
  congr 1
  push_cast
  ring

lemma contDiff_Ex : ContDiff ℝ ∞ Ex :=
  Real.contDiff_exp.comp (contDiff_const.mul contDiff_id)

lemma contDiff_lift2 {F G : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) (hG : ContDiff ℝ ∞ G) :
    ContDiff ℝ ∞ (lift2 F G) :=
  (hF.comp (contDiff_coord 1)).mul (hG.comp (contDiff_coord 2))

lemma contDiff_gE (i j : Fin 4) : ContDiff ℝ ∞ (gE i j) := by
  unfold gE
  split_ifs
  · exact contDiff_Ex
  · exact contDiff_const

/-- `Σ g_ij v^i v^j` for the AdS₃-sliced metric. -/
lemma adsm_quad (b : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, adsm b x i j * v i * v j) = -(b (x 1) ^ 2 * Ex (x 2) * v 0 ^ 2) + v 1 ^ 2
      + b (x 1) ^ 2 * v 2 ^ 2 + b (x 1) ^ 2 * Ex (x 2) * v 3 ^ 2 := by
  simp [adsm_apply, gB, gE, Fin.sum_univ_four]
  ring

lemma diagA_quad (σ pr b : ℝ → ℝ) (x : Pt) (v : Fin 4 → ℝ) :
    (∑ i, ∑ j, diagA σ pr b x i j * v i * v j) =
      σ (x 1) * (-(b (x 1) ^ 2 * Ex (x 2) * v 0 ^ 2) + v 1 ^ 2
        + b (x 1) ^ 2 * v 2 ^ 2 + b (x 1) ^ 2 * Ex (x 2) * v 3 ^ 2)
      + (pr (x 1) - σ (x 1)) * v 1 ^ 2 := by
  simp [diagA, gB, gE, Fin.sum_univ_four]
  ring

lemma wec_diagA {b σ pr : ℝ → ℝ} (h0 : ∀ t, σ t ≤ 0) (h1 : ∀ t, 0 ≤ pr t - σ t) :
    WEC (adsm b) (diagA σ pr b) := by
  intro x v hv
  rw [adsm_quad] at hv
  rw [diagA_quad]
  exact add_nonneg (mul_nonneg_of_nonpos_of_nonpos (h0 _) hv) (mul_nonneg (h1 _) (sq_nonneg _))

lemma nec_diagA {b σ pr : ℝ → ℝ} (h1 : ∀ t, 0 ≤ pr t - σ t) :
    NEC (adsm b) (diagA σ pr b) := by
  intro x v hv
  rw [adsm_quad] at hv
  rw [diagA_quad, hv, mul_zero, zero_add]
  exact mul_nonneg (h1 _) (sq_nonneg _)

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma contDiff_gB (i j : Fin 4) : ContDiff ℝ ∞ (gB b i j) := by
  unfold gB
  by_cases hij : i = j
  · by_cases hi : i = 0
    · simp only [hij.symm, hi, ite_true]; exact (hb.pow 2).neg
    · by_cases hi1 : i = 1
      · simp only [hij.symm, hi1, ite_true]
        exact contDiff_const
      · simp only [hij.symm, hi, hi1, ite_true, ite_false]; exact hb.pow 2
  · simp only [hij, ite_false]; exact contDiff_const

lemma isSpacetime_ads : IsSpacetime (adsm b) where
  smooth := fun i j => by
    rw [adsm_eq]
    exact contDiff_lift2 (contDiff_gB hb hpos i j) (contDiff_gE i j)
  lorentz := fun x => ⟨Matrix.diagonal ![(b (x 1) * Real.exp (-(x 2)))⁻¹, 1, (b (x 1))⁻¹,
      (b (x 1) * Real.exp (-(x 2)))⁻¹], by
    have h : b (x 1) ≠ 0 := (hpos _).ne'
    have he : Real.exp (-(x 2)) ≠ 0 := (Real.exp_pos _).ne'
    rw [Matrix.diagonal_transpose, adsm, Matrix.diagonal_mul_diagonal,
      Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp [Ex_eq] <;> field_simp⟩
  time := fun x => by
    rw [adsm_inv b hpos]
    have := hpos (x 1)
    have := Ex_pos (x 2)
    simp
    positivity

lemma deriv_diagA_factor {σ pr σ' : ℝ → ℝ} (hσ : ∀ t, HasDerivAt σ (σ' t) t) (i j : Fin 4) :
    deriv (fun s => if i = j then (if i = 1 then pr s else σ s * gB b i i s) else 0) =
      fun t => if i = j then
        (if i = 1 then deriv pr t
         else σ' t * gB b i i t + σ t * (if i = 0 then -(2 * b t ^ 2 * hub b t)
            else 2 * b t ^ 2 * hub b t)) else 0 := by
  funext t
  have h2 : HasDerivAt (fun s => b s ^ 2) (2 * b t ^ 2 * hub b t) t :=
    ((hasDerivAt_a hb hpos t).pow 2).congr_deriv (by ring)
  have h3 : HasDerivAt (fun s => -(b s ^ 2)) (-(2 * b t ^ 2 * hub b t)) t := h2.neg
  by_cases hij : i = j
  · by_cases hi1 : i = 1
    · simp [hij.symm, hi1]
    · by_cases hi0 : i = 0
      · simp only [hij.symm, hi1, hi0, ite_true, ite_false, gB]
        exact ((hσ t).mul h3).deriv
      · simp only [hij.symm, hi1, hi0, ite_true, ite_false, gB]
        exact ((hσ t).mul h2).deriv
  · simp [hij]

lemma divS_diagA {σ pr σ' : ℝ → ℝ} (hσ : ∀ t, HasDerivAt σ (σ' t) t) (x : Pt) (c : Fin 4) :
    divS (adsm b) (diagA σ pr b) x c =
      if c = 1 then deriv pr (x 1) + 3 * hub b (x 1) * (pr (x 1) - σ (x 1)) else 0 := by
  have h : b (x 1) ≠ 0 := (hpos _).ne'
  have he : Ex (x 2) ≠ 0 := (Ex_pos _).ne'
  simp only [divS, diagA_eq, pd_lift2, deriv_diagA_factor hb hpos hσ, deriv_gE,
    gam_ads_apply hb hpos, adsm_inv b hpos, lift2]
  fin_cases c <;>
    simp [Fin.sum_univ_four, Matrix.diagonal_apply, GF, GG, gB, gE, diagA] <;>
    (try field_simp) <;> (try ring)

lemma isStressTensor_diagA {σ pr σ' : ℝ → ℝ} (hσ : ∀ t, HasDerivAt σ (σ' t) t)
    (hs : ContDiff ℝ ∞ σ) (hp : ContDiff ℝ ∞ pr)
    (hc : ∀ t, deriv pr t + 3 * hub b t * (pr t - σ t) = 0) :
    IsStressTensor (adsm b) (diagA σ pr b) where
  smooth := fun i j => by
    rw [diagA_eq]
    refine contDiff_lift2 ?_ (contDiff_gE i j)
    by_cases hij : i = j
    · by_cases hi1 : i = 1
      · simp only [hij.symm, hi1, ite_true]
        exact hp
      · simp only [hij.symm, hi1, ite_true, ite_false]
        exact hs.mul (contDiff_gB hb hpos i i)
    · simp only [hij, ite_false]; exact contDiff_const
  symm := fun x i j => by
    unfold diagA
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij]
  conserved := fun x c => by
    rw [divS_diagA hb hpos hσ, hc]
    simp

end

/-- `u = 1/b²`. -/
def uf (b : ℝ → ℝ) (s : ℝ) : ℝ := 1 / b s ^ 2

def sigE (b : ℝ → ℝ) (s : ℝ) : ℝ := 3 * hub b s ^ 2 + 2 * deriv (hub b) s + 1 / b s ^ 2

def piE (b : ℝ → ℝ) (s : ℝ) : ℝ := 3 * (hub b s ^ 2 + 1 / b s ^ 2)

/-- `σ` of the classical part `Ein − TQ = σ g + (π − σ) dx¹⊗dx¹` (energy density `-σ`). -/
def qA (α β : ℝ) (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  sigE b s - (-(α / 6) * h1A b s - β * h3A b s)

/-- `π` of the classical part. -/
def rA (α β : ℝ) (b : ℝ → ℝ) (s : ℝ) : ℝ :=
  piE b s - (-(α / 6) * h1A1 b s - β * (3 * (1 / b s ^ 2 + hub b s ^ 2) ^ 2))

def SclA (α β : ℝ) (b : ℝ → ℝ) : Stress :=
  fun x i j => Ein (adsm b) x i j - TQ α β (adsm b) x i j

section
variable {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
include hb hpos

lemma contDiff_uf : ContDiff ℝ ∞ (uf b) :=
  contDiff_const.div (hb.pow 2) (fun t => pow_ne_zero 2 (hpos t).ne')

lemma ein_ads_eq_diag : Ein (adsm b) = diagA (sigE b) (piE b) b := by
  funext y i j
  rw [ein_ads hb hpos]
  rfl

lemma SclA_eq (α β : ℝ) : SclA α β b = diagA (qA α β b) (rA α β b) b := by
  funext y i j
  simp only [SclA, ein_ads hb hpos, TQ, H1_ads hb hpos, H3_ads hb hpos, diagA, qA, rA, sigE, piE]
  split_ifs <;> ring

lemma contDiff_sigE : ContDiff ℝ ∞ (sigE b) := by
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  have hU := contDiff_uf hb hpos
  have e : sigE b = fun s => 3 * hub b s ^ 2 + 2 * deriv (hub b) s + uf b s := by
    funext s
    simp only [sigE, uf]
  rw [e]
  fun_prop

lemma contDiff_piE : ContDiff ℝ ∞ (piE b) := by
  have hH := hub_contDiff hb hpos
  have hU := contDiff_uf hb hpos
  have e : piE b = fun s => 3 * (hub b s ^ 2 + uf b s) := by
    funext s
    simp only [piE, uf]
  rw [e]
  fun_prop

lemma contDiff_qA (α β : ℝ) : ContDiff ℝ ∞ (qA α β b) := by
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  have hH2 : ContDiff ℝ ∞ (deriv (deriv (hub b))) := (contDiff_infty_iff_deriv.1 hH1).2
  have hH3 : ContDiff ℝ ∞ (deriv (deriv (deriv (hub b)))) := (contDiff_infty_iff_deriv.1 hH2).2
  have hU := contDiff_uf hb hpos
  have e : qA α β b = fun s => 3 * hub b s ^ 2 + 2 * deriv (hub b) s + uf b s
      - (-(α / 6) * (-6 * (uf b s ^ 2 + 2 * uf b s * hub b s ^ 2 + 4 * uf b s * deriv (hub b) s
        - 18 * hub b s ^ 2 * deriv (hub b) s - 12 * hub b s * deriv (deriv (hub b)) s
        - 9 * deriv (hub b) s ^ 2 - 2 * deriv (deriv (deriv (hub b))) s))
        - β * (-((uf b s + hub b s ^ 2) * (uf b s - 3 * hub b s ^ 2 - 4 * deriv (hub b) s)))) := by
    funext s
    simp only [qA, sigE, h1A, h3A, uf]
  rw [e]
  fun_prop

lemma contDiff_rA (α β : ℝ) : ContDiff ℝ ∞ (rA α β b) := by
  have hH := hub_contDiff hb hpos
  have hH1 : ContDiff ℝ ∞ (deriv (hub b)) := (contDiff_infty_iff_deriv.1 hH).2
  have hH2 : ContDiff ℝ ∞ (deriv (deriv (hub b))) := (contDiff_infty_iff_deriv.1 hH1).2
  have hU := contDiff_uf hb hpos
  have e : rA α β b = fun s => 3 * (hub b s ^ 2 + uf b s)
      - (-(α / 6) * (18 * (uf b s ^ 2 - 2 * uf b s * hub b s ^ 2
        + 6 * hub b s ^ 2 * deriv (hub b) s + 2 * hub b s * deriv (deriv (hub b)) s
        - deriv (hub b) s ^ 2)) - β * (3 * (uf b s + hub b s ^ 2) ^ 2)) := by
    funext s
    simp only [rA, piE, h1A1, uf]
  rw [e]
  fun_prop

lemma isStressTensor_ein_ads : IsStressTensor (adsm b) (Ein (adsm b)) := by
  rw [ein_ads_eq_diag hb hpos]
  have hs := contDiff_sigE hb hpos
  refine isStressTensor_diagA hb hpos
    (fun t => ((hs.differentiable (by simp)) t).hasDerivAt) hs (contDiff_piE hb hpos) ?_
  intro t
  have hne : b t ≠ 0 := (hpos t).ne'
  have hd : HasDerivAt (fun t => 3 * (hub b t ^ 2 + 1 / b t ^ 2))
      (3 * (2 * hub b t * deriv (hub b) t + -2 * hub b t / b t ^ 2)) t :=
    ((((hasDerivAt_hub hb hpos t).pow 2).add (hasDerivAt_u hb hpos t)).const_mul 3).congr_deriv
      (by ring)
  have hf : piE b = fun t => 3 * (hub b t ^ 2 + 1 / b t ^ 2) := rfl
  rw [hf, hd.deriv]
  simp only [sigE]
  field_simp
  ring

lemma isStressTensor_SclA (α β : ℝ) : IsStressTensor (adsm b) (SclA α β b) := by
  rw [SclA_eq hb hpos]
  have hs := contDiff_qA hb hpos α β
  refine isStressTensor_diagA hb hpos
    (fun t => ((hs.differentiable (by simp)) t).hasDerivAt) hs (contDiff_rA hb hpos α β) ?_
  intro t
  have hne : b t ≠ 0 := (hpos t).ne'
  have h0 := hasDerivAt_hub hb hpos t
  have h1 := hasDerivAt_hub1 hb hpos t
  have h2 := hasDerivAt_hub2 hb hpos t
  have hu := hasDerivAt_u hb hpos t
  have eK2 : HasDerivAt (fun t => hub b t ^ 2) (2 * hub b t * deriv (hub b) t) t :=
    (h0.pow 2).congr_deriv (by ring)
  have eu2 : HasDerivAt (fun t => (1 / b t ^ 2) ^ 2)
      (2 * (1 / b t ^ 2) * (-2 * hub b t / b t ^ 2)) t :=
    (hu.pow 2).congr_deriv (by ring)
  have euK : HasDerivAt (fun t => 1 / b t ^ 2 * hub b t ^ 2)
      (-2 * hub b t / b t ^ 2 * hub b t ^ 2 + 1 / b t ^ 2 * (2 * hub b t * deriv (hub b) t)) t :=
    hu.mul eK2
  have eKK1 : HasDerivAt (fun t => hub b t ^ 2 * deriv (hub b) t)
      (2 * hub b t * deriv (hub b) t * deriv (hub b) t
        + hub b t ^ 2 * deriv (deriv (hub b)) t) t := eK2.mul h1
  have eKK2 : HasDerivAt (fun t => hub b t * deriv (deriv (hub b)) t)
      (deriv (hub b) t * deriv (deriv (hub b)) t
        + hub b t * deriv (deriv (deriv (hub b))) t) t := h0.mul h2
  have eK1sq : HasDerivAt (fun t => deriv (hub b) t ^ 2)
      (2 * deriv (hub b) t * deriv (deriv (hub b)) t) t :=
    (h1.pow 2).congr_deriv (by ring)
  have esum : HasDerivAt (fun t => (1 / b t ^ 2 + hub b t ^ 2) ^ 2)
      (2 * (1 / b t ^ 2 + hub b t ^ 2) * (-2 * hub b t / b t ^ 2
        + 2 * hub b t * deriv (hub b) t)) t :=
    ((hu.add eK2).pow 2).congr_deriv (by simp only [Pi.add_apply]; ring)
  have hd : HasDerivAt (fun t => 3 * hub b t ^ 2 + 3 * (1 / b t ^ 2)
      + 3 * α * ((1 / b t ^ 2) ^ 2 - 2 * (1 / b t ^ 2 * hub b t ^ 2)
        + 6 * (hub b t ^ 2 * deriv (hub b) t) + 2 * (hub b t * deriv (deriv (hub b)) t)
        - deriv (hub b) t ^ 2)
      + 3 * β * (1 / b t ^ 2 + hub b t ^ 2) ^ 2)
      (3 * (2 * hub b t * deriv (hub b) t) + 3 * (-2 * hub b t / b t ^ 2)
      + 3 * α * (2 * (1 / b t ^ 2) * (-2 * hub b t / b t ^ 2)
        - 2 * (-2 * hub b t / b t ^ 2 * hub b t ^ 2
          + 1 / b t ^ 2 * (2 * hub b t * deriv (hub b) t))
        + 6 * (2 * hub b t * deriv (hub b) t * deriv (hub b) t
          + hub b t ^ 2 * deriv (deriv (hub b)) t)
        + 2 * (deriv (hub b) t * deriv (deriv (hub b)) t
          + hub b t * deriv (deriv (deriv (hub b))) t)
        - 2 * deriv (hub b) t * deriv (deriv (hub b)) t)
      + 3 * β * (2 * (1 / b t ^ 2 + hub b t ^ 2) * (-2 * hub b t / b t ^ 2
        + 2 * hub b t * deriv (hub b) t))) t :=
    (((eK2.const_mul 3).add (hu.const_mul 3)).add
      (((((eu2.sub (euK.const_mul 2)).add (eKK1.const_mul 6)).add (eKK2.const_mul 2)).sub
        eK1sq).const_mul (3 * α))).add (esum.const_mul (3 * β))
  have hf : rA α β b = fun t => 3 * hub b t ^ 2 + 3 * (1 / b t ^ 2)
      + 3 * α * ((1 / b t ^ 2) ^ 2 - 2 * (1 / b t ^ 2 * hub b t ^ 2)
        + 6 * (hub b t ^ 2 * deriv (hub b) t) + 2 * (hub b t * deriv (deriv (hub b)) t)
        - deriv (hub b) t ^ 2)
      + 3 * β * (1 / b t ^ 2 + hub b t ^ 2) ^ 2 := by
    funext s
    simp only [rA, piE, h1A1]
    ring
  rw [hf, hd.deriv]
  simp only [qA, sigE, h1A, h3A]
  field_simp
  ring

lemma ein_ads_mem_anomW {α β : ℝ} (hconf : ConfFlat (adsm b))
    (hN : ∀ t, 0 ≤ rA α β b t - qA α β b t) (hσ : ∀ t, qA α β b t ≤ 0) :
    Ein (adsm b) ∈ T_anomW α β (adsm b) := by
  refine ⟨hconf, isStressTensor_ein_ads hb hpos, SclA α β b,
    ⟨isStressTensor_SclA hb hpos α β, ?_⟩, fun x i j => by simp [SclA]⟩
  rw [SclA_eq hb hpos]
  exact wec_diagA hσ hN

lemma ein_ads_mem_anom {α β : ℝ} (hconf : ConfFlat (adsm b))
    (hN : ∀ t, 0 ≤ rA α β b t - qA α β b t) :
    Ein (adsm b) ∈ T_anom α β (adsm b) := by
  refine ⟨hconf, isStressTensor_ein_ads hb hpos, SclA α β b,
    ⟨isStressTensor_SclA hb hpos α β, ?_⟩, fun x i j => by simp [SclA]⟩
  rw [SclA_eq hb hpos]
  exact nec_diagA hN

end

/-! ### Null rays with `a ≥ m₀ > 0` (generalisation of part B) -/

lemma exists_tau' {a : ℝ → ℝ} {m0 : ℝ} (hc : Continuous a) (hm : 0 < m0) (h1 : ∀ t, m0 ≤ a t) :
    ∃ τ : ℝ → ℝ, (∀ l, HasDerivAt τ (1 / a (τ l)) l) ∧ Tendsto τ atTop atTop ∧
      Tendsto τ atBot atBot := by
  have hL : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, a s) (a t) t :=
    fun t => (hc.integral_hasStrictDerivAt 0 t).hasDerivAt
  set L : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, a s with hLdef
  have hmono : StrictMono L :=
    strictMono_of_deriv_pos (fun t => by rw [(hL t).deriv]; linarith [h1 t])
  have hd : ∀ t, HasDerivAt (fun t => L t - m0 * t) (a t - m0 * 1) t :=
    fun t => (hL t).sub ((hasDerivAt_id' t).const_mul m0)
  have hsub : Monotone (fun t => L t - m0 * t) :=
    monotone_of_deriv_nonneg (fun t => (hd t).differentiableAt)
      (fun t => by rw [(hd t).deriv]; linarith [h1 t])
  have hL0 : L 0 = 0 := by simp [hLdef]
  have hge : ∀ t, 0 ≤ t → m0 * t ≤ L t := fun t ht => by
    have := hsub ht
    simp only [hL0] at this
    linarith
  have hle : ∀ t, t ≤ 0 → L t ≤ m0 * t := fun t ht => by
    have := hsub ht
    simp only [hL0] at this
    linarith
  have htop : Tendsto L atTop atTop :=
    tendsto_atTop_mono' atTop ((eventually_ge_atTop 0).mono hge) (tendsto_id.const_mul_atTop hm)
  have hbot : Tendsto L atBot atBot :=
    tendsto_atBot_mono' atBot ((eventually_le_atBot 0).mono hle) (tendsto_id.const_mul_atBot hm)
  have hcont : Continuous L := continuous_iff_continuousAt.2 fun t => (hL t).continuousAt
  have hsurj : Function.Surjective L := hcont.surjective htop hbot
  let e : ℝ ≃o ℝ := hmono.orderIsoOfSurjective L hsurj
  have he : ∀ l, L (e.symm l) = l := fun l => e.apply_symm_apply l
  refine ⟨e.symm, fun l => ?_, e.symm.tendsto_atTop, e.symm.tendsto_atBot⟩
  have hne : a (e.symm l) ≠ 0 := (lt_of_lt_of_le hm (h1 _)).ne'
  have := HasDerivAt.of_local_left_inverse (e.symm.continuous.continuousAt) (hL (e.symm l)) hne
    (Filter.Eventually.of_forall he)
  simpa [one_div] using this

lemma anec_neg_of_profile' {a q Hf τ : ℝ → ℝ} {m0 C : ℝ} (hac : Continuous a) (hm : 0 < m0)
    (h1 : ∀ t, m0 ≤ a t)
    (hq : Continuous q) (hq0 : ∀ t, 0 < q t) (hH : ∀ t, HasDerivAt Hf (q t) t)
    (hB : ∀ t, |Hf t| ≤ C)
    (hτ : ∀ l, HasDerivAt τ (1 / a (τ l)) l) (htop : Tendsto τ atTop atTop)
    (hbot : Tendsto τ atBot atBot) :
    Integrable (fun l => -2 * q (τ l) / a (τ l) ^ 2) ∧
      (∫ l, -2 * q (τ l) / a (τ l) ^ 2) < 0 := by
  have ha0 : ∀ t, 0 < a t := fun t => lt_of_lt_of_le hm (h1 t)
  have hk : 0 < 2 / m0 := by positivity
  have hφc : Continuous (fun s => -2 * q s / a s) :=
    (continuous_const.mul hq).div hac (fun t => (ha0 t).ne')
  have hΦ : ∀ t, HasDerivAt (fun t => ∫ s in (0:ℝ)..t, -2 * q s / a s) (-2 * q t / a t) t :=
    fun t => (hφc.integral_hasStrictDerivAt 0 t).hasDerivAt
  set Φ : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, -2 * q s / a s with hΦdef
  have hΦ0 : Φ 0 = 0 := by simp [hΦdef]
  have hneg : ∀ t, -2 * q t / a t < 0 := fun t =>
    div_neg_of_neg_of_pos (by linarith [hq0 t]) (ha0 t)
  have hΦanti : StrictAnti Φ :=
    strictAnti_of_deriv_neg (fun t => by rw [(hΦ t).deriv]; exact hneg t)
  have hdΨ : ∀ t, HasDerivAt (fun t => Φ t + 2 / m0 * Hf t) (-2 * q t / a t + 2 / m0 * q t) t :=
    fun t => (hΦ t).add ((hH t).const_mul (2 / m0))
  have hΨ : Monotone (fun t => Φ t + 2 / m0 * Hf t) :=
    monotone_of_deriv_nonneg (fun t => (hdΨ t).differentiableAt) (fun t => by
      rw [(hdΨ t).deriv]
      have h2 : q t / a t ≤ q t / m0 := div_le_div_of_nonneg_left (hq0 t).le hm (h1 t)
      have e : -2 * q t / a t = -2 * (q t / a t) := by ring
      have e' : 2 / m0 * q t = 2 * (q t / m0) := by ring
      rw [e, e']
      linarith)
  have hC : ∀ t, -C ≤ Hf t ∧ Hf t ≤ C := fun t => abs_le.mp (hB t)
  have hC0 : 0 ≤ C := le_trans (abs_nonneg _) (hB 0)
  have hkC : 0 ≤ 4 / m0 * C := by positivity
  have hlow : ∀ t, -(4 / m0 * C) ≤ Φ t := by
    intro t
    rcases le_total 0 t with ht | ht
    · have := hΨ ht
      simp only [hΦ0] at this
      have p1 := mul_nonneg hk.le (by linarith [(hC 0).1] : 0 ≤ Hf 0 + C)
      have p2 := mul_nonneg hk.le (by linarith [(hC t).2] : 0 ≤ C - Hf t)
      have e : 4 / m0 * C = 2 / m0 * C + 2 / m0 * C := by ring
      linarith
    · have := hΦanti.antitone ht
      linarith
  have hup : ∀ t, Φ t ≤ 4 / m0 * C := by
    intro t
    rcases le_total 0 t with ht | ht
    · have := hΦanti.antitone ht
      linarith
    · have := hΨ ht
      simp only [hΦ0] at this
      have p1 := mul_nonneg hk.le (by linarith [(hC 0).2] : 0 ≤ C - Hf 0)
      have p2 := mul_nonneg hk.le (by linarith [(hC t).1] : 0 ≤ Hf t + C)
      have e : 4 / m0 * C = 2 / m0 * C + 2 / m0 * C := by ring
      linarith
  have hbb : BddBelow (Set.range Φ) := ⟨-(4 / m0 * C), by rintro _ ⟨t, rfl⟩; exact hlow t⟩
  have hba : BddAbove (Set.range Φ) := ⟨4 / m0 * C, by rintro _ ⟨t, rfl⟩; exact hup t⟩
  have hT : Tendsto Φ atTop (𝓝 (⨅ t, Φ t)) := tendsto_atTop_ciInf hΦanti.antitone hbb
  have hBt : Tendsto Φ atBot (𝓝 (⨆ t, Φ t)) := tendsto_atBot_ciSup hΦanti.antitone hba
  have hF : ∀ l, HasDerivAt (fun l => Φ (τ l)) (-2 * q (τ l) / a (τ l) ^ 2) l := fun l => by
    have := (hΦ (τ l)).comp l (hτ l)
    refine this.congr_deriv ?_
    have := (ha0 (τ l)).ne'
    field_simp
  have hFtop : Tendsto (fun l => Φ (τ l)) atTop (𝓝 (⨅ t, Φ t)) := hT.comp htop
  have hFbot : Tendsto (fun l => Φ (τ l)) atBot (𝓝 (⨆ t, Φ t)) := hBt.comp hbot
  have hnp : ∀ l, -2 * q (τ l) / a (τ l) ^ 2 ≤ 0 := fun l =>
    (div_neg_of_neg_of_pos (by linarith [hq0 (τ l)]) (by have := ha0 (τ l); positivity)).le
  have hI1 : IntegrableOn (fun l => -2 * q (τ l) / a (τ l) ^ 2) (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonpos (hF 0).continuousAt.continuousWithinAt
      (fun x _ => hF x) (fun x _ => hnp x) hFtop
  have hG : ∀ l, HasDerivAt (fun l => -Φ (τ (-l))) (-2 * q (τ (-l)) / a (τ (-l)) ^ 2) l :=
    fun l => by
      have := ((hF (-l)).comp l (hasDerivAt_neg l)).neg
      refine this.congr_deriv ?_
      ring
  have hGtop : Tendsto (fun l => -Φ (τ (-l))) atTop (𝓝 (-(⨆ t, Φ t))) :=
    (hFbot.comp tendsto_neg_atTop_atBot).neg
  have hI2 : IntegrableOn (fun l => -2 * q (τ (-l)) / a (τ (-l)) ^ 2) (Set.Ioi 0) :=
    integrableOn_Ioi_deriv_of_nonpos (hG 0).continuousAt.continuousWithinAt
      (fun x _ => hG x) (fun x _ => hnp (-x)) hGtop
  have hI3 : IntegrableOn (fun l => -2 * q (τ l) / a (τ l) ^ 2) (Set.Iio 0) := by
    have := hI2.comp_neg
    simpa using this
  have hI4 : IntegrableOn (fun l => -2 * q (τ l) / a (τ l) ^ 2) (Set.Ici 0) :=
    hI1.congr_set_ae Ioi_ae_eq_Ici.symm
  have hint : Integrable (fun l => -2 * q (τ l) / a (τ l) ^ 2) := by
    have := hI3.union hI4
    rwa [Set.Iio_union_Ici, integrableOn_univ] at this
  refine ⟨hint, ?_⟩
  rw [integral_of_hasDerivAt_of_tendsto hF hint hFbot hFtop]
  have h1' : (⨅ t, Φ t) ≤ Φ 1 := ciInf_le hbb 1
  have h2' : Φ 0 ≤ ⨆ t, Φ t := le_ciSup hba 0
  have := hΦanti zero_lt_one
  linarith

/-! ### AdS₃-sliced metric: conformal flatness, the null geodesic, achronality -/

lemma confFlat_ads {b f : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
    (hf : ∀ t, HasDerivAt f (1 / b t) t) : ConfFlat (adsm b) := by
  have hfs : ContDiff ℝ ∞ f := by
    refine contDiff_infty_iff_deriv.2 ⟨fun t => (hf t).differentiableAt, ?_⟩
    rw [show deriv f = fun t => 1 / b t from funext fun t => (hf t).deriv]
    exact contDiff_const.div hb (fun t => (hpos t).ne')
  have hcd : ∀ t, HasDerivAt (fun s => Real.cos (f s)) (-Real.sin (f t) * (1 / b t)) t :=
    fun t => (Real.hasDerivAt_cos (f t)).comp t (hf t)
  have hsd : ∀ t, HasDerivAt (fun s => Real.sin (f s)) (Real.cos (f t) * (1 / b t)) t :=
    fun t => (Real.hasDerivAt_sin (f t)).comp t (hf t)
  refine ⟨lift2 b (fun w => (Real.exp w)⁻¹),
    fun x => ![x 0, Real.cos (f (x 1)) * Real.exp (x 2), Real.sin (f (x 1)) * Real.exp (x 2), x 3],
    fun x => mul_pos (hpos _) (inv_pos.mpr (Real.exp_pos _)),
    contDiff_lift2 hb (Real.contDiff_exp.inv (fun w => (Real.exp_pos w).ne')), ?_, ?_⟩
  · intro c
    fin_cases c
    · exact contDiff_coord 0
    · exact contDiff_lift2 (Real.contDiff_cos.comp hfs) Real.contDiff_exp
    · exact contDiff_lift2 (Real.contDiff_sin.comp hfs) Real.contDiff_exp
    · exact contDiff_coord 3
  · intro x i j
    have hne : b (x 1) ≠ 0 := (hpos _).ne'
    have hW : Real.exp (x 2) ≠ 0 := (Real.exp_pos _).ne'
    have hsc := Real.sin_sq_add_cos_sq (f (x 1))
    have pc : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.cos (f (y 1)) * Real.exp (y 2)) x =
        (if μ = 1 then -Real.sin (f (x 1)) * (1 / b (x 1)) else if μ = 2 then Real.cos (f (x 1))
          else 0) * Real.exp (x 2) := fun μ => by
      have h := congrFun (pd_lift2 (fun s => Real.cos (f s)) Real.exp μ) x
      simp only [lift2] at h
      refine Eq.trans h ?_
      fin_cases μ <;> simp [(hcd (x 1)).deriv, Real.deriv_exp]
    have ps : ∀ μ : Fin 4, pd μ (fun y : Pt => Real.sin (f (y 1)) * Real.exp (y 2)) x =
        (if μ = 1 then Real.cos (f (x 1)) * (1 / b (x 1)) else if μ = 2 then Real.sin (f (x 1))
          else 0) * Real.exp (x 2) := fun μ => by
      have h := congrFun (pd_lift2 (fun s => Real.sin (f s)) Real.exp μ) x
      simp only [lift2] at h
      refine Eq.trans h ?_
      fin_cases μ <;> simp [(hsd (x 1)).deriv, Real.deriv_exp]
    have hE : Ex (x 2) = ((Real.exp (x 2))⁻¹) ^ 2 := by rw [Ex_eq, Real.exp_neg]
    simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, pc, ps, pd_coord, adsm_apply, lift2]
    fin_cases i <;> fin_cases j <;>
      simp [gB, gE, Matrix.diagonal_apply, pd_coord, pc, ps, hE] <;> (try field_simp) <;>
      (try ring) <;> (first | linarith [hsc] | exact Or.inr trivial)

/-- The null geodesic of the AdS₃-sliced metric: `x¹ = s(l)`, `x⁰ = tan θ`, `x² = -log cos θ`,
`θ = f(s(l))`. -/
def gamA (f s : ℝ → ℝ) : ℝ → Pt :=
  fun l => ![Real.tan (f (s l)), s l, -Real.log (Real.cos (f (s l))), 0]

/-- Its velocity. -/
def kA (b f s : ℝ → ℝ) (l : ℝ) : Fin 4 → ℝ :=
  ![1 / (Real.cos (f (s l)) ^ 2 * b (s l) ^ 2), 1 / b (s l),
    Real.sin (f (s l)) / (Real.cos (f (s l)) * b (s l) ^ 2), 0]

lemma Ex_neg_log {c : ℝ} (hc : 0 < c) : Ex (-Real.log c) = c ^ 2 := by
  unfold Ex
  rw [show -2 * -Real.log c = Real.log c + Real.log c by ring, Real.exp_add, Real.exp_log hc]
  ring

section
variable {b f s : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hpos : ∀ t, 0 < b t)
  (hf : ∀ t, HasDerivAt f (1 / b t) t) (hcos : ∀ t, 0 < Real.cos (f t))
  (hs : ∀ l, HasDerivAt s (1 / b (s l)) l)
include hpos hf hcos hs

omit hcos in
lemma hasDerivAt_theta (l : ℝ) : HasDerivAt (fun l => f (s l)) (1 / b (s l) ^ 2) l :=
  ((hf (s l)).comp l (hs l)).congr_deriv (by
    have := (hpos (s l)).ne'
    field_simp)

lemma vel_gamA (l : ℝ) : vel (gamA f s) l = kA b f s l := by
  have hc := (hcos (s l)).ne'
  have hbn := (hpos (s l)).ne'
  have hθ := hasDerivAt_theta hpos hf hs l
  funext i
  fin_cases i
  · have h0 : HasDerivAt (fun l => Real.tan (f (s l)))
        (1 / Real.cos (f (s l)) ^ 2 * (1 / b (s l) ^ 2)) l :=
      HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.tan) l (Real.hasDerivAt_tan hc) hθ
    have h1 : HasDerivAt (fun l => Real.tan (f (s l)))
        (1 / (Real.cos (f (s l)) ^ 2 * b (s l) ^ 2)) l := h0.congr_deriv (by field_simp)
    exact h1.deriv
  · exact (hs l).deriv
  · have hcθ : HasDerivAt (fun l => Real.cos (f (s l)))
        (-Real.sin (f (s l)) * (1 / b (s l) ^ 2)) l :=
      HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.cos) l (Real.hasDerivAt_cos _) hθ
    have h1 : HasDerivAt (fun l => -Real.log (Real.cos (f (s l))))
        (Real.sin (f (s l)) / (Real.cos (f (s l)) * b (s l) ^ 2)) l :=
      ((hcθ.log hc).neg).congr_deriv (by field_simp)
    exact h1.deriv
  · exact deriv_const l 0

include hb in
lemma geodesic_gamA : IsCompleteGeodesic (adsm b) (gamA f s) := by
  intro l i
  have hc := (hcos (s l)).ne'
  have hbn := (hpos (s l)).ne'
  have hθ := hasDerivAt_theta hpos hf hs l
  have hEx : Ex (-Real.log (Real.cos (f (s l)))) = Real.cos (f (s l)) ^ 2 := Ex_neg_log (hcos _)
  have hsc := Real.sin_sq_add_cos_sq (f (s l))
  have hcθ : HasDerivAt (fun l => Real.cos (f (s l)))
      (-Real.sin (f (s l)) * (1 / b (s l) ^ 2)) l :=
    HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.cos) l (Real.hasDerivAt_cos _) hθ
  have hsθ : HasDerivAt (fun l => Real.sin (f (s l)))
      (Real.cos (f (s l)) * (1 / b (s l) ^ 2)) l :=
    HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.sin) l (Real.hasDerivAt_sin _) hθ
  have hbs : HasDerivAt (fun l => b (s l)) (hub b (s l) * b (s l) * (1 / b (s l))) l :=
    (hasDerivAt_a hb hpos (s l)).comp l (hs l)
  refine ⟨?_, ?_⟩
  · have hv := vel_gamA hpos hf hcos hs l
    fin_cases i
    · exact (HasDerivAt.comp (h := fun l => f (s l)) (h₂ := Real.tan) l
        (Real.hasDerivAt_tan hc) hθ).differentiableAt
    · exact (hs l).differentiableAt
    · exact ((hcθ.log hc).neg).differentiableAt
    · exact differentiableAt_const 0
  · have e : (fun l => vel (gamA f s) l i) = fun l => kA b f s l i := by
      funext l'
      rw [vel_gamA hpos hf hcos hs]
    rw [e, vel_gamA hpos hf hcos hs]
    simp only [gam_ads_apply hb hpos]
    fin_cases i
    · have h0 := ((hcθ.pow 2).mul (hbs.pow 2)).inv
        (mul_ne_zero (pow_ne_zero 2 hc) (pow_ne_zero 2 hbn))
      refine (h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kA]
      · simp [Fin.sum_univ_four, kA, gamA, GF, GG, hEx]
        field_simp
        ring
    · have h1 := hbs.inv hbn
      refine (h1.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kA]
      · simp [Fin.sum_univ_four, kA, gamA, GF, GG, hEx]
        field_simp
        clear hcθ hsθ hbs hθ hf hs hb hEx
        linear_combination (-(hub b (s l))) * hsc
    · have h2 := hsθ.div (hcθ.mul (hbs.pow 2)) (mul_ne_zero hc (pow_ne_zero 2 hbn))
      refine (h2.congr_of_eventuallyEq (Filter.Eventually.of_forall fun l' => ?_)).congr_deriv ?_
      · simp [kA]
      · simp [Fin.sum_univ_four, kA, gamA, GF, GG, hEx]
        field_simp
        clear hcθ hsθ hbs hθ hf hs hb hEx
        linear_combination (1 : ℝ) * hsc
    · refine (hasDerivAt_const l (0 : ℝ)).congr_deriv ?_
      simp [kA, gamA, GF, GG, Fin.sum_univ_four]

omit hb in
lemma null_gamA : IsNull (adsm b) (gamA f s) := by
  intro l
  have hc := (hcos (s l)).ne'
  have hbn := (hpos (s l)).ne'
  have hEx : Ex (-Real.log (Real.cos (f (s l)))) = Real.cos (f (s l)) ^ 2 := Ex_neg_log (hcos _)
  have hsc := Real.sin_sq_add_cos_sq (f (s l))
  rw [vel_gamA hpos hf hcos hs]
  refine ⟨fun h0 => ?_, ?_⟩
  · have := congrFun h0 1
    simp [kA, hbn] at this
  · rw [adsm_quad]
    simp [kA, gamA, hEx]
    field_simp
    clear hf hs hEx
    linear_combination (1 : ℝ) * hsc

include hb in
lemma along_ein_gamA (l : ℝ) :
    along (Ein (adsm b)) (gamA f s) l
      = -2 * (deriv (hub b) (s l) - 1 / b (s l) ^ 2) / b (s l) ^ 2 := by
  have hc := (hcos (s l)).ne'
  have hbn := (hpos (s l)).ne'
  have hEx : Ex (-Real.log (Real.cos (f (s l)))) = Real.cos (f (s l)) ^ 2 := Ex_neg_log (hcos _)
  have hsc := Real.sin_sq_add_cos_sq (f (s l))
  rw [ein_ads_eq_diag hb hpos]
  unfold along
  rw [vel_gamA hpos hf hcos hs, diagA_quad]
  simp [kA, gamA, hEx, sigE, piE]
  field_simp
  clear hf hs hEx hb
  linear_combination (3 * hub b (s l) ^ 2 * b (s l) ^ 2 + 2 * deriv (hub b) (s l) * b (s l) ^ 2 + 1) * hsc

end

/-- Achronality of the null geodesic of the AdS₃-sliced metric: in the conformal Minkowski
coordinates it is the straight null line `Y = T`, `X = 1`, and `e^{x²} sin f(x¹) − x⁰` strictly
decreases along almost-everywhere timelike future-directed curves. -/
lemma achronal_ads {b f s : ℝ → ℝ} {Kf : NNReal} (hpos : ∀ t, 0 < b t)
    (hf : ∀ t, HasDerivAt f (1 / b t) t) (hL : LipschitzWith Kf f)
    (hcos : ∀ t, 0 < Real.cos (f t)) : Achronal (adsm b) (gamA f s) := by
  rintro c s₁ s₂ hlt ⟨hac, htl⟩ ⟨⟨l₁, e₁⟩, ⟨l₂, e₂⟩⟩
  have h1 : AbsolutelyContinuousOnInterval (fun s => Real.sin (f (c s 1))) s₁ s₂ :=
    (Real.lipschitzWith_sin.comp hL).comp_absolutelyContinuousOnInterval (hac 1)
  obtain ⟨M, hM⟩ := (isCompact_uIcc (a := s₁) (b := s₂)).bddAbove_image (hac 2).continuousOn
  have hLipE : LipschitzOnWith ⟨Real.exp M, (Real.exp_pos M).le⟩ Real.exp (Set.Iic M) := by
    refine Convex.lipschitzOnWith_of_nnnorm_deriv_le
      (fun x _ => Real.differentiableAt_exp) (fun x hx => ?_) (convex_Iic M)
    rw [Real.deriv_exp]
    have h3 : ‖Real.exp x‖ ≤ Real.exp M := by
      rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos x)]
      exact Real.exp_le_exp.mpr hx
    exact_mod_cast h3
  have h2 : AbsolutelyContinuousOnInterval (fun s => Real.exp (c s 2)) s₁ s₂ :=
    hLipE.comp_absolutelyContinuousOnInterval
      (fun u hu => hM (Set.mem_image_of_mem _ hu)) (hac 2)
  have hFac : AbsolutelyContinuousOnInterval
      (fun s => Real.exp (c s 2) * Real.sin (f (c s 1)) - c s 0) s₁ s₂ :=
    (h2.fun_mul h1).sub (hac 0)
  have hneg : ∀ᵐ u : ℝ, u ∈ Set.Icc s₁ s₂ →
      deriv (fun s => Real.exp (c s 2) * Real.sin (f (c s 1)) - c s 0) u < 0 := by
    filter_upwards [htl, (hac 0).ae_differentiableAt, (hac 1).ae_differentiableAt,
      (hac 2).ae_differentiableAt] with u hu d0 d1 d2 huI
    have huU : u ∈ Set.uIcc s₁ s₂ := by rw [Set.uIcc_of_le hlt.le]; exact huI
    obtain ⟨hv0, hm⟩ := hu huI
    have D0 := (d0 huU).hasDerivAt
    have D1 := (d1 huU).hasDerivAt
    have D2 := (d2 huU).hasDerivAt
    have Dsin : HasDerivAt (fun s => Real.sin (f (c s 1)))
        (Real.cos (f (c u 1)) * (1 / b (c u 1) * deriv (fun s => c s 1) u)) u :=
      HasDerivAt.comp (h := fun s => f (c s 1)) (h₂ := Real.sin) u (Real.hasDerivAt_sin _)
        (HasDerivAt.comp (h := fun s => c s 1) (h₂ := f) u (hf (c u 1)) D1)
    have Dexp : HasDerivAt (fun s => Real.exp (c s 2))
        (Real.exp (c u 2) * deriv (fun s => c s 2) u) u :=
      HasDerivAt.comp (h := fun s => c s 2) (h₂ := Real.exp) u (Real.hasDerivAt_exp _) D2
    have hF : HasDerivAt (fun s => Real.exp (c s 2) * Real.sin (f (c s 1)) - c s 0)
        (Real.exp (c u 2) * deriv (fun s => c s 2) u * Real.sin (f (c u 1))
          + Real.exp (c u 2) * (Real.cos (f (c u 1)) * (1 / b (c u 1) * deriv (fun s => c s 1) u))
          - deriv (fun s => c s 0) u) u := (Dexp.mul Dsin).sub D0
    rw [hF.deriv]
    rw [adsm_quad] at hm
    have hB : 0 < b (c u 1) := hpos _
    have hW : 0 < Real.exp (c u 2) := Real.exp_pos _
    have hEW : Ex (c u 2) * Real.exp (c u 2) ^ 2 = 1 := by
      rw [Ex_eq, Real.exp_neg]
      field_simp
    have hsc := Real.sin_sq_add_cos_sq (f (c u 1))
    set v0 := deriv (fun s => c s 0) u with hv0d
    set v1 := deriv (fun s => c s 1) u with hv1d
    set v2 := deriv (fun s => c s 2) u with hv2d
    set sn := Real.sin (f (c u 1))
    set cs := Real.cos (f (c u 1))
    set W := Real.exp (c u 2)
    set B := b (c u 1)
    set E := Ex (c u 2)
    have hv0' : 0 < v0 := hv0
    have hm' : -(B ^ 2 * E * v0 ^ 2) + v1 ^ 2 + B ^ 2 * v2 ^ 2 + B ^ 2 * E * vel c u 3 ^ 2 < 0 := hm
    have hm2 : v1 ^ 2 + B ^ 2 * v2 ^ 2 < B ^ 2 * E * v0 ^ 2 := by
      have : 0 ≤ B ^ 2 * E * vel c u 3 ^ 2 :=
        mul_nonneg (mul_nonneg (sq_nonneg _) (Ex_pos _).le) (sq_nonneg _)
      linarith
    -- with `w = v1 / B`: `W² (w² + v2²) < v0²`
    have hw : (v1 / B) ^ 2 + v2 ^ 2 < E * v0 ^ 2 := by
      have e : (v1 / B) ^ 2 + v2 ^ 2 = (v1 ^ 2 + B ^ 2 * v2 ^ 2) / B ^ 2 := by field_simp
      rw [e, div_lt_iff₀ (by positivity)]
      linarith
    have hw2 : W ^ 2 * ((v1 / B) ^ 2 + v2 ^ 2) < v0 ^ 2 := by
      have := mul_lt_mul_of_pos_left hw (by positivity : 0 < W ^ 2)
      have e : W ^ 2 * (E * v0 ^ 2) = v0 ^ 2 := by
        rw [← mul_assoc, mul_comm (W ^ 2) E, hEW, one_mul]
      linarith
    have hCS : (v2 * sn + v1 / B * cs) ^ 2 ≤ (v1 / B) ^ 2 + v2 ^ 2 := by
      nlinarith [sq_nonneg (v2 * cs - v1 / B * sn)]
    have key : W * (v2 * sn + v1 / B * cs) < v0 := by
      by_contra hge
      have hge := not_lt.mp hge
      have h3 : v0 ^ 2 ≤ (W * (v2 * sn + v1 / B * cs)) ^ 2 := pow_le_pow_left₀ hv0'.le hge 2
      have h4 : (W * (v2 * sn + v1 / B * cs)) ^ 2 ≤ W ^ 2 * ((v1 / B) ^ 2 + v2 ^ 2) := by
        rw [mul_pow]
        exact mul_le_mul_of_nonneg_left hCS (sq_nonneg _)
      linarith
    have e3 : W * v2 * sn + W * (cs * (1 / B * v1)) - v0
        = W * (v2 * sn + v1 / B * cs) - v0 := by ring
    rw [e3]
    linarith
  have hlt' := ac_lt hlt hFac hneg
  have hend : ∀ l, Real.exp (gamA f s l 2) * Real.sin (f (gamA f s l 1)) - gamA f s l 0 = 0 := by
    intro l
    have hc := hcos (s l)
    have e0 : gamA f s l 0 = Real.tan (f (s l)) := rfl
    have e1' : gamA f s l 1 = s l := rfl
    have e2' : gamA f s l 2 = -Real.log (Real.cos (f (s l))) := rfl
    rw [e0, e1', e2', Real.exp_neg, Real.exp_log hc, Real.tan_eq_sin_div_cos]
    field_simp
    ring
  have z1 : Real.exp (c s₁ 2) * Real.sin (f (c s₁ 1)) - c s₁ 0 = 0 := by
    rw [← e₁]; exact hend l₁
  have z2 : Real.exp (c s₂ 2) * Real.sin (f (c s₂ 1)) - c s₂ 0 = 0 := by
    rw [← e₂]; exact hend l₂
  simp only [z1, z2, lt_self_iff_false] at hlt'

/-- An AdS₃-sliced chart with `b ≥ m₀ > 0`, `Y = K' − 1/b² > 0` with bounded primitive, and a
conformal angle `f` with `cos f > 0`, whose Einstein tensor is admitted by `T`, refutes
`MC[T, A_true]`. -/
lemma ads_counter {b f Hf : ℝ → ℝ} {m0 C : ℝ} {Kf : NNReal} (hb : ContDiff ℝ ∞ b) (hm : 0 < m0)
    (h1 : ∀ t, m0 ≤ b t) (hf : ∀ t, HasDerivAt f (1 / b t) t) (hL : LipschitzWith Kf f)
    (hcos : ∀ t, 0 < Real.cos (f t))
    (hq0 : ∀ t, 0 < deriv (hub b) t - 1 / b t ^ 2)
    (hH : ∀ t, HasDerivAt Hf (deriv (hub b) t - 1 / b t ^ 2) t) (hB : ∀ t, |Hf t| ≤ C)
    (T : MatterLaw) (hmem : Ein (adsm b) ∈ T (adsm b)) : ¬ MC T A_true := by
  have hpos : ∀ t, 0 < b t := fun t => lt_of_lt_of_le hm (h1 t)
  obtain ⟨s, hs, htop, hbot⟩ := exists_tau' hb.continuous hm h1
  have hqc : Continuous (fun t => deriv (hub b) t - 1 / b t ^ 2) :=
    ((contDiff_infty_iff_deriv.1 (hub_contDiff hb hpos)).2).continuous.sub
      (continuous_const.div (hb.continuous.pow 2) (fun t => pow_ne_zero 2 (hpos t).ne'))
  have hal : along (Ein (adsm b)) (gamA f s)
      = fun l => -2 * (deriv (hub b) (s l) - 1 / b (s l) ^ 2) / b (s l) ^ 2 :=
    funext fun l => along_ein_gamA hb hpos hf hcos hs l
  obtain ⟨hint, hneg⟩ := anec_neg_of_profile' hb.continuous hm h1 hqc hq0 hH hB hs htop hbot
  intro hMC
  have := hMC (adsm b) (Ein (adsm b)) _ (isSpacetime_ads hb hpos) hmem (fun x i j => rfl) trivial
    (geodesic_gamA hb hpos hf hcos hs) (null_gamA hpos hf hcos hs)
    (achronal_ads hpos hf hL hcos) (by rw [hal]; exact hint)
  unfold anec at this
  rw [hal] at this
  linarith

/-! ### The profile `b = b₀ cosh(c x¹)` on the AdS₃-sliced metric -/

def bA (b0 c : ℝ) : ℝ → ℝ := fun s => b0 * Real.cosh (c * s)

/-- Conformal angle `f = arctan(sinh(c s)) / (c b₀)`, `f' = 1/b`. -/
def fA (b0 c : ℝ) : ℝ → ℝ := fun t => Real.arctan (Real.sinh (c * t)) / c / b0

lemma bA_contDiff (b0 c : ℝ) : ContDiff ℝ ∞ (bA b0 c) := contDiff_const.mul (contDiff_cosh_mul c)

lemma bA_ge {b0 : ℝ} (hb0 : 0 < b0) (c t : ℝ) : b0 ≤ bA b0 c t := by
  unfold bA
  nlinarith [Real.one_le_cosh (c * t)]

lemma hub_bA {b0 : ℝ} (hb0 : b0 ≠ 0) (c : ℝ) : hub (bA b0 c) = fun s => c * Th c s := by
  funext t
  have hc' : Real.cosh (c * t) ≠ 0 := (Real.cosh_pos _).ne'
  have hd : HasDerivAt (bA b0 c) (b0 * (Real.sinh (c * t) * c)) t :=
    (hasDerivAt_cosh_mul c t).const_mul b0
  simp only [hub, hd.deriv, bA, Th]
  field_simp

lemma u_bA {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    1 / bA b0 c t ^ 2 = 1 / b0 ^ 2 * (1 - Th c t ^ 2) := by
  have hc' : Real.cosh (c * t) ≠ 0 := (Real.cosh_pos _).ne'
  rw [one_sub_Th_sq]
  unfold bA
  field_simp

lemma NA_bA (α β : ℝ) {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    rA α β (bA b0 c) t - qA α β (bA b0 c) t = (1 - Th c t ^ 2) *
      ((1 - Th c t ^ 2) * (-2 * (c ^ 2 - 1 / b0 ^ 2)
          * (2 * (1 / b0 ^ 2) * (α + β) + 4 * α * c ^ 2 + 1))
        + Th c t ^ 2 * (2 * (c ^ 2 - 1 / b0 ^ 2) * (2 * c ^ 2 * (α - β) - 1))) := by
  simp only [rA, qA, piE, sigE, h1A, h1A1, h3A, hub_bA hb0, d1_aP, d2_aP, d3_aP, u_bA hb0]
  ring

lemma qA_bA (α β : ℝ) {b0 : ℝ} (hb0 : b0 ≠ 0) (c t : ℝ) :
    -(qA α β (bA b0 c) t) =
      ((1 / b0 ^ 2) ^ 2 * (α + β) + 4 * (1 / b0 ^ 2) * c ^ 2 * (α - β) - 1 / b0 ^ 2
          - 5 * α * (c ^ 2) ^ 2 - 2 * c ^ 2) * (1 - Th c t ^ 2) ^ 2
      + (2 * (1 / b0 ^ 2) * c ^ 2 * (α - β) - 1 / b0 ^ 2 - 2 * α * (c ^ 2) ^ 2
          - 4 * β * (c ^ 2) ^ 2 - 5 * c ^ 2) * (Th c t ^ 2 * (1 - Th c t ^ 2))
      + (-3 * c ^ 2 * (β * c ^ 2 + 1)) * (Th c t ^ 2) ^ 2 := by
  simp only [qA, sigE, h1A, h3A, hub_bA hb0, d1_aP, d2_aP, d3_aP, u_bA hb0]
  ring


end MasterConjecture
