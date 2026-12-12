import Mathlib

/-!
Corner {α = 0, β < 0}, WEC law: symmetric classes g = u⁻²(M₂ × N₂), M₂ of
curvature κ, N₂ of curvature -κ (κ = 1: dS₂ × H²; κ = 0: plane; κ = -1:
AdS₂ × S², i.e. spherical symmetry), task #518 (corner2.md sec. 7).
(1) Lemma 1 for every real κ (same variables as anec-corner-plane clause 1).
(2) Trapping lemma: if φ > 0 on [0,∞) and φ φ' ≤ -c < 0 wherever φ² < ε,
    then φ² ≥ ε on [0,∞).
(3) dS₂-end algebra: with e = φ', d = du(x̂), Lemma 1 (|du|² ≥ 1/(2b) - φ²)
    and backward concavity along both past null directions over affine
    length s, smallness of φ forces e < 0 and φ (-e) ≥ s/(8b).
-/

namespace CornerSym

theorem alg1 (b u ukk ull ukl uk ul κ : ℝ) (hb : 0 < b) (hu : 0 < u) (hkk : ukk ≤ 0) (hll : ull ≤ 0)
    (hN1 : ∀ s : ℝ, 0 < s → s * ukk + 2 * ukl + ull / s ≤ 2 * κ * u)
    (hN2 : ∀ s : ℝ, 0 < s → u * (s * ukk - 2 * ukl + ull / s) + 6 * uk * ul - κ * u ^ 2 ≤ -3 / b)
    (hNEC : 0 ≤ ukk * (1 / (2 * b) + 2 * uk * ul - κ * u ^ 2)) :
    uk * ul ≤ -1 / (4 * b) + κ * u ^ 2 / 2 := by
  rcases lt_or_eq_of_le hkk with hlt | heq
  · have h : 1 / (2 * b) + 2 * uk * ul - κ * u ^ 2 ≤ 0 := by
      by_contra hc
      push Not at hc
      have := mul_neg_of_neg_of_pos hlt hc
      linarith
    have e1 : 1 / (2 * b) = 2 * (1 / (4 * b)) := by field_simp; ring
    have e2 : -1 / (4 * b) = -(1 / (4 * b)) := by ring
    rw [e1] at h; rw [e2]; nlinarith
  · subst heq
    have hkl : ukl ≤ κ * u := by
      by_contra hc
      push Not at hc
      have hd : 0 < ukl - κ * u := by linarith
      have hs : 0 < (-ull + 1) / (ukl - κ * u) := div_pos (by linarith) hd
      have h := hN1 _ hs
      have h2 : ull / ((-ull + 1) / (ukl - κ * u)) = ull * (ukl - κ * u) / (-ull + 1) := by
        field_simp
      rw [h2] at h
      have h3 : ull * (ukl - κ * u) / (-ull + 1) > -(ukl - κ * u) := by
        rw [gt_iff_lt, lt_div_iff₀ (by linarith)]
        nlinarith
      nlinarith
    have key : 6 * uk * ul + 3 / b ≤ 3 * κ * u ^ 2 := by
      by_contra hc
      push Not at hc
      set d := 6 * uk * ul + 3 / b - 3 * κ * u ^ 2 with hd
      have hdpos : 0 < d := by linarith
      have hs : 0 < (u * (-ull) + 1) / d := div_pos (by nlinarith) hdpos
      have h := hN2 _ hs
      have h2 : u * (((u * (-ull) + 1) / d) * 0 - 2 * ukl + ull / ((u * (-ull) + 1) / d))
          = -2 * u * ukl + u * ull * d / (u * (-ull) + 1) := by
        field_simp
        ring
      rw [h2] at h
      have h3 : u * ull * d / (u * (-ull) + 1) > -d := by
        rw [gt_iff_lt, lt_div_iff₀ (by nlinarith)]
        nlinarith
      have h4 : -2 * u * ukl ≥ -2 * u * (κ * u) := by nlinarith
      have e3 : (3:ℝ) / b = -(-3 / b) := by ring
      nlinarith
    have e4 : (3:ℝ) / b = 12 * (1 / (4 * b)) := by field_simp; ring
    have e2 : -1 / (4 * b) = -(1 / (4 * b)) := by ring
    rw [e4] at key; rw [e2]; nlinarith [sq_nonneg u, show 0 < 1 / (4 * b) by positivity]

theorem trap (φ φ' : ℝ → ℝ) (ε c : ℝ) (hc : 0 < c)
    (hd : ∀ x : ℝ, 0 ≤ x → HasDerivAt φ (φ' x) x)
    (hpos : ∀ x : ℝ, 0 ≤ x → 0 < φ x)
    (h : ∀ x : ℝ, 0 ≤ x → φ x ^ 2 < ε → φ x * φ' x ≤ -c) :
    ∀ x : ℝ, 0 ≤ x → ε ≤ φ x ^ 2 := by
  intro x₀ hx₀
  by_contra hlt
  push Not at hlt
  set b := x₀ + φ x₀ ^ 2 / c + 1 with hbdef
  have hb : x₀ ≤ b := by
    have : 0 ≤ φ x₀ ^ 2 / c := by positivity
    linarith
  have hderf : ∀ x, 0 ≤ x → HasDerivAt (fun y => φ y ^ 2) (2 * φ x * φ' x) x := by
    intro x hx
    have := (hd x hx).pow 2
    convert this using 1
    ring
  have hB : ∀ x : ℝ, HasDerivAt (fun y => φ x₀ ^ 2 - c * (y - x₀)) (-c) x := by
    intro x
    simpa using (((hasDerivAt_id x).sub_const x₀).const_mul c).const_sub (φ x₀ ^ 2)
  have key := image_le_of_deriv_right_lt_deriv_boundary'
    (f := fun y => φ y ^ 2) (f' := fun x => 2 * φ x * φ' x) (a := x₀) (b := b)
    (B := fun x => φ x₀ ^ 2 - c * (x - x₀)) (B' := fun _ => -c)
    (fun x hx => (hderf x (le_trans hx₀ hx.1)).continuousAt.continuousWithinAt)
    (fun x hx => (hderf x (le_trans hx₀ hx.1)).hasDerivWithinAt)
    (by simp)
    (fun x _ => (hB x).continuousAt.continuousWithinAt)
    (fun x _ => (hB x).hasDerivWithinAt)
    (fun x hx hfx => by
      have hx0 : 0 ≤ x := le_trans hx₀ hx.1
      have hlt2 : φ x ^ 2 < ε := by
        have e1 : φ x ^ 2 = φ x₀ ^ 2 - c * (x - x₀) := hfx
        have : 0 ≤ c * (x - x₀) := mul_nonneg hc.le (by linarith [hx.1])
        linarith
      have := h x hx0 hlt2
      show 2 * φ x * φ' x < -c
      nlinarith)
  have hbI : b ∈ Set.Icc x₀ b := ⟨hb, le_refl _⟩
  have h5 : φ b ^ 2 ≤ φ x₀ ^ 2 - c * (b - x₀) := key hbI
  have e : c * (b - x₀) = φ x₀ ^ 2 + c := by
    rw [hbdef]; field_simp; ring
  nlinarith [sq_nonneg (φ b)]

theorem endalg (b s φ e d : ℝ) (hb : 0 < b) (hs : 0 < s) (hφ : 0 < φ)
    (hL : 1 / (2 * b) - φ ^ 2 ≤ d ^ 2 - e ^ 2)
    (h1 : s * (e + d) ≤ φ) (h2 : s * (e - d) ≤ φ)
    (hsmall : φ ^ 2 * (1 + 1 / s ^ 2) < 1 / (4 * b)) :
    e < 0 ∧ s / (8 * b) ≤ φ * (-e) := by
  have hs2 : 0 < s ^ 2 := by positivity
  have hq : 0 < 1 / (4 * b) := by positivity
  have e8 : 1 / (2 * b) = 2 * (1 / (4 * b)) := by field_simp; ring
  have hsm : φ ^ 2 * s ^ 2 + φ ^ 2 < s ^ 2 * (1 / (4 * b)) := by
    have : φ ^ 2 * (1 + 1 / s ^ 2) * s ^ 2 = φ ^ 2 * s ^ 2 + φ ^ 2 := by field_simp
    nlinarith
  -- s |d| ≤ φ - s e
  have had : s * |d| ≤ φ - s * e := by
    rcases abs_cases d with ⟨hd, _⟩ | ⟨hd, _⟩ <;> rw [hd] <;> nlinarith
  have hpos' : 0 ≤ φ - s * e := le_trans (by positivity) had
  have hsq : s ^ 2 * d ^ 2 ≤ (φ - s * e) ^ 2 := by
    have : (s * |d|) ^ 2 ≤ (φ - s * e) ^ 2 := pow_le_pow_left₀ (by positivity) had 2
    rwa [mul_pow, sq_abs] at this
  have he : e < 0 := by
    by_contra hc
    push Not at hc
    -- then s^2 d^2 ≤ φ^2 (since 0 ≤ φ - s e ≤ φ)
    have : (φ - s * e) ^ 2 ≤ φ ^ 2 := by nlinarith [mul_nonneg hs.le hc, hpos']
    rw [e8] at hL
    nlinarith
  refine ⟨he, ?_⟩
  rw [e8] at hL
  -- s^2(d^2 - e^2) ≤ φ^2 - 2 s e φ ; so s^2 (2/(4b) - φ^2) ≤ φ^2 + 2 s φ (-e)
  have key : s ^ 2 * (2 * (1 / (4 * b)) - φ ^ 2) ≤ φ ^ 2 + 2 * s * (φ * (-e)) := by nlinarith
  have e9 : s / (8 * b) = s * (1 / (4 * b)) / 2 := by field_simp; ring
  rw [e9]
  have : s ^ 2 * (1 / (4 * b)) ≤ 2 * s * (φ * (-e)) := by nlinarith
  rw [div_le_iff₀ (by norm_num : (0:ℝ) < 2)]
  nlinarith


theorem corner_sym :
    (∀ b u ukk ull ukl uk ul κ : ℝ, 0 < b → 0 < u → ukk ≤ 0 → ull ≤ 0 →
      (∀ s : ℝ, 0 < s → s * ukk + 2 * ukl + ull / s ≤ 2 * κ * u) →
      (∀ s : ℝ, 0 < s → u * (s * ukk - 2 * ukl + ull / s) + 6 * uk * ul - κ * u ^ 2 ≤ -3 / b) →
      0 ≤ ukk * (1 / (2 * b) + 2 * uk * ul - κ * u ^ 2) →
      uk * ul ≤ -1 / (4 * b) + κ * u ^ 2 / 2) ∧
    (∀ (φ φ' : ℝ → ℝ) (ε c : ℝ), 0 < c →
      (∀ x : ℝ, 0 ≤ x → HasDerivAt φ (φ' x) x) →
      (∀ x : ℝ, 0 ≤ x → 0 < φ x) →
      (∀ x : ℝ, 0 ≤ x → φ x ^ 2 < ε → φ x * φ' x ≤ -c) →
      ∀ x : ℝ, 0 ≤ x → ε ≤ φ x ^ 2) ∧
    (∀ b s φ e d : ℝ, 0 < b → 0 < s → 0 < φ →
      1 / (2 * b) - φ ^ 2 ≤ d ^ 2 - e ^ 2 →
      s * (e + d) ≤ φ → s * (e - d) ≤ φ →
      φ ^ 2 * (1 + 1 / s ^ 2) < 1 / (4 * b) →
      e < 0 ∧ s / (8 * b) ≤ φ * (-e)) := by
  exact ⟨alg1, trap, endalg⟩

end CornerSym
