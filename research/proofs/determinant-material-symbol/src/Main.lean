import Mathlib

open Matrix
noncomputable section
namespace ElasticDet

abbrev V := Fin 3 → ℝ
abbrev M := Matrix (Fin 3) (Fin 3) ℝ

def Q (e : ℝ) (P : M) : M := (2 * e)⁻¹ • (e • (1 : M) + P)

def W (e : ℝ) (P B : M) : ℝ :=
  e * (1 - Q e P + Q e P * B).det

def rest (e : ℝ) (P D : M) : ℝ := W e P (D * Dᵀ)

def H (e : ℝ) (P D : M) : M := ((Q e P)⁻¹ - 1 + D * Dᵀ)⁻¹

def pair (L : M) (x y : V) : ℝ := x ⬝ᵥ (L *ᵥ y)

-- At rest, contract 2 W_B dX dX - W g against (τ,x) twice.
def stressPath (e : ℝ) (P D : M) (τ : ℝ) (x : V) (t : ℝ) : ℝ :=
  2 * W e P (D * Dᵀ + t • vecMulVec (D *ᵥ x) (D *ᵥ x)) -
    t * (x ⬝ᵥ x - τ ^ 2) * rest e P D

-- Perturb the full label gradient (v,D) by t a ⊗ (ω,n).
def wavePath (e : ℝ) (P D : M) (a n : V) (ω t : ℝ) : ℝ :=
  let F := D + t • vecMulVec a n
  let v := (t * ω) • a
  W e P (F * Fᵀ - vecMulVec v v)

def kinetic (e : ℝ) (P D : M) (a : V) : ℝ :=
  2 * rest e P D * pair (H e P D) a a

def acoustic (e : ℝ) (P D : M) (a n : V) : ℝ :=
  let w := D *ᵥ n
  let L := H e P D
  2 * rest e P D * ((n ⬝ᵥ n - pair L w w) * pair L a a + pair L a w ^ 2)

private lemma positive {L : M} (h : L.PosDef) {x : V} (hx : x ≠ 0) :
    0 < x ⬝ᵥ (L *ᵥ x) := by
  simpa only [star_trivial] using h.dotProduct_mulVec_pos hx

private lemma nonnegative {L : M} (h : L.PosDef) (x : V) :
    0 ≤ x ⬝ᵥ (L *ᵥ x) := by
  simpa only [star_trivial] using h.posSemidef.dotProduct_mulVec_nonneg x

private lemma symm_pair {L : M} (h : L.PosDef) (x y : V) :
    x ⬝ᵥ (L *ᵥ y) = y ⬝ᵥ (L *ᵥ x) := by
  have hs : Lᵀ = L := by simpa only [conjTranspose_eq_transpose_of_trivial] using h.isHermitian.eq
  rw [dotProduct_mulVec, ← mulVec_transpose, hs, dotProduct_comm]

private lemma inv_mul {L : M} (h : L.PosDef) : L * L⁻¹ = 1 :=
  mul_nonsing_inv L (isUnit_iff_ne_zero.mpr h.det_pos.ne')

private lemma shift_pos {R : M} (hr : R.PosDef) (hs : (1 - R).PosDef) :
    (R⁻¹ - 1).PosDef := by
  refine posDef_iff_dotProduct_mulVec.mpr ⟨hr.inv.isHermitian.sub isHermitian_one, ?_⟩
  intro x hx
  rw [star_trivial]
  let y := R⁻¹ *ᵥ x
  have hy : R *ᵥ y = x := by dsimp [y]; rw [mulVec_mulVec, inv_mul hr, one_mulVec]
  have h := add_pos_of_nonneg_of_pos (nonnegative hr (y - x)) (positive hs hx)
  rw [mulVec_sub, sub_dotProduct, dotProduct_sub, dotProduct_sub, symm_pair hr y x,
    hy, sub_mulVec, one_mulVec, dotProduct_sub, dotProduct_comm y x] at h
  rw [sub_mulVec, one_mulVec, dotProduct_sub]
  change 0 < x ⬝ᵥ y - x ⬝ᵥ x
  linarith only [h]

-- Complete a square without assuming D is invertible.
private lemma contraction {C D : M} (hc : C.PosDef) (hl : (C + D * Dᵀ).PosDef)
    {n : V} (hn : n ≠ 0) :
    pair (C + D * Dᵀ)⁻¹ (D *ᵥ n) (D *ᵥ n) < n ⬝ᵥ n := by
  let y := (C + D * Dᵀ)⁻¹ *ᵥ (D *ᵥ n)
  have hy : (C + D * Dᵀ) *ᵥ y = D *ᵥ n := by
    dsimp [y]; rw [mulVec_mulVec, inv_mul hl, one_mulVec]
  change (D *ᵥ n) ⬝ᵥ y < n ⬝ᵥ n
  by_cases hz : y = 0
  · rw [hz, dotProduct_zero]
    simpa only [one_mulVec] using positive (PosDef.one : (1 : M).PosDef) hn
  have h := add_pos_of_pos_of_nonneg (positive hc hz)
    (nonnegative (PosDef.one : (1 : M).PosDef) (n - Dᵀ *ᵥ y))
  have eq := congrArg (fun z : V => y ⬝ᵥ z) hy
  simp only [add_mulVec, ← mulVec_mulVec, dotProduct_add] at eq
  rw [dotProduct_mulVec y D, ← mulVec_transpose, dotProduct_comm y (D *ᵥ n)] at eq
  rw [one_mulVec, sub_dotProduct, dotProduct_sub, dotProduct_sub,
    dotProduct_comm (Dᵀ *ᵥ y) n, dotProduct_mulVec n, vecMul_transpose] at h
  linarith only [h, eq]

private lemma gram_bound {L : M} (hl : L.PosDef) {a : V} (ha : a ≠ 0) (w : V) :
    pair L a w ^ 2 ≤ pair L a a * pair L w w := by
  have h := nonnegative hl ((pair L a a) • w - (pair L a w) • a)
  simp only [pair, mulVec_sub, mulVec_smul, dotProduct_sub, sub_dotProduct,
    smul_dotProduct, dotProduct_smul, smul_eq_mul, symm_pair hl w a] at h
  unfold pair
  apply le_of_mul_le_mul_left _ (positive hl ha)
  linarith only [h]

-- Reduce the sum of two outer products to a 2 by 2 determinant.
private lemma rank_two (a b x y : V) :
    (1 + (vecMulVec a x + vecMulVec b y)).det =
      (1 + x ⬝ᵥ a) * (1 + y ⬝ᵥ b) - (x ⬝ᵥ b) * (y ⬝ᵥ a) := by
  let U : Matrix (Fin 3) (Fin 2) ℝ := Matrix.of fun i j => ![a i, b i] j
  let T : Matrix (Fin 2) (Fin 3) ℝ := Matrix.of fun i j => ![x j, y j] i
  have hu : U * T = vecMulVec a x + vecMulVec b y := by
    ext i j; simp [U, T, mul_apply, Fin.sum_univ_two, vecMulVec_apply]
  rw [← hu, det_one_add_mul_comm, det_fin_two]
  simp [T, U, one_apply, mul_apply, dotProduct]

private lemma factor_energy {e : ℝ} {P : M} (hq : (Q e P).PosDef) (B : M) :
    W e P B = e * (Q e P).det * ((Q e P)⁻¹ - 1 + B).det := by
  rw [W, mul_assoc, ← det_mul, mul_add, mul_sub, inv_mul hq, mul_one]

private lemma update_energy {e : ℝ} {P D : M} (hq : (Q e P).PosDef)
    (hl : ((Q e P)⁻¹ - 1 + D * Dᵀ).PosDef) (B : M) :
    W e P (D * Dᵀ + B) = rest e P D * (1 + H e P D * B).det := by
  rw [rest, factor_energy hq, factor_energy hq, mul_assoc (e * _), ← det_mul,
    H, mul_add, mul_one, ← Matrix.mul_assoc, inv_mul hl, one_mul, add_assoc]

private lemma stress_deriv {e : ℝ} {P D : M} (hq : (Q e P).PosDef)
    (hl : ((Q e P)⁻¹ - 1 + D * Dᵀ).PosDef) (τ : ℝ) (x : V) :
    HasDerivAt (stressPath e P D τ x)
      (rest e P D * (τ ^ 2 + 2 * pair (H e P D) (D *ᵥ x) (D *ᵥ x) - x ⬝ᵥ x)) 0 := by
  let m := pair (H e P D) (D *ᵥ x) (D *ᵥ x)
  have h : stressPath e P D τ x = fun t =>
      2 * rest e P D + t * (rest e P D * (τ ^ 2 + 2 * m - x ⬝ᵥ x)) := by
    funext t
    rw [stressPath, update_energy hq hl, Matrix.mul_smul, mul_vecMulVec,
      ← vecMulVec_smul, ← add_zero (vecMulVec _ _)]
    have hz : (0 : M) = vecMulVec (0 : V) (0 : V) := by ext; simp
    rw [hz, rank_two]
    simp [m, pair, smul_dotProduct]
    ring
  rw [h]
  simpa using (((hasDerivAt_id' (0 : ℝ)).mul_const
    (rest e P D * (τ ^ 2 + 2 * m - x ⬝ᵥ x))).const_add (2 * rest e P D))

private lemma wave_increment (D : M) (a n : V) (ω t : ℝ) :
    (D + t • vecMulVec a n) * (D + t • vecMulVec a n)ᵀ -
      vecMulVec ((t * ω) • a) ((t * ω) • a) =
    D * Dᵀ + (vecMulVec a (t • (D *ᵥ n) + (t^2 * (n ⬝ᵥ n - ω^2)) • a) +
      vecMulVec (D *ᵥ n) (t • a)) := by
  rw [transpose_add, transpose_smul, transpose_vecMulVec, add_mul, mul_add, mul_add,
    Matrix.mul_smul, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul,
    mul_vecMulVec, vecMulVec_mul_vecMulVec, vecMulVec_mul, vecMul_transpose,
    smul_vecMulVec, vecMulVec_add]
  simp only [vecMulVec_smul]
  module

private lemma quadratic_second (E b c : ℝ) :
    HasDerivAt (deriv (fun t : ℝ => E * (1 + 2*t*b + t^2*c))) (2*E*c) 0 := by
  have h : deriv (fun t : ℝ => E * (1 + 2*t*b + t^2*c)) =
      fun t => 2*E*b + t*(2*E*c) := by
    funext t
    have ht := hasDerivAt_id' t
    have hd := ((((ht.const_mul 2).mul_const b).const_add 1).add
      ((ht.pow 2).mul_const c)).const_mul E
    convert hd.deriv using 1
    norm_num
    ring
  rw [h]
  simpa using (((hasDerivAt_id' (0 : ℝ)).mul_const (2*E*c)).const_add (2*E*b))

private lemma wave_deriv {e : ℝ} {P D : M} (hq : (Q e P).PosDef)
    (hl : ((Q e P)⁻¹ - 1 + D * Dᵀ).PosDef) (a n : V) (ω : ℝ) :
    HasDerivAt (deriv (wavePath e P D a n ω))
      (acoustic e P D a n - ω ^ 2 * kinetic e P D a) 0 := by
  let L := H e P D
  let w := D *ᵥ n
  let c := (n ⬝ᵥ n - ω^2 - pair L w w) * pair L a a + pair L a w ^ 2
  have h : wavePath e P D a n ω = fun t =>
      rest e P D * (1 + 2*t*pair L a w + t^2*c) := by
    funext t
    dsimp only [wavePath]
    rw [wave_increment, update_energy hq hl, mul_add, mul_vecMulVec, mul_vecMulVec, rank_two]
    simp only [c, L, w, pair, add_dotProduct, smul_dotProduct, smul_eq_mul,
      symm_pair (show (H e P D).PosDef from hl.inv) (D *ᵥ n) a]
    ring
  rw [h]
  convert quadratic_second (rest e P D) (pair L a w) c using 1
  dsimp [c, L, w, acoustic, kinetic]
  ring

theorem determinant_material (e : ℝ) (P : M)
    (hp : (e • (1 : M) + P).PosDef) (hm : (e • (1 : M) - P).PosDef) :
    0 < e ∧ W e P 1 = e ∧
    (∀ (τ : ℝ) (x : V), HasDerivAt (stressPath e P 1 τ x) (e * τ ^ 2 + pair P x x) 0) ∧
    ∀ D : M, 0 < rest e P D ∧
      (∀ (τ : ℝ) (x : V), HasDerivAt (stressPath e P D τ x)
        (rest e P D * (τ ^ 2 + 2 * pair (H e P D) (D *ᵥ x) (D *ᵥ x) - x ⬝ᵥ x)) 0) ∧
      (∀ x : V, D *ᵥ x ≠ 0 → |deriv (stressPath e P D 0 x) 0| < rest e P D * (x ⬝ᵥ x)) ∧
      (∀ (a n : V) (ω : ℝ), HasDerivAt (deriv (wavePath e P D a n ω))
        (acoustic e P D a n - ω ^ 2 * kinetic e P D a) 0) ∧
      (∀ a : V, a ≠ 0 → 0 < kinetic e P D a) ∧
      (∀ a n : V, a ≠ 0 → n ≠ 0 →
        0 < acoustic e P D a n ∧ acoustic e P D a n ≤ n ⬝ᵥ n * kinetic e P D a) ∧
      (∀ n : V, acoustic e P D (D *ᵥ n) n = n ⬝ᵥ n * kinetic e P D (D *ᵥ n)) := by
  have he : 0 < e := by
    have h : 0 < (e • (1 : M) + P + (e • (1 : M) - P)) 0 0 := (hp.add hm).diag_pos
    simp at h
    linarith
  have hi : 0 < (2 * e)⁻¹ := by positivity
  have hq : (Q e P).PosDef := hp.smul hi
  have hc : ((Q e P)⁻¹ - 1).PosDef := by
    apply shift_pos hq
    have h : 1 - Q e P = (2 * e)⁻¹ • (e • (1 : M) - P) := by
      rw [sub_eq_iff_eq_add, Q, ← smul_add,
        show e • (1 : M) - P + (e • (1 : M) + P) = (2 * e) • (1 : M) by module,
        inv_smul_smul₀ (by positivity : 2 * e ≠ 0)]
    rw [h]
    exact hm.smul hi
  have hl (D : M) : ((Q e P)⁻¹ - 1 + D * Dᵀ).PosDef := by
    apply hc.add_posSemidef
    simpa only [conjTranspose_eq_transpose_of_trivial] using posSemidef_self_mul_conjTranspose D
  have hw : W e P 1 = e := by simp [W]
  refine ⟨he, hw, ?_, ?_⟩
  · intro τ x
    convert stress_deriv hq (hl 1) τ x using 1
    simp only [H, rest, transpose_one, mul_one, sub_add_cancel,
      nonsing_inv_nonsing_inv _ (isUnit_iff_ne_zero.mpr hq.det_pos.ne'), hw, one_mulVec]
    simp only [pair, Q, smul_mulVec, add_mulVec, one_mulVec, dotProduct_smul,
      dotProduct_add, smul_eq_mul]
    field_simp
    ring
  intro D
  have hL : (H e P D).PosDef := (hl D).inv
  have hE : 0 < rest e P D := by
    rw [rest, factor_energy hq]; exact mul_pos (mul_pos he hq.det_pos) (hl D).det_pos
  have hs := stress_deriv hq (hl D)
  refine ⟨hE, hs, ?_, wave_deriv hq (hl D), ?_, ?_, ?_⟩
  · intro x hx
    have hx' : x ≠ 0 := fun h => hx (by rw [h, mulVec_zero])
    have hp' : 0 < pair (H e P D) (D *ᵥ x) (D *ᵥ x) := positive hL hx
    have hh : pair (H e P D) (D *ᵥ x) (D *ᵥ x) < x ⬝ᵥ x := contraction hc (hl D) hx'
    rw [(hs 0 x).deriv, abs_mul, abs_of_pos hE]
    apply mul_lt_mul_of_pos_left _ hE
    exact abs_lt.mpr ⟨by linarith, by linarith⟩
  · intro a ha
    exact mul_pos (by positivity : 0 < 2 * rest e P D) (positive hL ha)
  · intro a n ha hn
    have hα : 0 < pair (H e P D) a a := positive hL ha
    have hγ : pair (H e P D) (D *ᵥ n) (D *ᵥ n) < n ⬝ᵥ n := contraction hc (hl D) hn
    have hβ := gram_bound hL ha (D *ᵥ n)
    dsimp only [acoustic, kinetic]
    constructor
    · exact mul_pos (by positivity) (add_pos_of_pos_of_nonneg
        (mul_pos (sub_pos.mpr hγ) hα) (sq_nonneg _))
    · calc
        _ ≤ 2 * rest e P D * ((n ⬝ᵥ n) * pair (H e P D) a a) :=
          mul_le_mul_of_nonneg_left (by linarith only [hβ]) (by positivity)
        _ = _ := by ring
  · intro n
    dsimp only [acoustic, kinetic]
    ring

end ElasticDet
