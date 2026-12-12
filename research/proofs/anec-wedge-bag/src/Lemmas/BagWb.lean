import Mathlib
import Lemmas.BagGeo

open Real MeasureTheory
open scoped ContDiff

noncomputable section
namespace MasterConjecture

/-! ## H7. C3: the radial coefficients of the bag in terms of the K1 jet polynomials -/

section C3

/-- K1's polynomials, `z⁴ N_F`, `z⁴ E`, `z² Y` in the 3-jet of the potential (copied from
`anec-wedge-bag-k1`, statement-level identical). -/
def PhiN (r z F0 F1 F2 F3 : ℝ) : ℝ :=
  96 * F0 ^ 2 - 72 * F0 * F1 * z - 8 * F0 * F2 * z ^ 2 + 8 * F0 * F3 * z ^ 3 - 2 * F0 * z ^ 2
    - 128 * F0 + 12 * F1 ^ 2 * z ^ 2 + 4 * F1 * F2 * z ^ 3 + F1 * z ^ 3 + 56 * F1 * z
    + 8 * F2 * z ^ 2 - 8 * F3 * z ^ 3 + r * (32 * F0 ^ 2 - 16 * F0 * F1 * z)

def PhiE (r z F0 F1 F2 F3 : ℝ) : ℝ :=
  24 * F0 ^ 2 - 48 * F0 * F1 * z + 16 * F0 * F2 * z ^ 2 + 8 * F0 * F3 * z ^ 3 + F0 * z ^ 2
    - 32 * F0 + 6 * F1 ^ 2 * z ^ 2 + 4 * F1 * F2 * z ^ 3 + F1 * z ^ 3 + 32 * F1 * z
    - 16 * F2 * z ^ 2 - 8 * F3 * z ^ 3 + r * (8 * F0 ^ 2 - 16 * F0 * F1 * z)

def PhiY (z F0 F1 : ℝ) : ℝ := F0 - z * F1 / 2

/-- ζ-derivatives of `V` from the potential: `V' = -F'(Z)Z/2` and its derivatives. -/
def vV1 (Z F1 : ℝ) : ℝ := -F1 * Z / 2
def vV2 (Z V F1 F2 : ℝ) : ℝ := -(F2 * Z + F1) * V * Z / 2
def vV3 (Z V F1 F2 F3 : ℝ) : ℝ :=
  -((F3 * V * Z ^ 2 + 2 * F2 * V * Z) * V * Z + (F2 * Z + F1) * Z * vV1 Z F1
    + (F2 * Z + F1) * V ^ 2 * Z) / 2

/-- σ-jets of `W = log Z - ζ`, `ζ = log σ / 2`, from the ζ-jets of `V`. -/
def dW1 (s V : ℝ) : ℝ := (V - 1) / (2 * s)
def dW2 (s V V1 : ℝ) : ℝ := (V1 - 2 * (V - 1)) / (4 * s ^ 2)
def dW3 (s V V1 V2 : ℝ) : ℝ := (V2 - 6 * V1 + 8 * V - 8) / (8 * s ^ 3)
def dW4 (s V V1 V2 V3 : ℝ) : ℝ := (V3 - 12 * V2 + 44 * V1 - 48 * V + 48) / (16 * s ^ 4)

lemma c3_alg {W : ℝ → ℝ} {r s Z V F1 F2 F3 : ℝ} (hs : s ≠ 0) (hZ : Z ≠ 0)
    (he : Real.exp (-(2 * W s)) = s / Z ^ 2)
    (h1 : iteratedDeriv 1 W s = dW1 s V)
    (h2 : iteratedDeriv 2 W s = dW2 s V (vV1 Z F1))
    (h3 : iteratedDeriv 3 W s = dW3 s V (vV1 Z F1) (vV2 Z V F1 F2))
    (h4 : iteratedDeriv 4 W s = dW4 s V (vV1 Z F1) (vV2 Z V F1 F2) (vV3 Z V F1 F2 F3)) :
    Pr (-8) (8 * r) W s = -(PhiE r Z (1 - V ^ 2) F1 F2 F3) / Z ^ 4 ∧
    Qr (-8) (8 * r) W s = PhiN r Z (1 - V ^ 2) F1 F2 F3 / (s ^ 2 * Z ^ 2) ∧
    Br W s = -(2 * PhiY Z (1 - V ^ 2) F1) / s ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold Pr H1A H3A radEA radh1a radh3a
    rw [he, h1, h2, h3, h4]
    unfold PhiE dW1 dW2 dW3 dW4 vV3 vV2 vV1
    field_simp
    ring
  · unfold Qr H1B H3B radEB radh1b radh3b
    rw [he, h1, h2, h3, h4]
    unfold PhiN dW1 dW2 dW3 dW4 vV3 vV2 vV1
    field_simp
    ring
  · unfold Br
    rw [h1, h2]
    unfold PhiY dW1 dW2 vV1
    field_simp
    ring

end C3

/-! ## H8. Jets of the exterior profile `W = log Z(ζ) - ζ`, `ζ = log σ / 2` -/

section Jets
open Filter Topology

lemma iterD_succ_of_eqOn {f g : ℝ → ℝ} {k : ℕ} {U : Set ℝ} (hU : IsOpen U)
    (h : ∀ t ∈ U, iteratedDeriv k f t = g t) {σ : ℝ} (hσ : σ ∈ U) {d : ℝ}
    (hg : HasDerivAt g d σ) : iteratedDeriv (k + 1) f σ = d := by
  rw [iteratedDeriv_succ]
  have e : iteratedDeriv k f =ᶠ[𝓝 σ] g := eventually_of_mem (hU.mem_nhds hσ) h
  rw [e.deriv_eq, hg.deriv]

def Lz (t : ℝ) : ℝ := Real.log t / 2

lemma hasDerivAt_Lz {t : ℝ} (ht : 0 < t) : HasDerivAt Lz (1 / (2 * t)) t := by
  have h := (Real.hasDerivAt_log ht.ne').div_const 2
  unfold Lz; convert h using 1; field_simp

def Wext (Z : ℝ → ℝ) (t : ℝ) : ℝ := Real.log (Z (Lz t)) - Lz t

/-- Generic jets: `Z' = V Z`, `Z > 0`, `V` smooth. -/
lemma Wext_jets {Z V : ℝ → ℝ} (hV : ContDiff ℝ ∞ V) (hZp : ∀ ζ, 0 < Z ζ)
    (hZ : ∀ ζ, HasDerivAt Z (V ζ * Z ζ) ζ) {σ : ℝ} (hσ : 0 < σ) :
    iteratedDeriv 1 (Wext Z) σ = dW1 σ (V (Lz σ)) ∧
    iteratedDeriv 2 (Wext Z) σ = dW2 σ (V (Lz σ)) (iteratedDeriv 1 V (Lz σ)) ∧
    iteratedDeriv 3 (Wext Z) σ = dW3 σ (V (Lz σ)) (iteratedDeriv 1 V (Lz σ)) (iteratedDeriv 2 V (Lz σ)) ∧
    iteratedDeriv 4 (Wext Z) σ = dW4 σ (V (Lz σ)) (iteratedDeriv 1 V (Lz σ)) (iteratedDeriv 2 V (Lz σ))
      (iteratedDeriv 3 V (Lz σ)) := by
  have hVk : ∀ k t, HasDerivAt (fun t => iteratedDeriv k V (Lz t)) (iteratedDeriv (k + 1) V (Lz t) * (1 / (2 * t))) t →
      True := fun _ _ _ => trivial
  have hcomp : ∀ k t, 0 < t →
      HasDerivAt (fun t => iteratedDeriv k V (Lz t)) (iteratedDeriv (k + 1) V (Lz t) * (1 / (2 * t))) t :=
    fun k t ht => (rad_hasDerivAt_iter hV k (Lz t)).comp t (hasDerivAt_Lz ht)
  have hV0 : ∀ t, iteratedDeriv 0 V t = V t := fun t => by simp
  have hV1 : ∀ t, iteratedDeriv 1 V t = deriv V t := fun t => by simp
  -- first derivative
  have d1 : ∀ t ∈ Set.Ioi (0:ℝ), iteratedDeriv 1 (Wext Z) t = dW1 t (V (Lz t)) := by
    intro t ht
    have ht : 0 < t := ht
    rw [iteratedDeriv_one]
    have h1 : HasDerivAt (fun t => Z (Lz t)) (V (Lz t) * Z (Lz t) * (1 / (2 * t))) t :=
      (hZ (Lz t)).comp t (hasDerivAt_Lz ht)
    have h2 : HasDerivAt (fun t => Real.log (Z (Lz t)) - Lz t) _ t :=
      (h1.log (hZp _).ne').sub (hasDerivAt_Lz ht)
    show deriv (fun t => Real.log (Z (Lz t)) - Lz t) t = _
    rw [h2.deriv]
    unfold dW1
    have := (hZp (Lz t)).ne'
    field_simp
  have g1 : ∀ t, 0 < t → HasDerivAt (fun t => dW1 t (V (Lz t)))
      (dW2 t (V (Lz t)) (iteratedDeriv 1 V (Lz t))) t := fun t ht => by
    have h := hcomp 0 t ht
    simp only [zero_add, hV0] at h
    have h' : HasDerivAt (fun t => V (Lz t)) (iteratedDeriv 1 V (Lz t) * (1 / (2 * t))) t := by
      have e : (fun t => iteratedDeriv 0 V (Lz t)) = fun t => V (Lz t) := by funext t; simp
      simpa [e] using h
    have h2 := (h'.sub_const 1).div ((hasDerivAt_id' t).const_mul 2) (by positivity)
    unfold dW1; unfold dW2
    convert h2 using 1
    field_simp
    ring
  have d2 : ∀ t ∈ Set.Ioi (0:ℝ), iteratedDeriv 2 (Wext Z) t = dW2 t (V (Lz t)) (iteratedDeriv 1 V (Lz t)) :=
    fun t ht => iterD_succ_of_eqOn isOpen_Ioi d1 ht (g1 t ht)
  have g2 : ∀ t, 0 < t → HasDerivAt (fun t => dW2 t (V (Lz t)) (iteratedDeriv 1 V (Lz t)))
      (dW3 t (V (Lz t)) (iteratedDeriv 1 V (Lz t)) (iteratedDeriv 2 V (Lz t))) t := fun t ht => by
    have hA : HasDerivAt (fun t => V (Lz t)) (iteratedDeriv 1 V (Lz t) * (1 / (2 * t))) t := by
      have h := hcomp 0 t ht
      have e : (fun t => iteratedDeriv 0 V (Lz t)) = fun t => V (Lz t) := by funext t; simp
      simpa [e] using h
    have hB := hcomp 1 t ht
    have h2 : HasDerivAt (fun t => (iteratedDeriv 1 V (Lz t) - 2 * (V (Lz t) - 1)) / (4 * t ^ 2)) _ t :=
      ((hB.sub ((hA.sub_const 1).const_mul 2))).div ((hasDerivAt_pow 2 t).const_mul 4) (by positivity)
    unfold dW2 dW3
    refine h2.congr_deriv ?_
    simp only [Nat.reduceAdd, Pi.sub_apply, Pi.add_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]
    field_simp
    ring
  have d3 : ∀ t ∈ Set.Ioi (0:ℝ), iteratedDeriv 3 (Wext Z) t
      = dW3 t (V (Lz t)) (iteratedDeriv 1 V (Lz t)) (iteratedDeriv 2 V (Lz t)) :=
    fun t ht => iterD_succ_of_eqOn isOpen_Ioi d2 ht (g2 t ht)
  have g3 : ∀ t, 0 < t → HasDerivAt
      (fun t => dW3 t (V (Lz t)) (iteratedDeriv 1 V (Lz t)) (iteratedDeriv 2 V (Lz t)))
      (dW4 t (V (Lz t)) (iteratedDeriv 1 V (Lz t)) (iteratedDeriv 2 V (Lz t))
        (iteratedDeriv 3 V (Lz t))) t := fun t ht => by
    have hA : HasDerivAt (fun t => V (Lz t)) (iteratedDeriv 1 V (Lz t) * (1 / (2 * t))) t := by
      have h := hcomp 0 t ht
      have e : (fun t => iteratedDeriv 0 V (Lz t)) = fun t => V (Lz t) := by funext t; simp
      simpa [e] using h
    have hB := hcomp 1 t ht
    have hC := hcomp 2 t ht
    have h2 : HasDerivAt (fun t => (iteratedDeriv 2 V (Lz t) - 6 * iteratedDeriv 1 V (Lz t)
        + 8 * V (Lz t) - 8) / (8 * t ^ 3)) _ t :=
      ((((hC.sub (hB.const_mul 6)).add (hA.const_mul 8)).sub_const 8)).div
        ((hasDerivAt_pow 3 t).const_mul 8) (by positivity)
    unfold dW3 dW4
    refine h2.congr_deriv ?_
    simp only [Nat.reduceAdd, Pi.sub_apply, Pi.add_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one]
    field_simp
    ring
  exact ⟨d1 σ hσ, d2 σ hσ, d3 σ hσ, iterD_succ_of_eqOn isOpen_Ioi d3 hσ (g3 σ hσ)⟩

end Jets

section VJets
open Filter Topology

lemma Vjets_of_ode {Z V F : ℝ → ℝ} (hV : ContDiff ℝ ∞ V) (hF : ContDiff ℝ ∞ F)
    (hZ : ∀ ζ, HasDerivAt Z (V ζ * Z ζ) ζ) {O : Set ℝ} (hO : IsOpen O)
    (hode : ∀ η ∈ O, HasDerivAt V (-iteratedDeriv 1 F (Z η) * Z η / 2) η) {ζ : ℝ} (hζ : ζ ∈ O) :
    iteratedDeriv 1 V ζ = vV1 (Z ζ) (iteratedDeriv 1 F (Z ζ)) ∧
    iteratedDeriv 2 V ζ = vV2 (Z ζ) (V ζ) (iteratedDeriv 1 F (Z ζ)) (iteratedDeriv 2 F (Z ζ)) ∧
    iteratedDeriv 3 V ζ = vV3 (Z ζ) (V ζ) (iteratedDeriv 1 F (Z ζ)) (iteratedDeriv 2 F (Z ζ))
      (iteratedDeriv 3 F (Z ζ)) := by
  have hFk : ∀ k η, HasDerivAt (fun η => iteratedDeriv k F (Z η))
      (iteratedDeriv (k + 1) F (Z η) * (V η * Z η)) η :=
    fun k η => (rad_hasDerivAt_iter hF k (Z η)).comp η (hZ η)
  have d1 : ∀ η ∈ O, iteratedDeriv 1 V η = vV1 (Z η) (iteratedDeriv 1 F (Z η)) := fun η hη => by
    rw [iteratedDeriv_one, (hode η hη).deriv]; unfold vV1; ring
  have g1 : ∀ η ∈ O, HasDerivAt (fun η => vV1 (Z η) (iteratedDeriv 1 F (Z η)))
      (vV2 (Z η) (V η) (iteratedDeriv 1 F (Z η)) (iteratedDeriv 2 F (Z η))) η := fun η _ => by
    have h : HasDerivAt (fun η => -iteratedDeriv 1 F (Z η) * Z η / 2) _ η :=
      (((hFk 1 η).neg).mul (hZ η)).div_const 2
    unfold vV1 vV2
    refine h.congr_deriv ?_
    simp only [Nat.reduceAdd, Pi.neg_apply, Pi.add_apply, Pi.mul_apply]
    ring
  have d2 : ∀ η ∈ O, iteratedDeriv 2 V η
      = vV2 (Z η) (V η) (iteratedDeriv 1 F (Z η)) (iteratedDeriv 2 F (Z η)) :=
    fun η hη => iterD_succ_of_eqOn hO d1 hη (g1 η hη)
  have g2 : ∀ η ∈ O, HasDerivAt
      (fun η => vV2 (Z η) (V η) (iteratedDeriv 1 F (Z η)) (iteratedDeriv 2 F (Z η)))
      (vV3 (Z η) (V η) (iteratedDeriv 1 F (Z η)) (iteratedDeriv 2 F (Z η))
        (iteratedDeriv 3 F (Z η))) η := fun η hη => by
    have h : HasDerivAt (fun η => -(iteratedDeriv 2 F (Z η) * Z η + iteratedDeriv 1 F (Z η))
        * V η * Z η / 2) _ η :=
      ((((((hFk 2 η).mul (hZ η)).add (hFk 1 η)).neg).mul (hode η hη)).mul (hZ η)).div_const 2
    unfold vV2 vV3 vV1
    refine h.congr_deriv ?_
    simp only [Nat.reduceAdd, Pi.neg_apply, Pi.add_apply, Pi.mul_apply]
    ring
  exact ⟨d1 ζ hζ, d2 ζ hζ, iterD_succ_of_eqOn hO d2 hζ (g2 ζ hζ)⟩

end VJets

/-! ## H9. The bag profile `Wb` on `(-1, ∞)`: de Sitter cap + exterior -/

section WbSec
open Filter Topology

lemma c3_ds {W : ℝ → ℝ} {r ε s : ℝ} (hs : s + 1 ≠ 0)
    (he : Real.exp (-(2 * W s)) = ε * (s + 1) ^ 2 / 4)
    (h1 : iteratedDeriv 1 W s = -1 / (s + 1)) (h2 : iteratedDeriv 2 W s = 1 / (s + 1) ^ 2)
    (h3 : iteratedDeriv 3 W s = -2 / (s + 1) ^ 3) (h4 : iteratedDeriv 4 W s = 6 / (s + 1) ^ 4) :
    Pr (-8) (8 * r) W s = 3 * ε * (8 * ε * r - 1) ∧ Qr (-8) (8 * r) W s = 0 ∧ Br W s = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold Pr H1A H3A radEA radh1a radh3a
    rw [he, h1, h2, h3, h4]; field_simp; ring
  · unfold Qr H1B H3B radEB radh1b radh3b
    rw [he, h1, h2, h3, h4]; field_simp; ring
  · unfold Br; rw [h1, h2]; field_simp; ring

lemma iterD_congr {f g : ℝ → ℝ} {x : ℝ} (h : f =ᶠ[𝓝 x] g) :
    ∀ k, iteratedDeriv k f =ᶠ[𝓝 x] iteratedDeriv k g := by
  intro k
  induction k with
  | zero => simpa using h
  | succ k ih =>
    rw [iteratedDeriv_succ, iteratedDeriv_succ]
    exact ih.deriv

def Wds (R σ : ℝ) : ℝ := -Real.log ((σ + 1) / (2 * R))

lemma Wds_jets {R σ : ℝ} (hR : 0 < R) (hσ : -1 < σ) :
    iteratedDeriv 1 (Wds R) σ = -1 / (σ + 1) ∧ iteratedDeriv 2 (Wds R) σ = 1 / (σ + 1) ^ 2 ∧
    iteratedDeriv 3 (Wds R) σ = -2 / (σ + 1) ^ 3 ∧ iteratedDeriv 4 (Wds R) σ = 6 / (σ + 1) ^ 4 := by
  have hO : IsOpen (Set.Ioi (-1 : ℝ)) := isOpen_Ioi
  have d1 : ∀ t ∈ Set.Ioi (-1 : ℝ), iteratedDeriv 1 (Wds R) t = -1 / (t + 1) := fun t ht => by
    have ht : 0 < t + 1 := by have : -1 < t := ht; linarith
    rw [iteratedDeriv_one]
    have h : HasDerivAt (fun t => -Real.log ((t + 1) / (2 * R))) _ t :=
      ((((hasDerivAt_id' t).add_const 1).div_const (2 * R)).log (by positivity)).neg
    show deriv (fun t => -Real.log ((t + 1) / (2 * R))) t = _
    rw [h.deriv]; field_simp
  have g : ∀ (c : ℝ) (k : ℕ) (t : ℝ), 0 < t + 1 →
      HasDerivAt (fun t => c / (t + 1) ^ k) (-(c * k) / (t + 1) ^ (k + 1)) t := fun c k t ht => by
    have h := (hasDerivAt_const t c).div (((hasDerivAt_id' t).add_const 1).pow k)
      (pow_ne_zero k ht.ne')
    refine h.congr_deriv ?_
    rcases k with _ | k
    · simp
    · simp only [Pi.pow_apply, id, Nat.cast_add, Nat.cast_one, Nat.add_sub_cancel]
      field_simp
      ring
  have pos : ∀ t ∈ Set.Ioi (-1 : ℝ), 0 < t + 1 := fun t ht => by have : -1 < t := ht; linarith
  have d1' : ∀ t ∈ Set.Ioi (-1 : ℝ), iteratedDeriv 1 (Wds R) t = -1 / (t + 1) ^ 1 := fun t ht => by
    rw [d1 t ht, pow_one]
  have d2 : ∀ t ∈ Set.Ioi (-1 : ℝ), iteratedDeriv 2 (Wds R) t = 1 / (t + 1) ^ 2 := fun t ht => by
    have := iterD_succ_of_eqOn hO d1' ht (g (-1) 1 t (pos t ht))
    rw [this]; norm_num
  have d3 : ∀ t ∈ Set.Ioi (-1 : ℝ), iteratedDeriv 3 (Wds R) t = -2 / (t + 1) ^ 3 := fun t ht => by
    have := iterD_succ_of_eqOn hO d2 ht (g 1 2 t (pos t ht))
    rw [this]; norm_num
  have d4 : ∀ t ∈ Set.Ioi (-1 : ℝ), iteratedDeriv 4 (Wds R) t = 6 / (t + 1) ^ 4 := fun t ht => by
    have := iterD_succ_of_eqOn hO d3 ht (g (-2) 3 t (pos t ht))
    rw [this]; norm_num
  exact ⟨d1 σ hσ, d2 σ hσ, d3 σ hσ, d4 σ hσ⟩

end WbSec

/-! ## H10. Abstract bag data (C1 output + K1 signs) and the sign conditions of `Wb` -/

section BagSec
open Filter Topology

structure BagData (r ε : ℝ) where
  Z : ℝ → ℝ
  V : ℝ → ℝ
  Fe : ℝ → ℝ
  F0 : ℝ → ℝ
  ζ1 : ℝ
  ζt : ℝ
  ζ2 : ℝ
  hε : 0 < ε
  hεr : 8 * ε * r ≤ 1
  h1 : 0 < ζ1
  h1t : ζ1 < ζt
  ht2 : ζt < ζ2
  hZc : ContDiff ℝ ∞ Z
  hVc : ContDiff ℝ ∞ V
  hFe : ContDiff ℝ ∞ Fe
  hF0 : ContDiff ℝ ∞ F0
  hZp : ∀ ζ, 0 < Z ζ
  hcap : ∀ ζ, ζ ≤ ζ1 → Z ζ = 2 * (1 / Real.sqrt ε) * Real.exp ζ / (1 + Real.exp (2 * ζ))
  hz0 : ∀ ζ, ζ1 ≤ ζ → 3 / 2 ≤ Z ζ
  hZt : Z ζt = 3 / 2
  hZ : ∀ ζ, HasDerivAt Z (V ζ * Z ζ) ζ
  hodeE : ∀ ζ, ζ1 ≤ ζ → ζ ≤ ζt → V ζ ^ 2 + Fe (Z ζ) = 1 ∧ HasDerivAt V (-iteratedDeriv 1 Fe (Z ζ) * Z ζ / 2) ζ
  hode0 : ∀ ζ, ζt ≤ ζ → V ζ ^ 2 + F0 (Z ζ) = 1 ∧ HasDerivAt V (-iteratedDeriv 1 F0 (Z ζ) * Z ζ / 2) ζ
  hflat : ∀ ζ, ζ2 ≤ ζ → V ζ = 1
  hZ1 : 43 / 2 < Z ζ1
  hodeC : ∀ ζ, ζ ≤ ζ1 → 43 / 2 ≤ Z ζ → V ζ ^ 2 + Fe (Z ζ) = 1 ∧ HasDerivAt V (-iteratedDeriv 1 Fe (Z ζ) * Z ζ / 2) ζ
  hagree : ∀ z, z < 2 → Fe z = F0 z
  kE : ∀ z, 3 / 2 ≤ z → 0 ≤ PhiN r z (Fe z) (iteratedDeriv 1 Fe z) (iteratedDeriv 2 Fe z) (iteratedDeriv 3 Fe z) ∧
    0 ≤ PhiE r z (Fe z) (iteratedDeriv 1 Fe z) (iteratedDeriv 2 Fe z) (iteratedDeriv 3 Fe z) ∧
    0 ≤ PhiY z (Fe z) (iteratedDeriv 1 Fe z)
  k0 : ∀ z, 3 / 2 ≤ z → 0 ≤ PhiN r z (F0 z) (iteratedDeriv 1 F0 z) (iteratedDeriv 2 F0 z) (iteratedDeriv 3 F0 z) ∧
    0 ≤ PhiE r z (F0 z) (iteratedDeriv 1 F0 z) (iteratedDeriv 2 F0 z) (iteratedDeriv 3 F0 z) ∧
    0 ≤ PhiY z (F0 z) (iteratedDeriv 1 F0 z)
  kT : 0 < PhiY (3 / 2) (Fe (3 / 2)) (iteratedDeriv 1 Fe (3 / 2))

variable {r ε : ℝ} (D : BagData r ε)

def BagData.R (_D : BagData r ε) : ℝ := 1 / Real.sqrt ε
def BagData.s1 : ℝ := Real.exp (2 * D.ζ1)
def BagData.W (σ : ℝ) : ℝ := if σ < D.s1 then Wds D.R σ else Wext D.Z σ

lemma BagData.R_pos (D : BagData r ε) : 0 < D.R := by
  unfold BagData.R; have := Real.sqrt_pos.mpr D.hε; positivity

lemma BagData.s1_gt_one : 1 < D.s1 := by
  unfold BagData.s1; rw [← Real.exp_zero]; exact Real.exp_lt_exp.mpr (by linarith [D.h1])

lemma Lz_lt_iff {σ : ℝ} (hσ : 0 < σ) : Lz σ < D.ζ1 ↔ σ < D.s1 := by
  unfold Lz BagData.s1
  rw [div_lt_iff₀ (by norm_num : (0:ℝ) < 2), ← Real.log_lt_log_iff hσ (Real.exp_pos _), Real.log_exp]
  constructor <;> intro h <;> linarith

lemma exp_Lz {σ : ℝ} (hσ : 0 < σ) : Real.exp (Lz σ) ^ 2 = σ := by
  unfold Lz; rw [← Real.exp_nat_mul]; push_cast
  rw [show (2:ℝ) * (Real.log σ / 2) = Real.log σ by ring, Real.exp_log hσ]

lemma BagData.Wds_eq_Wext {σ : ℝ} (hσ : 0 < σ) (h : σ < D.s1) : Wds D.R σ = Wext D.Z σ := by
  have hL : Lz σ ≤ D.ζ1 := ((Lz_lt_iff D hσ).mpr h).le
  unfold Wds Wext
  rw [D.hcap _ hL]
  have he := exp_Lz hσ
  have hep := Real.exp_pos (Lz σ)
  have hR := D.R_pos
  have e2 : Real.exp (2 * Lz σ) = σ := by rw [two_mul, Real.exp_add, ← sq, he]
  rw [e2]
  have hR' : (1 / Real.sqrt ε) = D.R := rfl
  rw [hR']
  rw [show 2 * D.R * Real.exp (Lz σ) / (1 + σ) = Real.exp (Lz σ) * (2 * D.R / (1 + σ)) by ring,
    Real.log_mul hep.ne' (by positivity), Real.log_exp,
    show (σ + 1) / (2 * D.R) = (2 * D.R / (1 + σ))⁻¹ by field_simp; ring, Real.log_inv]
  ring

lemma BagData.W_ev_ds {σ : ℝ} (h : σ < D.s1) : D.W =ᶠ[𝓝 σ] Wds D.R := by
  filter_upwards [Iio_mem_nhds h] with t ht
  simp [BagData.W, show t < D.s1 from ht]

lemma BagData.W_ev_ext {σ : ℝ} (hσ : 0 < σ) : D.W =ᶠ[𝓝 σ] Wext D.Z := by
  filter_upwards [Ioi_mem_nhds hσ] with t ht
  have ht : 0 < t := ht
  unfold BagData.W
  split_ifs with h
  · exact D.Wds_eq_Wext ht h
  · rfl

end BagSec

section Signs
open Filter Topology
variable {r ε : ℝ} (D : BagData r ε)

lemma BagData.ext_formula {σ : ℝ} (hσ : D.s1 ≤ σ) {F : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) {O : Set ℝ}
    (hO : IsOpen O) (hode : ∀ η ∈ O, HasDerivAt D.V (-iteratedDeriv 1 F (D.Z η) * D.Z η / 2) η)
    (hmem : Lz σ ∈ O) (hen : D.V (Lz σ) ^ 2 + F (D.Z (Lz σ)) = 1) :
    Pr (-8) (8 * r) D.W σ = -(PhiE r (D.Z (Lz σ)) (F (D.Z (Lz σ))) (iteratedDeriv 1 F (D.Z (Lz σ)))
        (iteratedDeriv 2 F (D.Z (Lz σ))) (iteratedDeriv 3 F (D.Z (Lz σ)))) / D.Z (Lz σ) ^ 4 ∧
    Qr (-8) (8 * r) D.W σ = PhiN r (D.Z (Lz σ)) (F (D.Z (Lz σ))) (iteratedDeriv 1 F (D.Z (Lz σ)))
        (iteratedDeriv 2 F (D.Z (Lz σ))) (iteratedDeriv 3 F (D.Z (Lz σ))) / (σ ^ 2 * D.Z (Lz σ) ^ 2) ∧
    Br D.W σ = -(2 * PhiY (D.Z (Lz σ)) (F (D.Z (Lz σ))) (iteratedDeriv 1 F (D.Z (Lz σ)))) / σ ^ 2 := by
  have hσ0 : 0 < σ := lt_of_lt_of_le (by linarith [D.s1_gt_one]) hσ
  have hev := D.W_ev_ext hσ0
  have hJ := Wext_jets D.hVc D.hZp D.hZ hσ0
  obtain ⟨v1, v2, v3⟩ := Vjets_of_ode D.hVc hF D.hZ hO hode hmem
  have hk : ∀ k, iteratedDeriv k D.W σ = iteratedDeriv k (Wext D.Z) σ :=
    fun k => (iterD_congr hev k).self_of_nhds
  have hWσ : D.W σ = Wext D.Z σ := hev.self_of_nhds
  have he : Real.exp (-(2 * D.W σ)) = σ / D.Z (Lz σ) ^ 2 := by
    rw [hWσ]; unfold Wext
    rw [show -(2 * (Real.log (D.Z (Lz σ)) - Lz σ)) = 2 * Lz σ - 2 * Real.log (D.Z (Lz σ)) by ring,
      Real.exp_sub, two_mul, Real.exp_add, ← sq, exp_Lz hσ0, ← Real.log_rpow (D.hZp _),
      Real.exp_log (Real.rpow_pos_of_pos (D.hZp _) _)]
    norm_cast
  have hF0 : F (D.Z (Lz σ)) = 1 - D.V (Lz σ) ^ 2 := by linarith
  rw [hF0]
  refine c3_alg hσ0.ne' (D.hZp _).ne' he ?_ ?_ ?_ ?_
  · rw [hk, hJ.1]
  · rw [hk, hJ.2.1, v1]
  · rw [hk, hJ.2.2.1, v1, v2]
  · rw [hk, hJ.2.2.2, v1, v2, v3]

end Signs

section Signs2
open Filter Topology
variable {r ε : ℝ} (D : BagData r ε)

lemma BagData.Fe_eq_F0_jets {z : ℝ} (hz : z < 2) (k : ℕ) :
    iteratedDeriv k D.Fe z = iteratedDeriv k D.F0 z :=
  (iterD_congr (eventually_of_mem (Iio_mem_nhds hz) fun y hy => D.hagree y hy) k).self_of_nhds

/-- Open set on which `V` follows the `F0`-equation. -/
def BagData.O0 : Set ℝ := Set.Ioi D.ζt ∪ ({η | D.Z η < 2} ∩ Set.Ioi D.ζ1)

lemma BagData.O0_open : IsOpen D.O0 :=
  isOpen_Ioi.union ((isOpen_lt D.hZc.continuous continuous_const).inter isOpen_Ioi)

lemma BagData.ode_O0 : ∀ η ∈ D.O0, HasDerivAt D.V (-iteratedDeriv 1 D.F0 (D.Z η) * D.Z η / 2) η := by
  intro η hη
  by_cases h : D.ζt ≤ η
  · exact (D.hode0 η h).2
  · rcases hη with h' | ⟨h2, h1⟩
    · exact absurd (le_of_lt h') h
    · have h2 : D.Z η < 2 := h2
      have := (D.hodeE η (le_of_lt h1) (le_of_lt (lt_of_not_ge h))).2
      rwa [D.Fe_eq_F0_jets h2] at this

def BagData.OE : Set ℝ := ({η | 43 / 2 < D.Z η} ∩ Set.Iio D.ζt) ∪ Set.Ioo D.ζ1 D.ζt

lemma BagData.OE_open : IsOpen D.OE :=
  ((isOpen_lt continuous_const D.hZc.continuous).inter isOpen_Iio).union isOpen_Ioo

lemma BagData.ode_OE : ∀ η ∈ D.OE, HasDerivAt D.V (-iteratedDeriv 1 D.Fe (D.Z η) * D.Z η / 2) η := by
  intro η hη
  rcases hη with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · by_cases h : η ≤ D.ζ1
    · exact (D.hodeC η h (le_of_lt h1)).2
    · exact (D.hodeE η (le_of_lt (lt_of_not_ge h)) (le_of_lt h2)).2
  · exact (D.hodeE η h1.le h2.le).2

lemma Lz_exp (ζ : ℝ) : Lz (Real.exp (2 * ζ)) = ζ := by unfold Lz; rw [Real.log_exp]; ring

lemma BagData.Lz_ge {σ : ℝ} (hσ : D.s1 ≤ σ) : D.ζ1 ≤ Lz σ := by
  have hσ0 : 0 < σ := lt_of_lt_of_le (by linarith [D.s1_gt_one]) hσ
  by_contra h; push_neg at h
  have := (Lz_lt_iff D hσ0).mp h; linarith

theorem BagData.signs {σ : ℝ} (hσ : -1 < σ) :
    Pr (-8) (8 * r) D.W σ ≤ 0 ∧ 0 ≤ Qr (-8) (8 * r) D.W σ ∧ Br D.W σ ≤ 0 := by
  rcases lt_or_ge σ D.s1 with h | h
  · have hev := D.W_ev_ds h
    have hk : ∀ k, iteratedDeriv k D.W σ = iteratedDeriv k (Wds D.R) σ :=
      fun k => (iterD_congr hev k).self_of_nhds
    obtain ⟨j1, j2, j3, j4⟩ := Wds_jets D.R_pos hσ
    have hW : D.W σ = Wds D.R σ := hev.self_of_nhds
    have hs1 : 0 < σ + 1 := by linarith
    have he : Real.exp (-(2 * D.W σ)) = ε * (σ + 1) ^ 2 / 4 := by
      rw [hW]; unfold Wds
      rw [show -(2 * -Real.log ((σ + 1) / (2 * D.R))) = 2 * Real.log ((σ + 1) / (2 * D.R)) by ring,
        ← Real.log_rpow (by have := D.R_pos; positivity),
        Real.exp_log (Real.rpow_pos_of_pos (by have := D.R_pos; positivity) _)]
      norm_cast
      unfold BagData.R
      have hs := Real.sq_sqrt D.hε.le
      have hsp := Real.sqrt_pos.mpr D.hε
      field_simp
      rw [hs]; ring
    obtain ⟨p, q, b⟩ := c3_ds (r := r) hs1.ne' he (by rw [hk, j1]) (by rw [hk, j2]) (by rw [hk, j3])
      (by rw [hk, j4])
    refine ⟨?_, by rw [q], by rw [b]⟩
    rw [p]; have := D.hεr; have := D.hε; nlinarith
  · have hL := D.Lz_ge h
    have hz := D.hz0 _ hL
    rcases lt_or_ge (Lz σ) D.ζt with ht | ht
    · have hmem : Lz σ ∈ D.OE := by
        rcases eq_or_lt_of_le hL with he | he
        · left; refine ⟨?_, ht⟩; show 43 / 2 < D.Z (Lz σ); rw [← he]; exact D.hZ1
        · right; exact ⟨he, ht⟩
      obtain ⟨p, q, b⟩ := D.ext_formula h D.hFe D.OE_open D.ode_OE hmem (D.hodeE _ hL ht.le).1
      obtain ⟨kN, kE, kY⟩ := D.kE _ hz
      have hZp := D.hZp (Lz σ)
      have hσ0 : 0 < σ := lt_of_lt_of_le (by linarith [D.s1_gt_one]) h
      refine ⟨?_, ?_, ?_⟩
      · rw [p]; exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity)
      · rw [q]; positivity
      · rw [b]; exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity)
    · have hmem : Lz σ ∈ D.O0 := by
        rcases eq_or_lt_of_le ht with he | he
        · right; refine ⟨?_, ?_⟩
          · show D.Z (Lz σ) < 2; rw [← he, D.hZt]; norm_num
          · show D.ζ1 < Lz σ; rw [← he]; exact D.h1t
        · left; exact he
      obtain ⟨p, q, b⟩ := D.ext_formula h D.hF0 D.O0_open D.ode_O0 hmem (D.hode0 _ ht).1
      obtain ⟨kN, kE, kY⟩ := D.k0 _ hz
      have hZp := D.hZp (Lz σ)
      have hσ0 : 0 < σ := lt_of_lt_of_le (by linarith [D.s1_gt_one]) h
      refine ⟨?_, ?_, ?_⟩
      · rw [p]; exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity)
      · rw [q]; positivity
      · rw [b]; exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity)

theorem BagData.throat : Br D.W (Real.exp (2 * D.ζt)) < 0 := by
  have h : D.s1 ≤ Real.exp (2 * D.ζt) := by
    unfold BagData.s1; exact Real.exp_le_exp.mpr (by linarith [D.h1t])
  have hL : Lz (Real.exp (2 * D.ζt)) = D.ζt := Lz_exp _
  have hmem : Lz (Real.exp (2 * D.ζt)) ∈ D.O0 := by
    rw [hL]; right; exact ⟨by show D.Z D.ζt < 2; rw [D.hZt]; norm_num, D.h1t⟩
  obtain ⟨-, -, b⟩ := D.ext_formula h D.hF0 D.O0_open D.ode_O0 hmem (by rw [hL]; exact (D.hode0 _ le_rfl).1)
  rw [b, hL, D.hZt]
  have hY : PhiY (3 / 2) (D.F0 (3 / 2)) (iteratedDeriv 1 D.F0 (3 / 2)) > 0 := by
    have e0 : D.F0 (3 / 2) = D.Fe (3 / 2) := (D.hagree _ (by norm_num)).symm
    rw [e0, ← D.Fe_eq_F0_jets (by norm_num : (3:ℝ) / 2 < 2) 1]
    exact D.kT
  have := Real.exp_pos (2 * D.ζt)
  exact div_neg_of_neg_of_pos (by linarith) (by positivity)

end Signs2

section WbSmooth
open Filter Topology
variable {r ε : ℝ} (D : BagData r ε)

lemma BagData.W_contDiffOn : ContDiffOn ℝ ∞ D.W (Set.Ioi (-1)) := by
  intro σ hσ
  have hσ : -1 < σ := hσ
  refine ContDiffAt.contDiffWithinAt ?_
  rcases lt_or_ge σ D.s1 with h | h
  · refine ContDiffAt.congr_of_eventuallyEq ?_ (D.W_ev_ds h)
    unfold Wds
    have hR := D.R_pos
    have hpos : (σ + 1) / (2 * D.R) ≠ 0 := (div_pos (by linarith) (by positivity)).ne'
    exact (((contDiffAt_id.add contDiffAt_const).div_const _).log hpos).neg
  · have hσ0 : 0 < σ := lt_of_lt_of_le (by linarith [D.s1_gt_one]) h
    refine ContDiffAt.congr_of_eventuallyEq ?_ (D.W_ev_ext hσ0)
    unfold Wext Lz
    have hl : ContDiffAt ℝ ∞ (fun t => Real.log t / 2) σ :=
      (Real.contDiffAt_log.mpr hσ0.ne').div_const 2
    exact ((D.hZc.contDiffAt.comp σ hl).log (D.hZp _).ne').sub hl

lemma BagData.Zexp_const {ζ : ℝ} (hζ : D.ζ2 ≤ ζ) :
    D.Z ζ * Real.exp (-ζ) = D.Z D.ζ2 * Real.exp (-D.ζ2) := by
  have hd : ∀ t, HasDerivAt (fun t => D.Z t * Real.exp (-t))
      (D.V t * D.Z t * Real.exp (-t) + D.Z t * (Real.exp (-t) * -1)) t := fun t =>
    (D.hZ t).mul ((hasDerivAt_neg t).exp)
  have hc : ContinuousOn (fun t => D.Z t * Real.exp (-t)) (Set.Icc D.ζ2 ζ) :=
    (continuous_iff_continuousAt.mpr fun t => (hd t).continuousAt).continuousOn
  have h0 : ∀ t ∈ Set.Ico D.ζ2 ζ, HasDerivWithinAt (fun t => D.Z t * Real.exp (-t)) 0 (Set.Ici t) t :=
    fun t ht => by
      have := (hd t).hasDerivWithinAt (s := Set.Ici t)
      rw [D.hflat t ht.1] at this
      convert this using 1; ring
  have := constant_of_has_deriv_right_zero hc (fun t ht => h0 t ht) ζ ⟨hζ, le_rfl⟩
  exact this

def BagData.M : ℝ := 2 / 3 * Real.exp D.ζ2 + (D.s1 + 1) / (2 * D.R) + 1 / (2 * D.R)

lemma BagData.M_pos : 0 < D.M := by
  have := D.R_pos; have := D.s1_gt_one; unfold BagData.M; positivity

lemma BagData.U_bounds {σ : ℝ} (hσ : -1 < σ) :
    Real.exp (-D.W σ) ≤ D.M * (σ + 1) ∧ Real.exp (-D.W σ) ≤ D.M := by
  have hR := D.R_pos
  have hs1 := D.s1_gt_one
  have hE := Real.exp_pos D.ζ2
  rcases lt_or_ge σ D.s1 with h | h
  · have hW : D.W σ = Wds D.R σ := (D.W_ev_ds h).self_of_nhds
    have e : Real.exp (-D.W σ) = (σ + 1) / (2 * D.R) := by
      rw [hW]; unfold Wds; rw [neg_neg, Real.exp_log (by apply div_pos <;> linarith)]
    rw [e]
    constructor
    · have : (σ + 1) / (2 * D.R) = 1 / (2 * D.R) * (σ + 1) := by ring
      rw [this]
      apply mul_le_mul_of_nonneg_right _ (by linarith)
      unfold BagData.M
      have : 0 ≤ 2 / 3 * Real.exp D.ζ2 + (D.s1 + 1) / (2 * D.R) := by positivity
      linarith
    · unfold BagData.M
      have : (σ + 1) / (2 * D.R) ≤ (D.s1 + 1) / (2 * D.R) :=
        div_le_div_of_nonneg_right (by linarith) (by positivity)
      have : 0 ≤ 2 / 3 * Real.exp D.ζ2 + 1 / (2 * D.R) := by positivity
      linarith
  · have hσ0 : 0 < σ := by linarith
    have hW : D.W σ = Wext D.Z σ := (D.W_ev_ext hσ0).self_of_nhds
    have hL := D.Lz_ge h
    set ζ := Lz σ
    have hZp := D.hZp ζ
    have e : Real.exp (-D.W σ) = Real.exp ζ / D.Z ζ := by
      rw [hW]; unfold Wext
      rw [show -(Real.log (D.Z (Lz σ)) - Lz σ) = Lz σ + -Real.log (D.Z (Lz σ)) by ring,
        Real.exp_add, Real.exp_neg, Real.exp_log hZp]
      rfl
    have hb : Real.exp ζ / D.Z ζ ≤ 2 / 3 * Real.exp D.ζ2 := by
      rcases le_total ζ D.ζ2 with h2 | h2
      · rw [div_le_iff₀ hZp]
        have := D.hz0 ζ hL
        have := Real.exp_le_exp.mpr h2
        nlinarith
      · have hc := D.Zexp_const h2
        have hz2 := D.hz0 D.ζ2 (by linarith [D.h1t, D.ht2])
        have e2 : Real.exp ζ / D.Z ζ = Real.exp D.ζ2 / D.Z D.ζ2 := by
          rw [div_eq_div_iff hZp.ne' (D.hZp _).ne']
          have h1 := Real.exp_pos ζ
          have h2 := Real.exp_pos D.ζ2
          rw [Real.exp_neg, Real.exp_neg] at hc
          field_simp at hc
          linarith
        rw [e2, div_le_iff₀ (D.hZp _)]
        nlinarith
    rw [e]
    have hM : 2 / 3 * Real.exp D.ζ2 ≤ D.M := by
      unfold BagData.M; have : 0 ≤ (D.s1 + 1) / (2 * D.R) + 1 / (2 * D.R) := by positivity
      linarith
    have hMp := D.M_pos
    refine ⟨?_, le_trans hb hM⟩
    calc Real.exp ζ / D.Z ζ ≤ D.M := le_trans hb hM
      _ ≤ D.M * (σ + 1) := by nlinarith

end WbSmooth

/-! ## H11. The model tensor on `gB W`: conservation, WEC of the classical part, membership -/

section Memb
open Filter Topology

lemma rad_congr {f g : ℝ → ℝ} {s : ℝ} (h : f =ᶠ[𝓝 s] g) (α β : ℝ) :
    Pr α β f s = Pr α β g s ∧ Qr α β f s = Qr α β g s ∧ Br f s = Br g s := by
  have e := fun k => (iterD_congr h k).self_of_nhds
  have e0 : f s = g s := h.self_of_nhds
  refine ⟨?_, ?_, ?_⟩
  · unfold Pr H1A H3A radEA radh1a radh3a; rw [e 1, e 2, e 3, e 4, e0]
  · unfold Qr H1B H3B radEB radh1b radh3b; rw [e 1, e 2, e 3, e 4, e0]
  · unfold Br; rw [e 1, e 2]

/-- The clamped profile agrees with `W` near every point above the clamp level. -/
lemma clamp_ev {W : ℝ → ℝ} {κ σ : ℝ} (hκ : -1 < κ) (h : κ < σ) :
    (fun t => W (clampS κ t)) =ᶠ[𝓝 σ] W := by
  filter_upwards [Ioi_mem_nhds h] with t ht
  rw [clampS_eq hκ (le_of_lt ht)]

lemma pullS_sub (S T : Stress) (φ : Pt → Pt) (y : Pt) (i j : Fin 4) :
    pullS (fun p a b => S p a b - T p a b) φ y i j = pullS S φ y i j - pullS T φ y i j := by
  simp only [pullS, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

lemma pullS_symm {S : Stress} (hS : ∀ p a b, S p a b = S p b a) (φ : Pt → Pt) (y : Pt) (i j : Fin 4) :
    pullS S φ y i j = pullS S φ y j i := by
  simp only [pullS]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by rw [hS]; ring

lemma pullS_quad (S : Stress) (φ : Pt → Pt) (y v : Pt) :
    ∑ i, ∑ j, pullS S φ y i j * v i * v j
      = ∑ a, ∑ b, S (φ y) a b * (jac φ y).mulVec v a * (jac φ y).mulVec v b := by
  simp only [pullS, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring

lemma pull_quad (h : Metric) (φ : Pt → Pt) (y v : Pt) :
    ∑ i, ∑ j, pull h φ y i j * v i * v j
      = ∑ a, ∑ b, h (φ y) a b * (jac φ y).mulVec v a * (jac φ y).mulVec v b := by
  simp only [pull, Matrix.of_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring

variable {W : ℝ → ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1)))
include hW

/-- Local data at a chart point. -/
lemma loc_data (y : Pt) : ∃ κ, -1 < κ ∧ κ < sig (φB y) ∧
    PullOK (cmet (wr (fun σ => W (clampS κ σ)))) φB ∧
    gB W =ᶠ[𝓝 y] pull (cmet (wr (fun σ => W (clampS κ σ)))) φB := by
  obtain ⟨κ, hκ, hlt, hg⟩ := gB_germ W y
  exact ⟨κ, hκ, hlt, ⟨φB_contDiff, cmet_smooth ((Wcl_contDiff hW hκ).comp contDiff_sig), cmet_symm,
    jdet_φB, cmet_det_unit⟩, hg⟩

lemma ein_loc {κ : ℝ} {y : Pt} (H : PullOK (cmet (wr (fun σ => W (clampS κ σ)))) φB)
    (hg : gB W =ᶠ[𝓝 y] pull (cmet (wr (fun σ => W (clampS κ σ)))) φB) (α β : ℝ) :
    (Ein (gB W)) =ᶠ[𝓝 y] pullS (Ein (cmet (wr (fun σ => W (clampS κ σ))))) φB ∧
    (fun p i j => Ein (gB W) p i j - TQ α β (gB W) p i j) =ᶠ[𝓝 y]
      pullS (fun p i j => Ein (cmet (wr (fun σ => W (clampS κ σ)))) p i j
        - TQ α β (cmet (wr (fun σ => W (clampS κ σ)))) p i j) φB := by
  constructor
  · filter_upwards [ev_ein hg] with p hp
    funext i j; rw [hp, ein_pull H]; rfl
  · filter_upwards [ev_ein hg, ev_TQ hg α β] with p hp hq
    funext i j
    rw [pullS_sub, hp, hq, ein_pull H, tq_pull H]; rfl

lemma isStress_of_loc {S : Stress}
    (hloc : ∀ y, ∃ κ, -1 < κ ∧ PullOK (cmet (wr (fun σ => W (clampS κ σ)))) φB ∧
      gB W =ᶠ[𝓝 y] pull (cmet (wr (fun σ => W (clampS κ σ)))) φB ∧
      ∃ T : Stress, IsStressTensor (cmet (wr (fun σ => W (clampS κ σ)))) T ∧ S =ᶠ[𝓝 y] pullS T φB) :
    IsStressTensor (gB W) S where
  smooth i j := by
    rw [contDiff_iff_contDiffAt]; intro y
    obtain ⟨κ, hκ, H, hg, T, hT, hS⟩ := hloc y
    refine (contDiff_pullS φB_contDiff hT.smooth i j).contDiffAt.congr_of_eventuallyEq ?_
    filter_upwards [hS] with p hp; rw [hp]
  symm y i j := by
    obtain ⟨κ, hκ, H, hg, T, hT, hS⟩ := hloc y
    rw [hS.self_of_nhds]; exact pullS_symm hT.symm φB y i j
  conserved y b := by
    obtain ⟨κ, hκ, H, hg, T, hT, hS⟩ := hloc y
    rw [divS_congr hg hS b, divS_pull H hT.smooth]
    simp [hT.conserved]

theorem member_gB (α β : ℝ) (hsgn : ∀ σ, -1 < σ → Pr α β W σ ≤ 0 ∧ 0 ≤ Qr α β W σ) :
    Ein (gB W) ∈ T_anomW α β (gB W) := by
  have hloc : ∀ y, ∃ κ, -1 < κ ∧ κ < sig (φB y) ∧ PullOK (cmet (wr (fun σ => W (clampS κ σ)))) φB ∧
      gB W =ᶠ[𝓝 y] pull (cmet (wr (fun σ => W (clampS κ σ)))) φB := loc_data hW
  have hWκ : ∀ κ, -1 < κ → ContDiff ℝ ∞ (fun σ => W (clampS κ σ)) := fun κ hκ => Wcl_contDiff hW hκ
  refine ⟨confFlat_gB hW, ?_, fun p i j => Ein (gB W) p i j - TQ α β (gB W) p i j, ⟨?_, ?_⟩, ?_⟩
  · refine isStress_of_loc hW fun y => ?_
    obtain ⟨κ, hκ, -, H, hg⟩ := hloc y
    exact ⟨κ, hκ, H, hg, _, isStressTensor_ein (hWκ κ hκ), (ein_loc hW H hg α β).1⟩
  · refine isStress_of_loc hW fun y => ?_
    obtain ⟨κ, hκ, -, H, hg⟩ := hloc y
    exact ⟨κ, hκ, H, hg, _, isStressTensor_scl (hWκ κ hκ) α β, (ein_loc hW H hg α β).2⟩
  · intro y v hv
    obtain ⟨κ, hκ, hlt, H, hg⟩ := hloc y
    rw [(ein_loc hW H hg α β).2.self_of_nhds, pullS_quad]
    rw [hg.self_of_nhds, pull_quad] at hv
    set w := (jac φB y).mulVec v
    have hrad := rad_congr (clamp_ev (W := W) hκ hlt) α β
    obtain ⟨hP, hQ⟩ := hsgn _ (sig_φB_gt y)
    have e : ∑ a, ∑ b, (Ein (cmet (wr (fun σ => W (clampS κ σ)))) (φB y) a b
        - TQ α β (cmet (wr (fun σ => W (clampS κ σ)))) (φB y) a b) * w a * w b
        = Pr α β (fun σ => W (clampS κ σ)) (sig (φB y))
            * (∑ a, ∑ b, cmet (wr (fun σ => W (clampS κ σ))) (φB y) a b * w a * w b)
          + Qr α β (fun σ => W (clampS κ σ)) (sig (φB y)) * (∑ a, xl (φB y) a * w a) ^ 2 := by
      simp only [scl_radial (hWκ κ hκ) α β, Fin.sum_univ_four]; ring
    rw [e, hrad.1, hrad.2.1]
    have h1 : 0 ≤ Pr α β W (sig (φB y)) * (∑ a, ∑ b, cmet (wr (fun σ => W (clampS κ σ))) (φB y) a b
        * w a * w b) := mul_nonneg_of_nonpos_of_nonpos hP hv
    have h2 : 0 ≤ Qr α β W (sig (φB y)) * (∑ a, xl (φB y) a * w a) ^ 2 := mul_nonneg hQ (sq_nonneg _)
    linarith
  · intro p i j; ring

end Memb

/-! ## H12. A null geodesic through the throat: integrable, negative ANEC -/

section Anec
open Filter Topology MeasureTheory

lemma Br_contOn {W : ℝ → ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) :
    ContinuousOn (Br W) (Set.Ioi (-1)) := by
  have hk : ∀ m : ℕ, ContinuousOn (iteratedDeriv m W) (Set.Ioi (-1)) := fun m => by
    have h := hW.continuousOn_iteratedDerivWithin (m := m) (by exact_mod_cast le_top)
      (isOpen_Ioi.uniqueDiffOn)
    exact h.congr fun x hx => (iteratedDerivWithin_of_isOpen isOpen_Ioi hx).symm
  unfold Br
  exact ((hk 2).sub ((hk 1).pow 2)).const_smul (-8) |>.congr fun x _ => by simp [smul_eq_mul]

lemma ein_null_radial {W : ℝ → ℝ} (hW : ContDiff ℝ ∞ W) (q w : Pt) (hw : ∑ b, ηd b * w b ^ 2 = 0) :
    ∑ a, ∑ b, Ein (cmet (wr W)) q a b * w a * w b = Br W (sig q) * (∑ a, xl q a * w a) ^ 2 := by
  simp only [Ein, ric_radial hW, cmet_apply]
  simp only [Fin.sum_univ_four, xl, ηd] at hw ⊢
  norm_num at hw ⊢
  linear_combination (Ar W (sig q) - scal (cmet (wr W)) q / 2 * Real.exp (2 * wr W q)) * hw

theorem anec_gB {W : ℝ → ℝ} {M : ℝ} (hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1))) (hM : 0 < M)
    (hlin : ∀ σ, -1 < σ → Real.exp (-W σ) ≤ M * (σ + 1))
    (hbdd : ∀ σ, -1 < σ → Real.exp (-W σ) ≤ M)
    {σA σB σt K : ℝ} (hA : 0 < σA) (hAt : σA ≤ σt) (htB : σt ≤ σB)
    (hBr : ∀ σ, -1 < σ → Br W σ ≤ 0) (hBr0 : ∀ σ, -1 < σ → σ < σA → Br W σ = 0)
    (hBr1 : ∀ σ, σB < σ → Br W σ = 0) (hBrt : Br W σt < 0) (hK : ∀ σ, 0 ≤ σ → W σ ≤ K) :
    ∃ Γ : ℝ → Pt, IsCompleteGeodesic (gB W) Γ ∧ IsNull (gB W) Γ ∧ Achronal (gB W) Γ ∧
      Integrable (along (Ein (gB W)) Γ) ∧ anec (Ein (gB W)) Γ < 0 := by
  set x : Pt := ![1 / 2, 1 / 2, 0, 0] with hx
  set n : Pt := ![-1, 1, 0, 0] with hnd
  have hsx : sig x = 0 := by norm_num [sig, hx]
  have hn : ∑ b, ηd b * n b ^ 2 = 0 := by simp [Fin.sum_univ_four, ηd, hnd]
  have ha : etap x n = 1 := by simp [etap, Fin.sum_univ_four, ηd, hx, hnd]; norm_num
  obtain ⟨Γ, s, hs0, hsdom, hsE, hφΓ, hgeo, hJv⟩ := geo_gB hW hM hlin hbdd x n (by rw [hsx]; norm_num) hn
  simp only [hsx, ha, zero_add, mul_one] at hsdom hsE hJv
  set E : ℝ → ℝ := fun l => Real.exp (-(2 * W (2 * s l))) with hEd
  -- monotonicity and growth of `s`
  have hEpos : ∀ l, 0 < E l := fun l => Real.exp_pos _
  have hsmono : StrictMono s := strictMono_of_deriv_pos fun l => by rw [(hsE l).deriv]; exact hEpos l
  have hsc : Continuous s := continuous_iff_continuousAt.mpr fun l => (hsE l).continuousAt
  set m := Real.exp (-(2 * K)) with hm
  have hgrow : ∀ l, 0 ≤ l → m * l ≤ s l := by
    intro l hl
    have hd : ∀ t, HasDerivAt (fun t => s t - m * t) (E t - m * 1) t :=
      fun t => (hsE t).sub ((hasDerivAt_id' t).const_mul m)
    have hmono : MonotoneOn (fun t => s t - m * t) (Set.Ici 0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
      · exact (continuous_iff_continuousAt.mpr fun t => (hd t).continuousAt).continuousOn
      · exact fun t _ => (hd t).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hd t).deriv]
        have ht0 : 0 ≤ 2 * s t := by
          have := hsmono.monotone (le_of_lt (show (0:ℝ) < t from ht)); rw [hs0] at this; linarith
        have := hK _ ht0
        have : m ≤ E t := Real.exp_le_exp.mpr (by linarith)
        linarith
    have := hmono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hl) hl
    simp only [hs0, mul_zero, sub_zero] at this; linarith
  have hmpos : 0 < m := Real.exp_pos _
  -- the integrand
  set f : ℝ → ℝ := fun l => E l ^ 2 * Br W (2 * s l) with hf
  have halong : along (Ein (gB W)) Γ = f := by
    funext l
    obtain ⟨κ, hκ, hlt, H, hg⟩ := loc_data hW (Γ l)
    have he := (ein_loc hW H hg 0 0).1.self_of_nhds
    unfold along
    rw [he, pullS_quad, hJv l]
    have hq : φB (Γ l) = fun j => x j + s l * n j := hφΓ l
    have hσ : sig (φB (Γ l)) = 2 * s l := by rw [hq, sig_line x n (s l) hn, hsx, ha]; ring
    rw [hσ] at hlt
    have hrad := rad_congr (clamp_ev (W := W) hκ hlt) 0 0
    have hw : ∑ b, ηd b * (E l * n b) ^ 2 = 0 := by
      have e : ∀ b, ηd b * (E l * n b) ^ 2 = E l ^ 2 * (ηd b * n b ^ 2) := fun b => by ring
      simp only [e, ← Finset.mul_sum, hn, mul_zero]
    rw [ein_null_radial (Wcl_contDiff hW hκ) _ _ hw, hσ, hrad.2.2]
    have hxl : ∑ a, xl (φB (Γ l)) a * (E l * n a) = E l := by
      rw [hq]; simp [xl, Fin.sum_univ_four, ηd, hx, hnd]; ring
    rw [hxl, hf]; ring
  have hσc : Continuous (fun l => 2 * s l) := continuous_const.mul hsc
  have hEc : Continuous E := by
    simp only [hEd]
    exact (((hW.continuousOn.comp_continuous hσc hsdom).const_mul 2).neg).rexp
  have hfc : Continuous f := (hEc.pow 2).mul ((Br_contOn hW).comp_continuous hσc hsdom)
  have hfle : ∀ l, f l ≤ 0 := fun l =>
    mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) (hBr _ (hsdom l))
  have hcs : HasCompactSupport f := by
    refine HasCompactSupport.intro (isCompact_Icc (a := 0) (b := σB / (2 * m))) fun l hl => ?_
    simp only [hf]
    by_contra hne
    have hB : Br W (2 * s l) ≠ 0 := fun h => hne (by rw [h, mul_zero])
    have h1 : σA ≤ 2 * s l := by
      by_contra h; exact hB (hBr0 _ (hsdom l) (lt_of_not_ge h))
    have h2 : 2 * s l ≤ σB := by
      by_contra h; exact hB (hBr1 _ (lt_of_not_ge h))
    apply hl
    have hl0 : 0 ≤ l := by
      by_contra h
      have := hsmono (lt_of_not_ge h); rw [hs0] at this; linarith
    refine ⟨hl0, ?_⟩
    rw [le_div_iff₀ (by positivity)]
    have := hgrow l hl0; nlinarith
  -- a parameter at the throat
  obtain ⟨lt, -, hlt⟩ : ∃ lt ∈ Set.Icc 0 (σt / (2 * m)), 2 * s lt = σt := by
    have hσt0 : 0 ≤ σt := by linarith
    have hL : 0 ≤ σt / (2 * m) := by positivity
    have hiv := intermediate_value_Icc hL hσc.continuousOn
    apply hiv
    refine ⟨by simp [hs0, hσt0], ?_⟩
    have := hgrow _ hL
    have e : m * (σt / (2 * m)) = σt / 2 := by field_simp
    linarith
  have hft : f lt ≠ 0 := by
    simp only [hf, hlt]
    exact mul_ne_zero (pow_ne_zero 2 (hEpos lt).ne') hBrt.ne
  refine ⟨Γ, hgeo, fun l => ⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · intro h0
    have := congrFun (hJv l) 1
    rw [h0, Matrix.mulVec_zero] at this
    simp [hnd] at this
    exact (Real.exp_pos _).ne' this.symm
  · show ∑ i, ∑ j, pull (cmet (wr W)) φB (Γ l) i j * vel Γ l i * vel Γ l j = 0
    rw [pull_cmet_quad]
    simp only [← jac_mulVec, hJv l, hnd]
    simp
  · exact achronal_gB W hφΓ (by simp [hnd]) (by
      intro h; have := congrFun h 1; simp [hnd] at this)
  · rw [halong]; exact hfc.integrable_of_hasCompactSupport hcs
  · unfold anec
    rw [halong]
    have hpos := Continuous.integral_pos_of_hasCompactSupport_nonneg_nonzero (μ := volume)
      hfc.neg hcs.neg (fun l => by simp only [Pi.zero_apply, Pi.neg_apply]; linarith [hfle l])
      (by simp only [Pi.neg_apply]; exact neg_ne_zero.mpr hft)
    simp only [Pi.neg_apply] at hpos
    rw [integral_neg] at hpos
    linarith

end Anec

/-! ## H13. Assembly from bag data: scaling `α → -8` and failure of MC -/

section Fin
open Filter Topology
variable {r ε : ℝ} (D : BagData r ε)

lemma BagData.Br_ds {σ : ℝ} (hσ : -1 < σ) (h : σ < D.s1) : Br D.W σ = 0 := by
  have hev := D.W_ev_ds h
  obtain ⟨j1, j2, -, -⟩ := Wds_jets D.R_pos hσ
  have hs : σ + 1 ≠ 0 := by intro h'; linarith
  unfold Br
  rw [(iterD_congr hev 1).self_of_nhds, (iterD_congr hev 2).self_of_nhds, j1, j2]
  field_simp; ring

lemma BagData.Br_flat {σ : ℝ} (h : Real.exp (2 * D.ζ2) < σ) : Br D.W σ = 0 := by
  have hσ0 : 0 < σ := lt_trans (Real.exp_pos _) h
  have hev := D.W_ev_ext hσ0
  obtain ⟨j1, j2, -, -⟩ := Wext_jets D.hVc D.hZp D.hZ hσ0
  have hL : D.ζ2 < Lz σ := by
    have := Lz_exp D.ζ2
    unfold Lz at this ⊢
    have h2 := Real.log_lt_log (Real.exp_pos _) h
    rw [Real.log_exp] at h2; linarith
  have hV : D.V (Lz σ) = 1 := D.hflat _ hL.le
  have hV1 : iteratedDeriv 1 D.V (Lz σ) = 0 := by
    rw [iteratedDeriv_one]
    have : D.V =ᶠ[𝓝 (Lz σ)] fun _ => 1 :=
      eventually_of_mem (Ioi_mem_nhds hL) fun t ht => D.hflat t (le_of_lt ht)
    rw [this.deriv_eq]; simp
  unfold Br
  rw [(iterD_congr hev 1).self_of_nhds, (iterD_congr hev 2).self_of_nhds, j1, j2, hV, hV1]
  unfold dW1 dW2; ring

lemma BagData.W_upper : ∃ K, ∀ σ, 0 ≤ σ → D.W σ ≤ K := by
  obtain ⟨zm, -, hzm⟩ := (isCompact_Icc (a := D.ζ1) (b := D.ζ2)).exists_isMaxOn
    (Set.nonempty_Icc.mpr (by linarith [D.h1t, D.ht2])) D.hZc.continuous.continuousOn
  set Zm := D.Z zm
  have hZm : 0 < Zm := D.hZp _
  have hR := D.R_pos
  refine ⟨max (Real.log (2 * D.R)) (max (Real.log Zm) (Real.log (D.Z D.ζ2) - D.ζ2)), fun σ hσ => ?_⟩
  rcases lt_or_ge σ D.s1 with h | h
  · rw [(D.W_ev_ds h).self_of_nhds]; unfold Wds
    refine le_trans ?_ (le_max_left _ _)
    rw [Real.log_div (by linarith) (by positivity), neg_sub]
    have := Real.log_nonneg (show (1:ℝ) ≤ σ + 1 by linarith)
    linarith
  · have hσ0 : 0 < σ := lt_of_lt_of_le (by linarith [D.s1_gt_one]) h
    rw [(D.W_ev_ext hσ0).self_of_nhds]; unfold Wext
    have hL := D.Lz_ge h
    refine le_trans ?_ (le_max_right _ _)
    rcases le_total (Lz σ) D.ζ2 with h2 | h2
    · refine le_trans ?_ (le_max_left _ _)
      have hZ := hzm ⟨hL, h2⟩
      have := Real.log_le_log (D.hZp _) hZ
      linarith [D.h1]
    · refine le_trans ?_ (le_max_right _ _)
      have hc := D.Zexp_const h2
      have e : Real.log (D.Z (Lz σ)) - Lz σ = Real.log (D.Z (Lz σ) * Real.exp (-Lz σ)) := by
        rw [Real.log_mul (D.hZp _).ne' (Real.exp_pos _).ne', Real.log_exp]; ring
      rw [e, hc, Real.log_mul (D.hZp _).ne' (Real.exp_pos _).ne', Real.log_exp]; linarith

lemma iterD_add_const (W : ℝ → ℝ) (c : ℝ) (k : ℕ) (hk : 1 ≤ k) :
    iteratedDeriv k (fun σ => W σ + c) = iteratedDeriv k W := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hk
  rw [iteratedDeriv_succ', iteratedDeriv_succ']
  congr 1; funext σ; exact deriv_add_const c

lemma rad_scale (W : ℝ → ℝ) (c α β s : ℝ) :
    Pr α β (fun σ => W σ + c) s
      = Real.exp (-(2 * c)) * Pr (α * Real.exp (-(2 * c))) (β * Real.exp (-(2 * c))) W s ∧
    Qr α β (fun σ => W σ + c) s = Qr (α * Real.exp (-(2 * c))) (β * Real.exp (-(2 * c))) W s ∧
    Br (fun σ => W σ + c) s = Br W s := by
  have e := fun k hk => congrFun (iterD_add_const W c k hk) s
  have hx : Real.exp (-(2 * (W s + c))) = Real.exp (-(2 * c)) * Real.exp (-(2 * W s)) := by
    rw [← Real.exp_add]; ring_nf
  refine ⟨?_, ?_, ?_⟩
  · unfold Pr H1A H3A radEA radh1a radh3a
    rw [e 1 le_rfl, e 2 (by norm_num), e 3 (by norm_num), e 4 (by norm_num), hx]; ring
  · unfold Qr H1B H3B radEB radh1b radh3b
    rw [e 1 le_rfl, e 2 (by norm_num), e 3 (by norm_num), e 4 (by norm_num), hx]; ring
  · unfold Br; rw [e 1 le_rfl, e 2 (by norm_num)]

/-- **The bag counterexample from abstract bag data.** -/
theorem BagData.not_MC (D : BagData r ε) {α β : ℝ} (hα : α < 0) (hr : r = β / -α) :
    ¬ MC (T_anomW α β) A_complete := by
  intro hMC
  set c := Real.log (-α / 8) / 2 with hc
  have hec : Real.exp (-(2 * c)) = 8 / -α := by
    rw [show -(2 * c) = -Real.log (-α / 8) by rw [hc]; ring, Real.exp_neg,
      Real.exp_log (by linarith)]
    field_simp
  have hαs : α * Real.exp (-(2 * c)) = -8 := by rw [hec, div_neg, mul_neg, mul_div_assoc', mul_comm, mul_div_assoc, div_self hα.ne, mul_one]
  have hβs : β * Real.exp (-(2 * c)) = 8 * r := by rw [hec, hr]; field_simp
  set W : ℝ → ℝ := fun σ => D.W σ + c with hWd
  have hW : ContDiffOn ℝ ∞ W (Set.Ioi (-1)) := D.W_contDiffOn.add contDiffOn_const
  have hsc := fun σ => rad_scale D.W c α β σ
  simp only [hαs, hβs] at hsc
  set M' := Real.exp (-c) * D.M
  have hM' : 0 < M' := mul_pos (Real.exp_pos _) D.M_pos
  have hU : ∀ σ, -1 < σ → Real.exp (-W σ) = Real.exp (-c) * Real.exp (-D.W σ) := fun σ _ => by
    rw [← Real.exp_add]; simp only [hWd]; ring_nf
  have hlin : ∀ σ, -1 < σ → Real.exp (-W σ) ≤ M' * (σ + 1) := fun σ hσ => by
    rw [hU σ hσ, mul_assoc]
    exact mul_le_mul_of_nonneg_left (D.U_bounds hσ).1 (Real.exp_pos _).le
  have hbdd : ∀ σ, -1 < σ → Real.exp (-W σ) ≤ M' := fun σ hσ => by
    rw [hU σ hσ]
    exact mul_le_mul_of_nonneg_left (D.U_bounds hσ).2 (Real.exp_pos _).le
  have hsgn : ∀ σ, -1 < σ → Pr α β W σ ≤ 0 ∧ 0 ≤ Qr α β W σ := fun σ hσ => by
    obtain ⟨p, q, -⟩ := D.signs hσ
    rw [(hsc σ).1, (hsc σ).2.1]
    exact ⟨mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le p, q⟩
  have hBr : ∀ σ, Br W σ = Br D.W σ := fun σ => (hsc σ).2.2
  obtain ⟨K, hK⟩ := D.W_upper
  have ht1 : D.s1 ≤ Real.exp (2 * D.ζt) := Real.exp_le_exp.mpr (by linarith [D.h1t])
  have ht2 : Real.exp (2 * D.ζt) ≤ Real.exp (2 * D.ζ2) := Real.exp_le_exp.mpr (by linarith [D.ht2])
  obtain ⟨Γ, hgeo, hnull, hach, hint, hneg⟩ := anec_gB hW hM' hlin hbdd (K := K + c)
    (by linarith [D.s1_gt_one]) ht1 ht2
    (fun σ hσ => by rw [hBr]; exact (D.signs hσ).2.2)
    (fun σ hσ h => by rw [hBr]; exact D.Br_ds hσ h)
    (fun σ h => by rw [hBr]; exact D.Br_flat h)
    (by rw [hBr]; exact D.throat)
    (fun σ hσ => by simp only [hWd]; linarith [hK σ hσ])
  have h := hMC (gB W) (Ein (gB W)) Γ (isSpacetime_gB hW) (member_gB hW α β hsgn) (fun _ _ _ => rfl)
    (acomplete_gB hW hM' hlin hbdd _) hgeo hnull hach hint
  linarith

end Fin

end MasterConjecture
