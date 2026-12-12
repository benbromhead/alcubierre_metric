import Mathlib

open Real Filter Topology Set

noncomputable section
namespace CovariantPump

/-- `Qf T k = η_ab v^a v^b` with `v^a = T^{ab} k_b`, `η = diag(-1,1,1,1)` (orthonormal components). -/
def Qf (T : Fin 4 → Fin 4 → ℝ) (k : Fin 4 → ℝ) : ℝ :=
  -(∑ b, T 0 b * k b) ^ 2 + (∑ b, T 1 b * k b) ^ 2 + (∑ b, T 2 b * k b) ^ 2
    + (∑ b, T 3 b * k b) ^ 2

/-- `Sf T k = T^{ab} k_a k_b`. -/
def Sf (T : Fin 4 → Fin 4 → ℝ) (k : Fin 4 → ℝ) : ℝ := ∑ a, ∑ b, T a b * k a * k b

/-- `k` is a null covector of `η = diag(-1,1,1,1)`. -/
def IsNull (k : Fin 4 → ℝ) : Prop := k 0 ^ 2 = k 1 ^ 2 + k 2 ^ 2 + k 3 ^ 2

/-- Hawking–Ellis canonical forms (arXiv:1702.05915, sec. 2.1), as `T^{ab}` in an orthonormal frame. -/
def typeI (ρ p1 p2 p3 : ℝ) : Fin 4 → Fin 4 → ℝ := !![ρ, 0, 0, 0; 0, p1, 0, 0; 0, 0, p2, 0; 0, 0, 0, p3]
def typeII (μ f p2 p3 : ℝ) : Fin 4 → Fin 4 → ℝ :=
  !![μ + f, f, 0, 0; f, -μ + f, 0, 0; 0, 0, p2, 0; 0, 0, 0, p3]
def typeIII (ρ f p : ℝ) : Fin 4 → Fin 4 → ℝ := !![ρ, 0, f, 0; 0, -ρ, f, 0; f, f, -ρ, 0; 0, 0, 0, p]
def typeIV (ρ f p1 p2 : ℝ) : Fin 4 → Fin 4 → ℝ := !![ρ, f, 0, 0; f, -ρ, 0, 0; 0, 0, p1, 0; 0, 0, 0, p2]

/-- If `w' ≤ -c a w²` on the whole line (`c > 0`, `a > 0` continuous) and the primitive of `a`
takes every real value, then `w ≡ 0`. (verbatim from `anec-small-plane`) -/
theorem riccati_weight {w w' a : ℝ → ℝ} {c : ℝ} (hc : 0 < c)
    (hw : ∀ t, HasDerivAt w (w' t) t) (ha : Continuous a) (hapos : ∀ t, 0 < a t)
    (hineq : ∀ t, w' t ≤ -c * a t * w t ^ 2)
    (hsurj : ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M) : ∀ t, w t = 0 := by
  set A : ℝ → ℝ := fun t => ∫ s in (0:ℝ)..t, a s with hA
  have hAd : ∀ t, HasDerivAt A (a t) t := fun t => (ha.integral_hasStrictDerivAt 0 t).hasDerivAt
  have hAmono : StrictMono A :=
    strictMono_of_deriv_pos (fun t => by rw [(hAd t).deriv]; exact hapos t)
  have hwanti : Antitone w := antitone_of_deriv_nonpos (fun t => (hw t).differentiableAt)
    (fun t => by
      rw [(hw t).deriv]
      have h1 := hineq t
      have h2 : 0 ≤ c * a t * w t ^ 2 := mul_nonneg (mul_nonneg hc.le (hapos t).le) (sq_nonneg _)
      linarith)
  have hψd : ∀ t, w t ≠ 0 → HasDerivAt (fun t => (w t)⁻¹ - c * A t)
      (-w' t / w t ^ 2 - c * a t) t := fun t ht => ((hw t).inv ht).sub ((hAd t).const_mul c)
  have hψnn : ∀ t, w t ≠ 0 → 0 ≤ -w' t / w t ^ 2 - c * a t := fun t ht => by
    have hw2 : 0 < w t ^ 2 := by positivity
    have h1 := hineq t
    rw [sub_nonneg, le_div_iff₀ hw2]
    linarith
  intro t0
  by_contra hne
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · have hlt : ∀ t, t0 ≤ t → w t < 0 := fun t ht => lt_of_le_of_lt (hwanti ht) hneg
    have hψ : MonotoneOn (fun t => (w t)⁻¹ - c * A t) (Set.Ici t0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici t0)
      · intro t ht
        exact (hψd t (hlt t ht).ne).continuousAt.continuousWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        exact (hψd t (hlt t ht.le).ne).differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Ici] at ht
        rw [(hψd t (hlt t ht.le).ne).deriv]
        exact hψnn t (hlt t ht.le).ne
    obtain ⟨t1, ht1⟩ := hsurj (A t0 - (w t0)⁻¹ / c + 1)
    have hinv0 : (w t0)⁻¹ < 0 := inv_lt_zero.mpr hneg
    have hA1 : A t0 < A t1 := by
      have : A t1 = A t0 - (w t0)⁻¹ / c + 1 := ht1
      have h3 : (w t0)⁻¹ / c < 0 := div_neg_of_neg_of_pos hinv0 hc
      linarith
    have h01 : t0 ≤ t1 := (hAmono.lt_iff_lt.mp hA1).le
    have hm := hψ (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr h01) h01
    simp only at hm
    have hinv1 : (w t1)⁻¹ < 0 := inv_lt_zero.mpr (hlt t1 h01)
    have e : c * A t1 = c * A t0 - (w t0)⁻¹ + c := by
      have : A t1 = A t0 - (w t0)⁻¹ / c + 1 := ht1
      rw [this]; field_simp
    linarith
  · have hgt : ∀ t, t ≤ t0 → 0 < w t := fun t ht => lt_of_lt_of_le hpos (hwanti ht)
    have hψ : MonotoneOn (fun t => (w t)⁻¹ - c * A t) (Set.Iic t0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Iic t0)
      · intro t ht
        exact (hψd t (hgt t ht).ne').continuousAt.continuousWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        exact (hψd t (hgt t ht.le).ne').differentiableAt.differentiableWithinAt
      · intro t ht
        rw [interior_Iic] at ht
        rw [(hψd t (hgt t ht.le).ne').deriv]
        exact hψnn t (hgt t ht.le).ne'
    obtain ⟨t1, ht1⟩ := hsurj (A t0 - (w t0)⁻¹ / c - 1)
    have hinv0 : 0 < (w t0)⁻¹ := inv_pos.mpr hpos
    have hA1 : A t1 < A t0 := by
      have : A t1 = A t0 - (w t0)⁻¹ / c - 1 := ht1
      have h3 : 0 < (w t0)⁻¹ / c := div_pos hinv0 hc
      linarith
    have h10 : t1 ≤ t0 := (hAmono.lt_iff_lt.mp hA1).le
    have hm := hψ (Set.mem_Iic.mpr h10) (Set.mem_Iic.mpr le_rfl) h10
    simp only at hm
    have hinv1 : 0 < (w t1)⁻¹ := inv_pos.mpr (hgt t1 h10)
    have e : c * A t1 = c * A t0 - (w t0)⁻¹ - c := by
      have : A t1 = A t0 - (w t0)⁻¹ / c - 1 := ht1
      rw [this]; field_simp
    linarith

lemma prim_surj {a : ℝ → ℝ} (ha : Continuous a)
    (h1 : Tendsto (fun t => ∫ u in (0:ℝ)..t, a u) atTop atTop)
    (h2 : Tendsto (fun t => ∫ u in t..(0:ℝ), a u) atBot atTop) :
    ∀ M : ℝ, ∃ t, (∫ s in (0:ℝ)..t, a s) = M := by
  have hc : Continuous (fun t => ∫ u in (0:ℝ)..t, a u) :=
    continuous_iff_continuousAt.mpr fun t =>
      (ha.integral_hasStrictDerivAt 0 t).hasDerivAt.continuousAt
  have h2' : Tendsto (fun t => ∫ u in (0:ℝ)..t, a u) atBot atBot := by
    have : (fun t => ∫ u in (0:ℝ)..t, a u) = fun t => -(∫ u in t..(0:ℝ), a u) := by
      funext t; rw [intervalIntegral.integral_symm]
    rw [this]; exact tendsto_neg_atTop_atBot.comp h2
  intro M
  exact hc.surjective h1 h2' M


lemma gen_bound (Q S x Λ sos : ℝ) (h : Q + 2 * x * S = sos) (hs : 0 ≤ sos) (hx : |x| ≤ Λ) :
    -2 * Λ * |S| ≤ Q := by
  have h1 : x * S ≤ |x| * |S| := by rw [← abs_mul]; exact le_abs_self _
  have h2 : |x| * |S| ≤ Λ * |S| := mul_le_mul_of_nonneg_right hx (abs_nonneg _)
  have h' : Q = sos - 2 * (x * S) := by linear_combination h
  have h3 : -2 * Λ * |S| = -2 * (Λ * |S|) := by ring
  rw [h', h3]
  linarith

lemma typeI_bound (Λ ρ p1 p2 p3 a b c d : ℝ) (hk : a ^ 2 = b ^ 2 + c ^ 2 + d ^ 2)
    (hρ : |ρ| ≤ Λ) (h1 : |p1| ≤ Λ) (h2 : |p2| ≤ Λ) (h3 : |p3| ≤ Λ) :
    -2 * Λ * |ρ * a ^ 2 + p1 * b ^ 2 + p2 * c ^ 2 + p3 * d ^ 2|
      ≤ -(ρ * a) ^ 2 + (p1 * b) ^ 2 + (p2 * c) ^ 2 + (p3 * d) ^ 2 := by
  set K := b ^ 2 + c ^ 2 + d ^ 2 with hK
  set S := ρ * a ^ 2 + p1 * b ^ 2 + p2 * c ^ 2 + p3 * d ^ 2 with hS
  set Q := -(ρ * a) ^ 2 + (p1 * b) ^ 2 + (p2 * c) ^ 2 + (p3 * d) ^ 2 with hQ
  set m := p1 * b ^ 2 + p2 * c ^ 2 + p3 * d ^ 2 with hm
  have hΛ : 0 ≤ Λ := le_trans (abs_nonneg _) hρ
  have hK0 : 0 ≤ K := by positivity
  have key : K * Q = (m - ρ * K) * S + ((p1 - p2) ^ 2 * b ^ 2 * c ^ 2 + (p1 - p3) ^ 2 * b ^ 2 * d ^ 2
      + (p2 - p3) ^ 2 * c ^ 2 * d ^ 2) := by
    rw [hK, hQ, hS, hm]; linear_combination (-ρ * (b ^ 2 * p1 + c ^ 2 * p2 + d ^ 2 * p3)) * hk
  obtain ⟨l1, r1⟩ := abs_le.mp h1
  obtain ⟨l2, r2⟩ := abs_le.mp h2
  obtain ⟨l3, r3⟩ := abs_le.mp h3
  obtain ⟨l0, r0⟩ := abs_le.mp hρ
  have hb := sq_nonneg b; have hc := sq_nonneg c; have hd := sq_nonneg d
  have hmu : m - ρ * K ≤ 2 * Λ * K := by
    rw [hm, hK]; nlinarith [mul_le_mul_of_nonneg_right r1 hb, mul_le_mul_of_nonneg_right r2 hc,
      mul_le_mul_of_nonneg_right r3 hd, mul_le_mul_of_nonneg_right l0 hK0]
  have hml : -(2 * Λ * K) ≤ m - ρ * K := by
    rw [hm, hK]; nlinarith [mul_le_mul_of_nonneg_right l1 hb, mul_le_mul_of_nonneg_right l2 hc,
      mul_le_mul_of_nonneg_right l3 hd, mul_le_mul_of_nonneg_right r0 hK0]
  have habs : |m - ρ * K| ≤ 2 * Λ * K := abs_le.mpr ⟨hml, hmu⟩
  have hcs : 0 ≤ (p1 - p2) ^ 2 * b ^ 2 * c ^ 2 + (p1 - p3) ^ 2 * b ^ 2 * d ^ 2
      + (p2 - p3) ^ 2 * c ^ 2 * d ^ 2 := by positivity
  have hprod : -(2 * Λ * K * |S|) ≤ (m - ρ * K) * S := by
    have e1 : -((m - ρ * K) * S) ≤ |m - ρ * K| * |S| := by rw [← abs_mul]; exact neg_le_abs _
    have e2 : |m - ρ * K| * |S| ≤ 2 * Λ * K * |S| := mul_le_mul_of_nonneg_right habs (abs_nonneg _)
    linarith
  have hKQ : K * (-2 * Λ * |S|) ≤ K * Q := by nlinarith
  rcases hK0.lt_or_eq with hKp | hKz
  · exact le_of_mul_le_mul_left hKQ hKp
  · have hK' : b ^ 2 + c ^ 2 + d ^ 2 = 0 := by rw [← hK]; exact hKz.symm
    have hb0 : b = 0 := pow_eq_zero_iff two_ne_zero |>.mp (by linarith)
    have hc0 : c = 0 := pow_eq_zero_iff two_ne_zero |>.mp (by linarith)
    have hd0 : d = 0 := pow_eq_zero_iff two_ne_zero |>.mp (by linarith)
    have ha0 : a = 0 := by
      have : a ^ 2 = 0 := by rw [hk]; exact hKz.symm
      exact pow_eq_zero_iff two_ne_zero |>.mp this
    rw [hS, hQ, ha0, hb0, hc0, hd0]; simp

theorem segre_part (Λ : ℝ) (k : Fin 4 → ℝ) (hk : IsNull k) :
      (∀ ρ p1 p2 p3 : ℝ, |ρ| ≤ Λ → |p1| ≤ Λ → |p2| ≤ Λ → |p3| ≤ Λ →
        -2 * Λ * |Sf (typeI ρ p1 p2 p3) k| ≤ Qf (typeI ρ p1 p2 p3) k) ∧
      (∀ μ f p2 p3 : ℝ, |μ| ≤ Λ → |p2| ≤ Λ → |p3| ≤ Λ →
        -2 * Λ * |Sf (typeII μ f p2 p3) k| ≤ Qf (typeII μ f p2 p3) k) ∧
      (∀ ρ f p : ℝ, |ρ| ≤ Λ → |p| ≤ Λ →
        -2 * Λ * |Sf (typeIII ρ f p) k| ≤ Qf (typeIII ρ f p) k) ∧
      (∀ ρ f p1 p2 : ℝ, |ρ| ≤ Λ → |p1| ≤ Λ → |p2| ≤ Λ →
        -2 * Λ * |Sf (typeIV ρ f p1 p2) k| ≤ Qf (typeIV ρ f p1 p2) k) := by
  unfold IsNull at hk
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro ρ p1 p2 p3 hρ h1 h2 h3
    have hQ : Qf (typeI ρ p1 p2 p3) k = -(ρ * k 0) ^ 2 + (p1 * k 1) ^ 2 + (p2 * k 2) ^ 2 + (p3 * k 3) ^ 2 := by
      simp [Qf, typeI, Fin.sum_univ_four]
    have hS : Sf (typeI ρ p1 p2 p3) k = ρ * k 0 ^ 2 + p1 * k 1 ^ 2 + p2 * k 2 ^ 2 + p3 * k 3 ^ 2 := by
      simp [Sf, typeI, Fin.sum_univ_four]; ring
    rw [hQ, hS]
    exact typeI_bound Λ ρ p1 p2 p3 (k 0) (k 1) (k 2) (k 3) hk hρ h1 h2 h3
  · intro μ f p2 p3 hμ h2 h3
    apply gen_bound _ _ μ Λ ((p2 + μ) ^ 2 * k 2 ^ 2 + (p3 + μ) ^ 2 * k 3 ^ 2) _ (by positivity) hμ
    simp [Qf, Sf, typeII, Fin.sum_univ_four]
    linear_combination μ ^ 2 * hk
  · intro ρ f p hρ hp
    apply gen_bound _ _ ρ Λ ((p + ρ) ^ 2 * k 3 ^ 2 + f ^ 2 * (k 0 + k 1) ^ 2) _ (by positivity) hρ
    simp [Qf, Sf, typeIII, Fin.sum_univ_four]
    linear_combination ρ ^ 2 * hk
  · intro ρ f p1 p2 hρ h1 h2
    apply gen_bound _ _ ρ Λ (f ^ 2 * (k 2 ^ 2 + k 3 ^ 2) + (p1 + ρ) ^ 2 * k 2 ^ 2 + (p2 + ρ) ^ 2 * k 3 ^ 2)
      _ (by positivity) hρ
    simp [Qf, Sf, typeIV, Fin.sum_univ_four]
    linear_combination (f ^ 2 + ρ ^ 2) * hk


lemma form8 (e X Y : ℝ) (he : |e| ≤ 1 / 4) :
    ((2 + 2 * e) * X - Y) ^ 2 / 8 ≤ (2 + 2 * e) * X ^ 2 - 2 * e * X * Y + Y ^ 2 := by
  obtain ⟨hl, hr⟩ := abs_le.mp he
  set A := (1 + e) * (3 - e) / 2 with hA
  set B := (1 - 3 * e) / 2 with hB
  have hdisc : 0 ≤ 4 * A * (7 / 8) - B ^ 2 := by rw [hA, hB]; nlinarith
  have hsq : (7 / 8) * (A * X ^ 2 + B * X * Y + 7 / 8 * Y ^ 2)
      = (7 / 8 * Y + B * X / 2) ^ 2 + (4 * A * (7 / 8) - B ^ 2) / 4 * X ^ 2 := by ring
  have hnn : 0 ≤ A * X ^ 2 + B * X * Y + 7 / 8 * Y ^ 2 := by
    have : 0 ≤ (7 / 8) * (A * X ^ 2 + B * X * Y + 7 / 8 * Y ^ 2) := by
      rw [hsq]; have := sq_nonneg X; positivity
    linarith
  have : (2 + 2 * e) * X ^ 2 - 2 * e * X * Y + Y ^ 2 - ((2 + 2 * e) * X - Y) ^ 2 / 8
      = A * X ^ 2 + B * X * Y + 7 / 8 * Y ^ 2 := by rw [hA, hB]; ring
  linarith

theorem line_part :
    ∀ (β : ℝ) (ψ ψ1 ψ2 e e1 e2 nP : ℝ → ℝ),
      (∀ u, HasDerivAt ψ (ψ1 u) u) → (∀ u, HasDerivAt ψ1 (ψ2 u) u) →
      (∀ u, HasDerivAt e (e1 u) u) → (∀ u, HasDerivAt e1 (e2 u) u) →
      (∀ u, 0 < ψ u) → (∀ u, |e u| ≤ 1 / 4) → (∀ u, β * nP u ≤ 0) →
      (∀ u, 0 ≤ (2 + 2 * e u) * ψ2 u - 2 * ψ1 u * e1 u - ψ u * e2 u + β / ψ u * nP u) →
      Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / ψ u ^ 2) atTop atTop →
      Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / ψ u ^ 2) atBot atTop →
      ∀ u, ψ1 u = 0 := by
  intro β ψ ψ1 ψ2 e e1 e2 nP hψ hψ1 he he1 hψpos hebd hbn hNEC hcomp1 hcomp2
  -- NEC with the non-pumping hypothesis gives Qv >= 0
  have hQ : ∀ u, 0 ≤ (2 + 2 * e u) * ψ2 u - 2 * ψ1 u * e1 u - ψ u * e2 u := by
    intro u
    have h1 := hNEC u
    have h2 : β / ψ u * nP u ≤ 0 := by
      rw [div_mul_eq_mul_div]
      exact div_nonpos_of_nonpos_of_nonneg (hbn u) (hψpos u).le
    linarith
  have hWd : ∀ u, HasDerivAt (fun u => Real.exp (-e u) * ψ u * ((2 + 2 * e u) * ψ1 u - ψ u * e1 u))
      (Real.exp (-e u) * ψ u * ((2 + 2 * e u) * ψ2 u - 2 * ψ1 u * e1 u - ψ u * e2 u)
        + Real.exp (-e u) * ((2 + 2 * e u) * ψ1 u ^ 2 - 2 * e u * ψ1 u * (ψ u * e1 u)
          + (ψ u * e1 u) ^ 2)) u := by
    intro u
    have hχd := (he u).neg.exp
    have hDd := ((he u).const_mul 2).const_add 2
    have hJd := (hDd.mul (hψ1 u)).sub ((hψ u).mul (he1 u))
    have := (hχd.mul (hψ u)).mul hJd
    convert this using 1
    simp only [Pi.mul_apply, Pi.sub_apply, Pi.neg_apply]
    ring
  have hχle : ∀ u, Real.exp (-e u) ≤ 4 / 3 := by
    intro u
    obtain ⟨hl, hr⟩ := abs_le.mp (hebd u)
    have h1 : e u + 1 ≤ Real.exp (e u) := Real.add_one_le_exp (e u)
    have h2 : Real.exp (-e u) * Real.exp (e u) = 1 := by rw [← Real.exp_add]; simp
    have h3 := Real.exp_pos (-e u)
    nlinarith
  set W : ℝ → ℝ := fun u => Real.exp (-e u) * ψ u * ((2 + 2 * e u) * ψ1 u - ψ u * e1 u) with hW
  set W' : ℝ → ℝ := fun u => Real.exp (-e u) * ψ u * ((2 + 2 * e u) * ψ2 u - 2 * ψ1 u * e1 u
        - ψ u * e2 u) + Real.exp (-e u) * ((2 + 2 * e u) * ψ1 u ^ 2 - 2 * e u * ψ1 u * (ψ u * e1 u)
          + (ψ u * e1 u) ^ 2) with hW'
  have hric : ∀ u, W u ^ 2 / (11 * ψ u ^ 2) ≤ W' u := by
    intro u
    have hψu := hψpos u
    obtain ⟨χ, hχ⟩ : ∃ χ, χ = Real.exp (-e u) := ⟨_, rfl⟩
    have hχu : 0 < χ := by rw [hχ]; exact Real.exp_pos _
    have hχ3 : χ ≤ 4 / 3 := by rw [hχ]; exact hχle u
    obtain ⟨Jv, hJv⟩ : ∃ Jv, Jv = (2 + 2 * e u) * ψ1 u - ψ u * e1 u := ⟨_, rfl⟩
    obtain ⟨F, hF⟩ : ∃ F, F = (2 + 2 * e u) * ψ1 u ^ 2 - 2 * e u * ψ1 u * (ψ u * e1 u)
          + (ψ u * e1 u) ^ 2 := ⟨_, rfl⟩
    obtain ⟨Mv, hMv⟩ : ∃ Mv, Mv = (2 + 2 * e u) * ψ2 u - 2 * ψ1 u * e1 u - ψ u * e2 u := ⟨_, rfl⟩
    have eW : W u = χ * ψ u * Jv := by simp only [hW, hχ, hJv]
    have eW' : W' u = χ * ψ u * Mv + χ * F := by simp only [hW', hχ, hMv, hF]
    have hf : Jv ^ 2 / 8 ≤ F := by rw [hJv, hF]; exact form8 (e u) (ψ1 u) (ψ u * e1 u) (hebd u)
    have hM : 0 ≤ Mv := by rw [hMv]; exact hQ u
    rw [eW, eW']
    have e1 : (χ * ψ u * Jv) ^ 2 / (11 * ψ u ^ 2) = χ ^ 2 * Jv ^ 2 / 11 := by field_simp
    rw [e1]
    have t1 : 0 ≤ χ * ψ u * Mv := by positivity
    have t3 : χ ^ 2 * Jv ^ 2 / 11 ≤ χ * (Jv ^ 2 / 8) := by
      have hj : 0 ≤ Jv ^ 2 := sq_nonneg _
      have := mul_nonneg (mul_nonneg hχu.le hj) (by linarith : (0:ℝ) ≤ 11 / 8 - χ)
      nlinarith
    have t4 : χ * (Jv ^ 2 / 8) ≤ χ * F := mul_le_mul_of_nonneg_left hf hχu.le
    linarith
  have hψc : Continuous ψ := continuous_iff_continuousAt.mpr fun u => (hψ u).continuousAt
  have hac : Continuous (fun u => 1 / ψ u ^ 2) :=
    continuous_const.div (hψc.pow 2) (fun u => by have := hψpos u; positivity)
  have hzero := riccati_weight (w := fun u => -W u) (w' := fun u => -W' u)
    (a := fun u => 1 / ψ u ^ 2) (c := 1 / 11) (by norm_num)
    (fun u => (hWd u).neg) hac (fun u => by have := hψpos u; positivity)
    (fun u => by
      have h := hric u
      have e : 1 / 11 * (1 / ψ u ^ 2) * (-W u) ^ 2 = W u ^ 2 / (11 * ψ u ^ 2) := by
        have := hψpos u; field_simp
      have e2 : -(1 / 11 : ℝ) * (1 / ψ u ^ 2) * (-W u) ^ 2 = -(W u ^ 2 / (11 * ψ u ^ 2)) := by
        rw [← e]; ring
      show -W' u ≤ -(1 / 11 : ℝ) * (1 / ψ u ^ 2) * (-W u) ^ 2
      rw [e2]; linarith)
    (prim_surj hac hcomp1 hcomp2)
  have hW0 : ∀ u, W u = 0 := fun u => by have := hzero u; linarith
  have hWf : W = fun _ => (0:ℝ) := funext hW0
  have hW'0 : ∀ u, W' u = 0 := by
    intro u
    have h1 := hWd u
    rw [hWf] at h1
    exact h1.unique (hasDerivAt_const u 0)
  intro u
  obtain ⟨hl, hr⟩ := abs_le.mp (hebd u)
  have hψu := hψpos u
  have hχu := Real.exp_pos (-e u)
  have hJ0 : (2 + 2 * e u) * ψ1 u - ψ u * e1 u = 0 := by
    have h := hW0 u
    simp only [hW] at h
    have hne : Real.exp (-e u) * ψ u ≠ 0 := by positivity
    rcases mul_eq_zero.mp h with h' | h'
    · exact absurd h' hne
    · exact h'
  have hY : ψ u * e1 u = (2 + 2 * e u) * ψ1 u := by linarith
  have hw := hW'0 u
  simp only [hW'] at hw
  rw [hY] at hw
  have hM := hQ u
  have t1 : 0 ≤ Real.exp (-e u) * ψ u * ((2 + 2 * e u) * ψ2 u - 2 * ψ1 u * e1 u - ψ u * e2 u) := by
    positivity
  have hF : (2 + 2 * e u) * ψ1 u ^ 2 - 2 * e u * ψ1 u * ((2 + 2 * e u) * ψ1 u)
      + ((2 + 2 * e u) * ψ1 u) ^ 2 = 3 * (2 + 2 * e u) * ψ1 u ^ 2 := by ring
  rw [hF] at hw
  have hle : Real.exp (-e u) * (3 * (2 + 2 * e u) * ψ1 u ^ 2) ≤ 0 := by linarith
  have hpos : 0 < 3 * (2 + 2 * e u) := by linarith
  have h0 : ψ1 u ^ 2 ≤ 0 := by
    by_contra hcon; push Not at hcon
    have := mul_pos hχu (mul_pos hpos hcon); linarith
  exact pow_eq_zero_iff two_ne_zero |>.mp (le_antisymm h0 (sq_nonneg _))

/-- (A) Pump bound: for every Hawking–Ellis canonical form whose real eigenvalues and real parts of
complex eigenvalues have modulus `≤ Λ` (the parameter `f` is FREE: null-dust, type III and imaginary
parts are unbounded), and every null `k`: `η(Tk, Tk) ≥ -2 Λ |T(k,k)|`.
(B) Covariant line rigidity. Along one complete null line (`ψ > 0`, `∫ψ⁻² = ∞` at both ends), with
NEC in the form `0 ≤ (2+2e)ψ'' - 2ψ'e' - ψe'' + (β/ψ) nP`, `|e| ≤ 1/4` and `β · nP ≤ 0`: `ψ' ≡ 0`. -/
theorem covariant_pump :
    (∀ (Λ : ℝ) (k : Fin 4 → ℝ), IsNull k →
      (∀ ρ p1 p2 p3 : ℝ, |ρ| ≤ Λ → |p1| ≤ Λ → |p2| ≤ Λ → |p3| ≤ Λ →
        -2 * Λ * |Sf (typeI ρ p1 p2 p3) k| ≤ Qf (typeI ρ p1 p2 p3) k) ∧
      (∀ μ f p2 p3 : ℝ, |μ| ≤ Λ → |p2| ≤ Λ → |p3| ≤ Λ →
        -2 * Λ * |Sf (typeII μ f p2 p3) k| ≤ Qf (typeII μ f p2 p3) k) ∧
      (∀ ρ f p : ℝ, |ρ| ≤ Λ → |p| ≤ Λ →
        -2 * Λ * |Sf (typeIII ρ f p) k| ≤ Qf (typeIII ρ f p) k) ∧
      (∀ ρ f p1 p2 : ℝ, |ρ| ≤ Λ → |p1| ≤ Λ → |p2| ≤ Λ →
        -2 * Λ * |Sf (typeIV ρ f p1 p2) k| ≤ Qf (typeIV ρ f p1 p2) k)) ∧
    (∀ (β : ℝ) (ψ ψ1 ψ2 e e1 e2 nP : ℝ → ℝ),
      (∀ u, HasDerivAt ψ (ψ1 u) u) → (∀ u, HasDerivAt ψ1 (ψ2 u) u) →
      (∀ u, HasDerivAt e (e1 u) u) → (∀ u, HasDerivAt e1 (e2 u) u) →
      (∀ u, 0 < ψ u) → (∀ u, |e u| ≤ 1 / 4) → (∀ u, β * nP u ≤ 0) →
      (∀ u, 0 ≤ (2 + 2 * e u) * ψ2 u - 2 * ψ1 u * e1 u - ψ u * e2 u + β / ψ u * nP u) →
      Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / ψ u ^ 2) atTop atTop →
      Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / ψ u ^ 2) atBot atTop →
      ∀ u, ψ1 u = 0) := ⟨segre_part, line_part⟩

end CovariantPump
