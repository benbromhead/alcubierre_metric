import Mathlib

/-!
# Frozen-scalaron kernel (round 2, task #435, `anec-boost-frozen`)

Canonical-form algebra behind Theorem F of `boost.md`. At a point of a spacetime, write the trace-adjusted
Ricci tensor `A = Ric - (R/3) g` in a Hawking–Ellis canonical orthonormal frame (arXiv:1702.05915 §2.1,
eqs. 2.9, 2.11, 2.16, 2.18; upper indices `T^{ab}`, `η = diag(-1,1,1,1)`). Where the scalar curvature has
vanishing Hessian, the classical part of the anomaly model satisfies `S_cl(k,k) = B(k,k)` for null `k`,
with `B = (1+e) A + b A η A` (`e = -(α/3) R`, `b = β`). The clauses say: under the spectral condition,
NEC of `B` forces NEC of `A` for types I and II, and `B` always violates NEC for genuine types III and IV.
Clause 5 is the arithmetic that turns literal small curvature into the spectral condition.
Physics enters only through these explicit definitions; nothing here is a statement about quantum fields.
-/

namespace BoostFrozen

open Matrix

/-- Minkowski metric `η = diag(-1, 1, 1, 1)`. -/
def eta : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![-1, 1, 1, 1]

/-- Quadratic form `T^{ab} k_a k_b` of an upper-index tensor on a vector `k^a` (`k_a = η k`). -/
def form (T : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ) : ℝ :=
  dotProduct (eta *ᵥ k) (T *ᵥ (eta *ᵥ k))

/-- `k` is a null vector of `η`. -/
def IsNull (k : Fin 4 → ℝ) : Prop := k 0 ^ 2 = k 1 ^ 2 + k 2 ^ 2 + k 3 ^ 2

/-- Null energy condition of an upper-index symmetric tensor. -/
def NEC (T : Matrix (Fin 4) (Fin 4) ℝ) : Prop := ∀ k : Fin 4 → ℝ, IsNull k → 0 ≤ form T k

/-- `B = (1+e) T + b T η T`: the null-null part of `S_cl` at a point with frozen scalaron. -/
def Bmap (e b : ℝ) (T : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (1 + e) • T + b • (T * eta * T)

/-- Hawking–Ellis type I (eq. 2.9). -/
def typeI (ρ p1 p2 p3 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![ρ, 0, 0, 0; 0, p1, 0, 0; 0, 0, p2, 0; 0, 0, 0, p3]

/-- Hawking–Ellis type II (eq. 2.11). -/
def typeII (μ f p2 p3 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![μ + f, f, 0, 0; f, -μ + f, 0, 0; 0, 0, p2, 0; 0, 0, 0, p3]

/-- Hawking–Ellis type III (eq. 2.16). -/
def typeIII (ρ f p : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![ρ, 0, f, 0; 0, -ρ, f, 0; f, f, -ρ, 0; 0, 0, 0, p]

/-- Hawking–Ellis type IV (eq. 2.18). -/
def typeIV (ρ f p1 p2 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![ρ, f, 0, 0; f, -ρ, 0, 0; 0, 0, p1, 0; 0, 0, 0, p2]

lemma formI (ρ p1 p2 p3 : ℝ) (k : Fin 4 → ℝ) :
    form (typeI ρ p1 p2 p3) k = ρ * k 0 ^ 2 + p1 * k 1 ^ 2 + p2 * k 2 ^ 2 + p3 * k 3 ^ 2 := by
  simp only [form, dotProduct, mulVec, Fin.sum_univ_four]
  simp [typeI, eta]
  ring

lemma formBI (e b ρ p1 p2 p3 : ℝ) (k : Fin 4 → ℝ) : form (Bmap e b (typeI ρ p1 p2 p3)) k =
    k 0 ^ 2 * (-b * ρ ^ 2 + e * ρ + ρ) + k 1 ^ 2 * (b * p1 ^ 2 + e * p1 + p1)
    + k 2 ^ 2 * (b * p2 ^ 2 + e * p2 + p2) + k 3 ^ 2 * (b * p3 ^ 2 + e * p3 + p3) := by
  simp only [form, Bmap, dotProduct, mulVec, Fin.sum_univ_four, Matrix.add_apply,
    Matrix.smul_apply, Matrix.mul_apply, smul_eq_mul]
  simp [typeI, eta]
  ring

lemma formII (μ f p2 p3 : ℝ) (k : Fin 4 → ℝ) :
    form (typeII μ f p2 p3) k = f * k 0 ^ 2 - 2 * f * k 0 * k 1 + f * k 1 ^ 2 + μ * k 0 ^ 2
      - μ * k 1 ^ 2 + p2 * k 2 ^ 2 + p3 * k 3 ^ 2 := by
  simp only [form, dotProduct, mulVec, Fin.sum_univ_four]
  simp [typeII, eta]
  ring

lemma formBII (e b μ f p2 p3 : ℝ) (k : Fin 4 → ℝ) : form (Bmap e b (typeII μ f p2 p3)) k =
    k 0 ^ 2 * (-2 * b * f * μ - b * μ ^ 2 + e * f + e * μ + f + μ)
    + k 0 * k 1 * (4 * b * f * μ - 2 * e * f - 2 * f)
    + k 1 ^ 2 * (-2 * b * f * μ + b * μ ^ 2 + e * f - e * μ + f - μ)
    + k 2 ^ 2 * (b * p2 ^ 2 + e * p2 + p2) + k 3 ^ 2 * (b * p3 ^ 2 + e * p3 + p3) := by
  simp only [form, Bmap, dotProduct, mulVec, Fin.sum_univ_four, Matrix.add_apply,
    Matrix.smul_apply, Matrix.mul_apply, smul_eq_mul]
  simp [typeII, eta]
  ring

lemma formBIII (e b ρ f p : ℝ) (k : Fin 4 → ℝ) : form (Bmap e b (typeIII ρ f p)) k =
    -2 * b * f ^ 2 * k 0 * k 1 + k 0 ^ 2 * (b * f ^ 2 - b * ρ ^ 2 + e * ρ + ρ)
    + k 0 * k 2 * (4 * b * f * ρ - 2 * e * f - 2 * f) + k 1 ^ 2 * (b * f ^ 2 + b * ρ ^ 2 - e * ρ - ρ)
    + k 1 * k 2 * (-4 * b * f * ρ + 2 * e * f + 2 * f) + k 2 ^ 2 * (b * ρ ^ 2 - e * ρ - ρ)
    + k 3 ^ 2 * (b * p ^ 2 + e * p + p) := by
  simp only [form, Bmap, dotProduct, mulVec, Fin.sum_univ_four, Matrix.add_apply,
    Matrix.smul_apply, Matrix.mul_apply, smul_eq_mul]
  simp [typeIII, eta]
  ring

lemma formBIV (e b ρ f p1 p2 : ℝ) (k : Fin 4 → ℝ) : form (Bmap e b (typeIV ρ f p1 p2)) k =
    k 0 ^ 2 * (b * f ^ 2 - b * ρ ^ 2 + e * ρ + ρ) + k 0 * k 1 * (4 * b * f * ρ - 2 * e * f - 2 * f)
    + k 1 ^ 2 * (-b * f ^ 2 + b * ρ ^ 2 - e * ρ - ρ) + k 2 ^ 2 * (b * p1 ^ 2 + e * p1 + p1)
    + k 3 ^ 2 * (b * p2 ^ 2 + e * p2 + p2) := by
  simp only [form, Bmap, dotProduct, mulVec, Fin.sum_univ_four, Matrix.add_apply,
    Matrix.smul_apply, Matrix.mul_apply, smul_eq_mul]
  simp [typeIV, eta]
  ring

/-- From `0 ≤ x * y` and `0 < y`, `0 ≤ x`. -/
lemma nonneg_of_mul_pos_right' {x y : ℝ} (h : 0 ≤ x * y) (hy : 0 < y) : 0 ≤ x := by
  by_contra hx
  push_neg at hx
  have := mul_neg_of_neg_of_pos hx hy
  linarith

/-- The `w`-family of null vectors `((w²+1)/2, (1-w²)/2, w, 0)` (and its `k 3` twin) isolates the
transverse coefficients of a type II form. -/
lemma typeII_coeff (e b μ f q : ℝ) (hf : 0 ≤ f * (1 + e - 2 * b * μ))
    (h : ∀ w : ℝ, 0 ≤ f * (1 + e - 2 * b * μ) * w ^ 4 + (q + μ) * (1 + e + b * (q - μ)) * w ^ 2)
    (hq : 0 < 1 + e + b * (q - μ)) : 0 ≤ q + μ := by
  set F := f * (1 + e - 2 * b * μ) with hF
  set D := (q + μ) * (1 + e + b * (q - μ)) with hD
  suffices hD0 : 0 ≤ D from nonneg_of_mul_pos_right' hD0 hq
  by_contra hneg
  push_neg at hneg
  set δ := -D / (2 * (F + 1)) with hδ
  have hδpos : 0 < δ := by
    apply div_pos (by linarith) (by linarith)
  set w := δ / (1 + δ) with hw
  have hwpos : 0 < w := div_pos hδpos (by linarith)
  have hw1 : w < 1 := by rw [hw, div_lt_one (by linarith)]; linarith
  have hwδ : w < δ := by
    rw [hw, div_lt_iff₀ (by linarith)]; nlinarith
  have hFδ : (F + 1) * δ = -D / 2 := by
    rw [hδ]; field_simp
  have h1 : F * w ^ 2 + D < 0 := by
    have hw2 : w ^ 2 ≤ w := by nlinarith
    have : F * w ^ 2 ≤ (F + 1) * δ := by nlinarith
    linarith
  have h2 := h w
  have hw2pos : 0 < w ^ 2 := by positivity
  nlinarith

/-- **Frozen-scalaron kernel.**
(1) type I and (2) type II: under the spectral condition, NEC of `B` implies NEC of the tensor;
(3) type III and (4) type IV with `f ≠ 0`: `B` violates NEC whenever `1 + e - 2 b ρ ≠ 0`;
(5) literal smallness `|α||R| ≤ c`, `|β||x|, |β||y| ≤ c + |β||R|/2`, `c (7 + 3|β|/|α|) < 3` gives the
spectral inequality `0 < 1 - α R/3 + β (x + y)`. -/
theorem frozen_kernel :
    (∀ e b ρ p1 p2 p3 : ℝ, 0 < 1 + e + b * (p1 - ρ) → 0 < 1 + e + b * (p2 - ρ) →
        0 < 1 + e + b * (p3 - ρ) → NEC (Bmap e b (typeI ρ p1 p2 p3)) → NEC (typeI ρ p1 p2 p3)) ∧
    (∀ e b μ f p2 p3 : ℝ, 0 < 1 + e - 2 * b * μ → 0 < 1 + e + b * (p2 - μ) →
        0 < 1 + e + b * (p3 - μ) → NEC (Bmap e b (typeII μ f p2 p3)) → NEC (typeII μ f p2 p3)) ∧
    (∀ e b ρ f p : ℝ, 1 + e - 2 * b * ρ ≠ 0 → f ≠ 0 → ¬ NEC (Bmap e b (typeIII ρ f p))) ∧
    (∀ e b ρ f p1 p2 : ℝ, 1 + e - 2 * b * ρ ≠ 0 → f ≠ 0 → ¬ NEC (Bmap e b (typeIV ρ f p1 p2))) ∧
    (∀ α β c R x y : ℝ, α ≠ 0 → |α| * |R| ≤ c → |β| * |x| ≤ c + |β| * |R| / 2 →
        |β| * |y| ≤ c + |β| * |R| / 2 → c * (7 + 3 * |β| / |α|) < 3 →
        0 < 1 - α * R / 3 + β * (x + y)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- type I
    intro e b ρ p1 p2 p3 h1 h2 h3 hB k hk
    have t1 := hB ![1, 1, 0, 0] (by simp [IsNull])
    have t2 := hB ![1, 0, 1, 0] (by simp [IsNull])
    have t3 := hB ![1, 0, 0, 1] (by simp [IsNull])
    rw [formBI] at t1 t2 t3
    simp at t1 t2 t3
    have q1 : 0 ≤ p1 + ρ := nonneg_of_mul_pos_right' (by nlinarith) h1
    have q2 : 0 ≤ p2 + ρ := nonneg_of_mul_pos_right' (by nlinarith) h2
    have q3 : 0 ≤ p3 + ρ := nonneg_of_mul_pos_right' (by nlinarith) h3
    rw [formI]
    unfold IsNull at hk
    have : ρ * k 0 ^ 2 + p1 * k 1 ^ 2 + p2 * k 2 ^ 2 + p3 * k 3 ^ 2
        = (p1 + ρ) * k 1 ^ 2 + (p2 + ρ) * k 2 ^ 2 + (p3 + ρ) * k 3 ^ 2 := by
      linear_combination ρ * hk
    rw [this]
    positivity
  · -- type II
    intro e b μ f p2 p3 h0 h2 h3 hB k hk
    have tf := hB ![1, -1, 0, 0] (by simp [IsNull])
    rw [formBII] at tf
    simp at tf
    have hfB : 0 ≤ f * (1 + e - 2 * b * μ) := by nlinarith
    have hf : 0 ≤ f := nonneg_of_mul_pos_right' hfB h0
    have q2 : 0 ≤ p2 + μ := by
      refine typeII_coeff e b μ f p2 hfB (fun w => ?_) h2
      have := hB ![(w ^ 2 + 1) / 2, (1 - w ^ 2) / 2, w, 0] (by simp [IsNull]; ring)
      rw [formBII] at this
      simp at this
      nlinarith
    have q3 : 0 ≤ p3 + μ := by
      refine typeII_coeff e b μ f p3 hfB (fun w => ?_) h3
      have := hB ![(w ^ 2 + 1) / 2, (1 - w ^ 2) / 2, 0, w] (by simp [IsNull]; ring)
      rw [formBII] at this
      simp at this
      nlinarith
    rw [formII]
    unfold IsNull at hk
    have : f * k 0 ^ 2 - 2 * f * k 0 * k 1 + f * k 1 ^ 2 + μ * k 0 ^ 2 - μ * k 1 ^ 2
        + p2 * k 2 ^ 2 + p3 * k 3 ^ 2
        = f * (k 0 - k 1) ^ 2 + (p2 + μ) * k 2 ^ 2 + (p3 + μ) * k 3 ^ 2 := by
      linear_combination μ * hk
    rw [this]
    positivity
  · -- type III
    intro e b ρ f p hρ hf hB
    set F := f * (1 + e - 2 * b * ρ) with hF
    have hF0 : F ≠ 0 := mul_ne_zero hf hρ
    set s := (|b| * f ^ 2 + 1) / F with hs
    have := hB ![(1 + s ^ 2) / 2, (s ^ 2 - 1) / 2, s, 0] (by simp [IsNull]; ring)
    rw [formBIII] at this
    simp at this
    have hsF : F * s = |b| * f ^ 2 + 1 := by rw [hs]; field_simp
    have hbf : b * f ^ 2 ≤ |b| * f ^ 2 :=
      mul_le_mul_of_nonneg_right (le_abs_self b) (sq_nonneg f)
    have key : b * f ^ 2 - 2 * (F * s) < 0 := by rw [hsF]; nlinarith [abs_nonneg b, sq_nonneg f]
    apply absurd this
    push_neg
    have : ((1 + s ^ 2) / 2) ^ 2 * (b * f ^ 2 - b * ρ ^ 2 + e * ρ + ρ)
        + -2 * b * f ^ 2 * ((1 + s ^ 2) / 2) * ((s ^ 2 - 1) / 2)
        + (1 + s ^ 2) / 2 * s * (4 * b * f * ρ - 2 * e * f - 2 * f)
        + ((s ^ 2 - 1) / 2) ^ 2 * (b * f ^ 2 + b * ρ ^ 2 - e * ρ - ρ)
        + (s ^ 2 - 1) / 2 * s * (-4 * b * f * ρ + 2 * e * f + 2 * f)
        + s ^ 2 * (b * ρ ^ 2 - e * ρ - ρ) = b * f ^ 2 - 2 * (F * s) := by
      rw [hF]; ring
    linarith [this]
  · -- type IV
    intro e b ρ f p1 p2 hρ hf hB
    set F := f * (1 + e - 2 * b * ρ) with hF
    have hF0 : F ≠ 0 := mul_ne_zero hf hρ
    have tp := hB ![1, 1, 0, 0] (by simp [IsNull])
    have tm := hB ![1, -1, 0, 0] (by simp [IsNull])
    rw [formBIV] at tp tm
    simp at tp tm
    have ep : (b * f ^ 2 - b * ρ ^ 2 + e * ρ + ρ) + (4 * b * f * ρ - 2 * e * f - 2 * f)
        + (-b * f ^ 2 + b * ρ ^ 2 - e * ρ - ρ) = -2 * F := by rw [hF]; ring
    have em : (b * f ^ 2 - b * ρ ^ 2 + e * ρ + ρ) - (4 * b * f * ρ - 2 * e * f - 2 * f)
        + (-b * f ^ 2 + b * ρ ^ 2 - e * ρ - ρ) = 2 * F := by rw [hF]; ring
    rcases lt_or_gt_of_ne hF0 with hneg | hpos
    · linarith
    · linarith
  · -- smallness ⇒ spectral condition
    intro α β c R x y hα hR hx hy hc
    have hA : 0 < |α| := abs_pos.mpr hα
    have hRle : |R| ≤ c / |α| := by
      rw [le_div_iff₀ hA]; linarith [mul_comm |α| |R|]
    have hbR : |β| * |R| ≤ c * (|β| / |α|) := by
      calc |β| * |R| ≤ |β| * (c / |α|) := mul_le_mul_of_nonneg_left hRle (abs_nonneg β)
        _ = c * (|β| / |α|) := by ring
    have hc' : 7 * c + 3 * (c * (|β| / |α|)) < 3 := by
      have : c * (7 + 3 * |β| / |α|) = 7 * c + 3 * (c * (|β| / |α|)) := by ring
      linarith
    have hxy : -(|β| * |x| + |β| * |y|) ≤ β * (x + y) := by
      have h1 : |β * (x + y)| ≤ |β| * |x| + |β| * |y| := by
        rw [abs_mul]
        calc |β| * |x + y| ≤ |β| * (|x| + |y|) :=
              mul_le_mul_of_nonneg_left (abs_add_le x y) (abs_nonneg β)
          _ = |β| * |x| + |β| * |y| := by ring
      linarith [neg_abs_le (β * (x + y))]
    have haR : α * R ≤ c := by
      calc α * R ≤ |α * R| := le_abs_self _
        _ = |α| * |R| := abs_mul α R
        _ ≤ c := hR
    nlinarith [abs_nonneg β, abs_nonneg R]

end BoostFrozen
