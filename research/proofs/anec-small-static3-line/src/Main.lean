import Mathlib

open Real Filter Topology Set

noncomputable section
namespace Static3LineRigid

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

/-- The pointwise algebra: bounds on the jets give the quadratic-form inequality. -/
lemma form_bound (σ d g ε X Y : ℝ) (c : ℝ) (hc : 0 ≤ c) (hσ : 1 / 2 < σ)
    (h80a : 120 * c * σ ≤ 2 * σ - 1) (h80b : 120 * c * σ ≤ 1)
    (hd1 : -(6 * c) ≤ d) (hd2 : d ≤ 6 * c)
    (hg1 : -(6 * c) ≤ g) (hg2 : g ≤ 10 * c) (he0 : 0 ≤ ε) (he1 : ε ≤ c) :
    (2 + g) ^ 2 * X ^ 2 / 4 - (2 + g) * X * Y / 2 + Y ^ 2 / 4 + ε * X ^ 2
      ≤ (2 + d) * X ^ 2 + (-2 - σ * g) * X * Y + σ * Y ^ 2 := by
  obtain ⟨A, hA⟩ : ∃ A, A = 2 + d - (2 + g) ^ 2 / 4 - ε := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B, B = -2 - σ * g + (2 + g) / 2 := ⟨_, rfl⟩
  obtain ⟨C, hC⟩ : ∃ C, C = σ - 1 / 4 := ⟨_, rfl⟩
  have hCpos : 0 < C := by rw [hC]; linarith
  have hcσ : 0 ≤ c * σ := by positivity
  have hcσ1 : c * σ ≤ 1 / 120 := by linarith
  have hcσ2 : c * σ ≤ (2 * σ - 1) / 120 := by linarith
  have key : 4 * A * C - B ^ 2 = 2 * (2 * σ - 1) + (4 * σ - 1) * d - (6 * σ - 2) * g
      - σ ^ 2 * g ^ 2 - 4 * ε * (σ - 1 / 4) := by
    rw [hA, hB, hC]; ring
  have hdisc : 0 ≤ 4 * A * C - B ^ 2 := by
    rw [key]
    have e1 : -(4 * σ - 1) * (6 * c) ≤ (4 * σ - 1) * d := by nlinarith
    have e2 : (6 * σ - 2) * g ≤ (6 * σ - 2) * (10 * c) := by nlinarith
    have hg2' : g ^ 2 ≤ (10 * c) ^ 2 := by nlinarith
    have e3 : σ ^ 2 * g ^ 2 ≤ σ ^ 2 * (10 * c) ^ 2 :=
      mul_le_mul_of_nonneg_left hg2' (sq_nonneg σ)
    have e4 : σ ^ 2 * (10 * c) ^ 2 = 100 * (c * σ) ^ 2 := by ring
    have e5 : (c * σ) ^ 2 ≤ (1 / 120) * (c * σ) := by nlinarith
    have e6 : 4 * ε * (σ - 1 / 4) ≤ 4 * c * σ := by nlinarith
    nlinarith
  have hsq : C * (A * X ^ 2 + B * X * Y + C * Y ^ 2)
      = (C * Y + B * X / 2) ^ 2 + (4 * A * C - B ^ 2) / 4 * X ^ 2 := by ring
  have hnn : 0 ≤ A * X ^ 2 + B * X * Y + C * Y ^ 2 := by
    have h1 : 0 ≤ C * (A * X ^ 2 + B * X * Y + C * Y ^ 2) := by
      rw [hsq]; have := sq_nonneg (C * Y + B * X / 2); have := sq_nonneg X; positivity
    by_contra hneg
    push Not at hneg
    nlinarith [mul_neg_of_pos_of_neg hCpos hneg]
  have : (2 + d) * X ^ 2 + (-2 - σ * g) * X * Y + σ * Y ^ 2
      - ((2 + g) ^ 2 * X ^ 2 / 4 - (2 + g) * X * Y / 2 + Y ^ 2 / 4 + ε * X ^ 2)
      = A * X ^ 2 + B * X * Y + C * Y ^ 2 := by rw [hA, hB, hC]; ring
  linarith

lemma jet_bounds (α β c mm q1 q2 p1 e ψ2ψ d1 : ℝ) (hα : α ≠ 0) (hβ : β < 0)
    (hedef : e = -2 * α * (mm - 2 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2)))
    (hRb : |α| * |6 * mm - 12 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2)| ≤ c)
    (hb1 : |β| * |mm - 3 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2)| ≤ c)
    (hb2 : |β| * |2 * ψ2ψ + mm - 3 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2)| ≤ c)
    (hb3 : |β| * |2 * d1 + mm - 3 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2)| ≤ c)
    (hb4 : |β| * |2 * (mm - ψ2ψ - d1) + mm - 3 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2)| ≤ c) :
    -(6 * (4 * c / 3)) ≤ (2 + 2 * β / α) * e ∧ (2 + 2 * β / α) * e ≤ 6 * (4 * c / 3) ∧
      0 ≤ -4 * β * (q1 ^ 2 + q2 ^ 2) ∧ -4 * β * (q1 ^ 2 + q2 ^ 2) ≤ 4 * (4 * c / 3) ∧
      0 ≤ -β * p1 ^ 2 ∧ -β * p1 ^ 2 ≤ 4 * c / 3 ∧
      -((4 * c / 3) / 3) ≤ e ∧ e ≤ (4 * c / 3) / 3 := by
  have hB : 0 < -β := by linarith
  rw [abs_of_neg hβ, ← abs_of_pos hB, ← abs_mul] at hb1 hb2 hb3 hb4
  rw [← abs_mul] at hRb
  obtain ⟨a1l, a1r⟩ := abs_le.mp hb1
  obtain ⟨a2l, a2r⟩ := abs_le.mp hb2
  obtain ⟨a4l, a4r⟩ := abs_le.mp hb3
  obtain ⟨a5l, a5r⟩ := abs_le.mp hb4
  obtain ⟨a3l, a3r⟩ := abs_le.mp hRb
  have heα : e = -(α * (6 * mm - 12 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2))) / 3 := by rw [hedef]; ring
  have hLe : (2 + 2 * β / α) * e = 2 * e + 4 * (-β) * (mm - 2 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2)) := by
    rw [hedef]; field_simp; ring
  have hq1 : 0 ≤ -β * q1 ^ 2 := by positivity
  have hq2 : 0 ≤ -β * q2 ^ 2 := by positivity
  have hp0 : 0 ≤ -β * p1 ^ 2 := by positivity
  have k1 : -β * (mm - 3 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2))
      = -β * mm - 3 * (-β * q1 ^ 2) - 3 * (-β * q2 ^ 2) - 3 * (-β * p1 ^ 2) := by ring
  have k2 : -β * (2 * ψ2ψ + mm - 3 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2))
      = 2 * (-β * ψ2ψ) + -β * mm - 3 * (-β * q1 ^ 2) - 3 * (-β * q2 ^ 2) - 3 * (-β * p1 ^ 2) := by ring
  have k8 : -β * (2 * d1 + mm - 3 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2))
      = 2 * (-β * d1) + -β * mm - 3 * (-β * q1 ^ 2) - 3 * (-β * q2 ^ 2) - 3 * (-β * p1 ^ 2) := by ring
  have k6 : -β * (2 * (mm - ψ2ψ - d1) + mm - 3 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2))
      = 3 * (-β * mm) - 2 * (-β * ψ2ψ) - 2 * (-β * d1) - 3 * (-β * q1 ^ 2) - 3 * (-β * q2 ^ 2)
        - 3 * (-β * p1 ^ 2) := by ring
  have k3 : 4 * (-β) * (mm - 2 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2))
      = 4 * (-β * mm) - 8 * (-β * q1 ^ 2) - 8 * (-β * q2 ^ 2) - 8 * (-β * p1 ^ 2) := by ring
  have k4 : -4 * β * (q1 ^ 2 + q2 ^ 2) = 4 * (-β * q1 ^ 2) + 4 * (-β * q2 ^ 2) := by ring
  have k5 : α * (6 * mm - 12 * (q1 ^ 2 + q2 ^ 2 + p1 ^ 2))
      = 6 * (α * mm) - 12 * (α * q1 ^ 2) - 12 * (α * q2 ^ 2) - 12 * (α * p1 ^ 2) := by ring
  rw [hLe, heα, k3, k4, k5]
  rw [k1] at a1l a1r
  rw [k2] at a2l a2r
  rw [k8] at a4l a4r
  rw [k6] at a5l a5r
  rw [k5] at a3l a3r
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

lemma coef_pos (σ c d g ε : ℝ) (hc : 0 ≤ c) (hσ : 1 / 2 < σ)
    (h80a : 120 * c * σ ≤ 2 * σ - 1) (h80b : 120 * c * σ ≤ 1)
    (hd1 : -(6 * c) ≤ d) (hd2 : d ≤ 6 * c)
    (hg1 : -(6 * c) ≤ g) (hg2 : g ≤ 10 * c) (he1 : ε ≤ c) :
    0 < 2 + d + (2 * σ - 2) * (2 + g) - ε := by
  have hc40 : c ≤ (2 * σ - 1) / 60 := by nlinarith
  have e1 : (2 * σ - 2) * g ≥ -((2 * σ + 2) * (10 * c)) := by
    rcases le_total 0 (2 * σ - 2) with h | h
    · nlinarith
    · nlinarith
  nlinarith

theorem static3_line_rigid :
    ∀ (α β c : ℝ) (ψ ψ1 ψ2 e e1 e2 q1 q2 r1 r2 mm d1 : ℝ → ℝ),
      α ≠ 0 → β < 0 → 0 < 3 + 2 * β / α → 0 ≤ c →
      80 * c * (4 + 2 * β / α) ≤ 3 + 2 * β / α → 80 * c * (4 + 2 * β / α) ≤ 1 →
      (∀ t, HasDerivAt ψ (ψ1 t) t) → (∀ t, HasDerivAt ψ1 (ψ2 t) t) →
      (∀ t, HasDerivAt e (e1 t) t) → (∀ t, HasDerivAt e1 (e2 t) t) →
      (∀ t, HasDerivAt q1 (r1 t) t) → (∀ t, HasDerivAt q2 (r2 t) t) → (∀ t, 0 < ψ t) →
      (∀ t, e t = -2 * α * (mm t - 2 * (q1 t ^ 2 + q2 t ^ 2 + ψ1 t ^ 2))) →
      (∀ t, |α| * |6 * mm t - 12 * (q1 t ^ 2 + q2 t ^ 2 + ψ1 t ^ 2)| ≤ c) →
      (∀ t, |β| * |mm t - 3 * (q1 t ^ 2 + q2 t ^ 2 + ψ1 t ^ 2)| ≤ c) →
      (∀ t, |β| * |2 * (ψ t * ψ2 t) + mm t - 3 * (q1 t ^ 2 + q2 t ^ 2 + ψ1 t ^ 2)| ≤ c) →
      (∀ t, |β| * |2 * d1 t + mm t - 3 * (q1 t ^ 2 + q2 t ^ 2 + ψ1 t ^ 2)| ≤ c) →
      (∀ t, |β| * |2 * (mm t - ψ t * ψ2 t - d1 t) + mm t
          - 3 * (q1 t ^ 2 + q2 t ^ 2 + ψ1 t ^ 2)| ≤ c) →
      (∀ t, 0 ≤ (2 + (2 + 2 * β / α) * e t - 4 * β * (q1 t ^ 2 + q2 t ^ 2 + ψ1 t ^ 2)) * ψ2 t
          - 2 * ψ1 t * e1 t - ψ t * e2 t + 4 * β * ψ t * ψ2 t ^ 2
          + 4 * β * ψ t * (r1 t ^ 2 + r2 t ^ 2)) →
      Tendsto (fun T => ∫ t in (0:ℝ)..T, 1 / ψ t ^ 2) atTop atTop →
      Tendsto (fun T => ∫ t in T..(0:ℝ), 1 / ψ t ^ 2) atBot atTop →
      ∀ t, ψ1 t = 0 := by
  intro α β c0 ψ ψ1 ψ2 e e1 e2 q1 q2 r1 r2 mm d1 hα hβ hlam hc0 h40a h40b hψ hψ1 he he1 hq1 hq2 hψpos
    hedef hRb hb1 hb2 hb3 hb4 hNEC hcomp1 hcomp2
  obtain ⟨c, hcdef⟩ : ∃ c : ℝ, c = 4 * c0 / 3 := ⟨_, rfl⟩
  have hc : 0 ≤ c := by rw [hcdef]; positivity
  obtain ⟨L, hL⟩ : ∃ L : ℝ, L = 2 + 2 * β / α := ⟨_, rfl⟩
  obtain ⟨σ, hσdef⟩ : ∃ σ : ℝ, σ = 2 + β / α := ⟨_, rfl⟩
  have hLσ : L = 2 * σ - 2 := by rw [hL, hσdef]; ring
  have k1 : 4 + 2 * β / α = 2 * σ := by rw [hσdef]; ring
  have k2 : 3 + 2 * β / α = 2 * σ - 1 := by rw [hσdef]; ring
  rw [k1, k2] at h40a
  rw [k1] at h40b
  rw [k2] at hlam
  have hσ : 1 / 2 < σ := by linarith
  have h80a : 120 * c * σ ≤ 2 * σ - 1 := by rw [hcdef]; linarith
  have h80b : 120 * c * σ ≤ 1 := by rw [hcdef]; linarith
  have hBpos : 0 < -β := by linarith
  -- kernel NEC form M_k (transverse D) is bounded below
  have hMk : ∀ t, -((-β) * ψ1 t ^ 4) ≤ ψ t * ((2 + L * e t - 4 * β * (q1 t ^ 2 + q2 t ^ 2)) * ψ2 t
      - 2 * ψ1 t * e1 t - ψ t * e2 t + 4 * β * ψ t * (r1 t ^ 2 + r2 t ^ 2)) := by
    intro t
    have h := hNEC t
    rw [← hL] at h
    have hψt := hψpos t
    have sq : 0 ≤ (2 * ψ t * ψ2 t - ψ1 t ^ 2) ^ 2 := sq_nonneg _
    have e3 : ψ t * ((2 + L * e t - 4 * β * (q1 t ^ 2 + q2 t ^ 2)) * ψ2 t - 2 * ψ1 t * e1 t - ψ t * e2 t
        + 4 * β * ψ t * (r1 t ^ 2 + r2 t ^ 2))
        = ψ t * ((2 + L * e t - 4 * β * (q1 t ^ 2 + q2 t ^ 2 + ψ1 t ^ 2)) * ψ2 t - 2 * ψ1 t * e1 t - ψ t * e2 t
          + 4 * β * ψ t * ψ2 t ^ 2 + 4 * β * ψ t * (r1 t ^ 2 + r2 t ^ 2))
          + (-β) * ((2 * ψ t * ψ2 t - ψ1 t ^ 2) ^ 2 - ψ1 t ^ 4) := by ring
    rw [e3]
    have : 0 ≤ ψ t * ((2 + L * e t - 4 * β * (q1 t ^ 2 + q2 t ^ 2 + ψ1 t ^ 2)) * ψ2 t - 2 * ψ1 t * e1 t
        - ψ t * e2 t + 4 * β * ψ t * ψ2 t ^ 2 + 4 * β * ψ t * (r1 t ^ 2 + r2 t ^ 2)) := mul_nonneg hψt.le h
    have : 0 ≤ (-β) * (2 * ψ t * ψ2 t - ψ1 t ^ 2) ^ 2 := mul_nonneg hBpos.le sq
    nlinarith
  have hbnd : ∀ t, -(6 * c) ≤ L * e t ∧ L * e t ≤ 6 * c ∧
      0 ≤ -4 * β * (q1 t ^ 2 + q2 t ^ 2) ∧ -4 * β * (q1 t ^ 2 + q2 t ^ 2) ≤ 4 * c ∧ 0 ≤ -β * ψ1 t ^ 2 ∧ -β * ψ1 t ^ 2 ≤ c ∧
      -(c / 3) ≤ e t ∧ e t ≤ c / 3 := by
    intro t; rw [hL]
    rw [hcdef]
    exact jet_bounds α β c0 (mm t) (q1 t) (q2 t) (ψ1 t) (e t) (ψ t * ψ2 t) (d1 t) hα hβ (hedef t) (hRb t)
      (hb1 t) (hb2 t) (hb3 t) (hb4 t)
  have hWd : ∀ u, HasDerivAt (fun u => Real.exp (-σ * e u) * ψ u *
      ((2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ1 u - ψ u * e1 u))
      (Real.exp (-σ * e u) * ψ u * ((2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ2 u - 2 * ψ1 u * e1 u
          - ψ u * e2 u + 4 * β * ψ u * (r1 u ^ 2 + r2 u ^ 2))
        + Real.exp (-σ * e u) * ((2 + L * e u) * ψ1 u ^ 2
          + (L - σ * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2))) * ψ1 u * (ψ u * e1 u)
          + σ * (ψ u * e1 u) ^ 2 + 4 * (-β) * ((ψ u * r1 u + q1 u * ψ1 u) ^ 2 + (ψ u * r2 u + q2 u * ψ1 u) ^ 2))) u := by
    intro u
    have hχd := ((he u).const_mul (-σ)).exp
    have h1 := ((he u).const_mul L).const_add 2
    have h2 := (((hq1 u).pow 2).add ((hq2 u).pow 2)).const_mul (4 * β)
    have hDd := h1.sub h2
    have hJd := (hDd.mul (hψ1 u)).sub ((hψ u).mul (he1 u))
    have := (hχd.mul (hψ u)).mul hJd
    convert this using 1
    norm_num
    ring
  have hχle : ∀ u, Real.exp (-σ * e u) ≤ 3 := by
    intro u
    obtain ⟨_, _, _, _, _, _, h5, h6⟩ := hbnd u
    have : -σ * e u ≤ 1 := by nlinarith
    calc Real.exp (-σ * e u) ≤ Real.exp 1 := Real.exp_le_exp.mpr this
      _ ≤ 3 := by have := Real.exp_one_lt_d9; linarith
  have hform : ∀ u, ((2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ1 u - ψ u * e1 u) ^ 2 / 4
      + (-β * ψ1 u ^ 2) * ψ1 u ^ 2 ≤
      (2 + L * e u) * ψ1 u ^ 2 + (L - σ * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2))) * ψ1 u * (ψ u * e1 u)
        + σ * (ψ u * e1 u) ^ 2 := by
    intro u
    obtain ⟨h1, h2, h3, h4, h5, h6, _, _⟩ := hbnd u
    have hb := form_bound σ (L * e u) (L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) (-β * ψ1 u ^ 2) (ψ1 u)
      (ψ u * e1 u) c hc hσ h80a h80b h1 h2 (by linarith) (by linarith) h5 h6
    have eLσ : L - σ * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) = -2 - σ * (L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) := by
      rw [hLσ]; ring
    rw [eLσ]
    have eJ : ((2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ1 u - ψ u * e1 u) ^ 2 / 4
        = (2 + (L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2))) ^ 2 * ψ1 u ^ 2 / 4
          - (2 + (L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2))) * ψ1 u * (ψ u * e1 u) / 2 + (ψ u * e1 u) ^ 2 / 4 := by ring
    rw [eJ]; linarith
  set W : ℝ → ℝ := fun u => Real.exp (-σ * e u) * ψ u *
      ((2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ1 u - ψ u * e1 u) with hW
  set W' : ℝ → ℝ := fun u => Real.exp (-σ * e u) * ψ u * ((2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ2 u
          - 2 * ψ1 u * e1 u - ψ u * e2 u + 4 * β * ψ u * (r1 u ^ 2 + r2 u ^ 2))
        + Real.exp (-σ * e u) * ((2 + L * e u) * ψ1 u ^ 2
          + (L - σ * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2))) * ψ1 u * (ψ u * e1 u)
          + σ * (ψ u * e1 u) ^ 2 + 4 * (-β) * ((ψ u * r1 u + q1 u * ψ1 u) ^ 2 + (ψ u * r2 u + q2 u * ψ1 u) ^ 2)) with hW'
  have hric : ∀ u, W u ^ 2 / (12 * ψ u ^ 2) ≤ W' u := by
    intro u
    have hψu := hψpos u
    have hχu := Real.exp_pos (-σ * e u)
    have hχ3 := hχle u
    have hf := hform u
    have hM := hMk u
    obtain ⟨χ, hχ⟩ : ∃ χ, χ = Real.exp (-σ * e u) := ⟨_, rfl⟩
    obtain ⟨Jv, hJv⟩ : ∃ Jv, Jv = (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ1 u - ψ u * e1 u := ⟨_, rfl⟩
    obtain ⟨F, hF⟩ : ∃ F, F = (2 + L * e u) * ψ1 u ^ 2
          + (L - σ * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2))) * ψ1 u * (ψ u * e1 u)
          + σ * (ψ u * e1 u) ^ 2 := ⟨_, rfl⟩
    obtain ⟨Mv, hMv⟩ : ∃ Mv, Mv = (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ2 u
          - 2 * ψ1 u * e1 u - ψ u * e2 u + 4 * β * ψ u * (r1 u ^ 2 + r2 u ^ 2) := ⟨_, rfl⟩
    obtain ⟨Z, hZ⟩ : ∃ Z, Z = 4 * (-β) * ((ψ u * r1 u + q1 u * ψ1 u) ^ 2 + (ψ u * r2 u + q2 u * ψ1 u) ^ 2) := ⟨_, rfl⟩
    obtain ⟨E4, hE4⟩ : ∃ E4, E4 = (-β) * ψ1 u ^ 4 := ⟨_, rfl⟩
    have eW : W u = χ * ψ u * Jv := by simp only [hW, hχ, hJv]
    have eW' : W' u = χ * ψ u * Mv + χ * (F + Z) := by simp only [hW', hχ, hMv, hF, hZ]
    have eE : (-β * ψ1 u ^ 2) * ψ1 u ^ 2 = E4 := by rw [hE4]; ring
    rw [← hJv, ← hF, eE] at hf
    rw [← hMv, ← hE4] at hM
    rw [← hχ] at hχu hχ3
    have hZ0 : 0 ≤ Z := by rw [hZ]; positivity
    rw [eW, eW']
    have e1 : (χ * ψ u * Jv) ^ 2 / (12 * ψ u ^ 2) = χ ^ 2 * Jv ^ 2 / 12 := by field_simp
    rw [e1]
    have t1 : -(χ * E4) ≤ χ * ψ u * Mv := by
      have := mul_le_mul_of_nonneg_left hM hχu.le
      have e7 : χ * (ψ u * Mv) = χ * ψ u * Mv := by ring
      linarith
    have t3 : χ ^ 2 * Jv ^ 2 / 12 ≤ χ * (Jv ^ 2 / 4) := by
      have hj : 0 ≤ Jv ^ 2 := sq_nonneg _
      have h3 := mul_nonneg (mul_nonneg hχu.le hj) (by linarith : (0:ℝ) ≤ 3 - χ)
      have h4 := div_nonneg h3 (by norm_num : (0:ℝ) ≤ 12)
      have e9 : χ * (Jv ^ 2 / 4) - χ ^ 2 * Jv ^ 2 / 12 = χ * Jv ^ 2 * (3 - χ) / 12 := by ring
      linarith
    have t4 : χ * (Jv ^ 2 / 4 + E4) ≤ χ * F := mul_le_mul_of_nonneg_left hf hχu.le
    have t5 : 0 ≤ χ * Z := by positivity
    have t6 : χ * (F + Z) = χ * F + χ * Z := by ring
    have t7 : χ * (Jv ^ 2 / 4 + E4) = χ * (Jv ^ 2 / 4) + χ * E4 := by ring
    linarith
  have hψc : Continuous ψ := continuous_iff_continuousAt.mpr fun u => (hψ u).continuousAt
  have hac : Continuous (fun u => 1 / ψ u ^ 2) :=
    continuous_const.div (hψc.pow 2) (fun u => by have := hψpos u; positivity)
  have hzero := riccati_weight (w := fun u => -W u) (w' := fun u => -W' u)
    (a := fun u => 1 / ψ u ^ 2) (c := 1 / 12) (by norm_num)
    (fun u => (hWd u).neg) hac (fun u => by have := hψpos u; positivity)
    (fun u => by
      have h := hric u
      have e : 1 / 12 * (1 / ψ u ^ 2) * (-W u) ^ 2 = W u ^ 2 / (12 * ψ u ^ 2) := by
        have := hψpos u; field_simp
      have e2 : -(1 / 12 : ℝ) * (1 / ψ u ^ 2) * (-W u) ^ 2 = -(W u ^ 2 / (12 * ψ u ^ 2)) := by
        rw [← e]; ring
      show -W' u ≤ -(1 / 12 : ℝ) * (1 / ψ u ^ 2) * (-W u) ^ 2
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
  obtain ⟨h1, h2, h3, h4, h5, h6, _, _⟩ := hbnd u
  have hψu := hψpos u
  have hχu := Real.exp_pos (-σ * e u)
  have hJ0 : (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ1 u - ψ u * e1 u = 0 := by
    have h := hW0 u
    simp only [hW] at h
    have hne : Real.exp (-σ * e u) * ψ u ≠ 0 := by positivity
    rcases mul_eq_zero.mp h with h' | h'
    · exact absurd h' hne
    · exact h'
  have hY : ψ u * e1 u = (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ1 u := by linarith
  obtain ⟨χ, hχ⟩ : ∃ χ, χ = Real.exp (-σ * e u) := ⟨_, rfl⟩
  obtain ⟨F, hF⟩ : ∃ F, F = (2 + L * e u) * ψ1 u ^ 2
        + (L - σ * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2))) * ψ1 u * (ψ u * e1 u)
        + σ * (ψ u * e1 u) ^ 2 := ⟨_, rfl⟩
  obtain ⟨Mv, hMv⟩ : ∃ Mv, Mv = (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) * ψ2 u
        - 2 * ψ1 u * e1 u - ψ u * e2 u + 4 * β * ψ u * (r1 u ^ 2 + r2 u ^ 2) := ⟨_, rfl⟩
  obtain ⟨Z, hZ⟩ : ∃ Z, Z = 4 * (-β) * ((ψ u * r1 u + q1 u * ψ1 u) ^ 2 + (ψ u * r2 u + q2 u * ψ1 u) ^ 2) := ⟨_, rfl⟩
  have eW' : W' u = χ * ψ u * Mv + χ * (F + Z) := by simp only [hW', hχ, hMv, hF, hZ]
  have hw := hW'0 u
  rw [eW'] at hw
  have hM := hMk u
  rw [← hMv] at hM
  rw [← hχ] at hχu
  obtain ⟨ε, hε⟩ : ∃ ε, ε = -β * ψ1 u ^ 2 := ⟨_, rfl⟩
  rw [← hε] at h5 h6
  have hM' : -(ε * ψ1 u ^ 2) ≤ ψ u * Mv := by
    have : (-β) * ψ1 u ^ 4 = ε * ψ1 u ^ 2 := by rw [hε]; ring
    linarith
  have t1 : -(χ * (ε * ψ1 u ^ 2)) ≤ χ * ψ u * Mv := by
    have := mul_le_mul_of_nonneg_left hM' hχu.le
    have e7 : χ * (ψ u * Mv) = χ * ψ u * Mv := by ring
    linarith
  have t2 : 0 ≤ χ * Z := by rw [hZ]; positivity
  have hFle : χ * F ≤ χ * (ε * ψ1 u ^ 2) := by
    have : χ * (F + Z) = χ * F + χ * Z := by ring
    linarith
  have hFc : F = (2 + L * e u + L * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2))) * ψ1 u ^ 2 := by
    rw [hF, hY]; ring
  have hpos : 0 < 2 + L * e u + L * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) - ε := by
    have := coef_pos σ c (L * e u) (L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) ε hc hσ h80a h80b h1 h2
      (by linarith) (by linarith) h6
    have e3 : 2 + L * e u + L * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) - ε
        = 2 + L * e u + (2 * σ - 2) * (2 + (L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2))) - ε := by rw [hLσ]; ring
    rw [e3]; exact this
  rw [hFc] at hFle
  obtain ⟨K, hK⟩ : ∃ K, K = 2 + L * e u + L * (2 + L * e u - 4 * β * (q1 u ^ 2 + q2 u ^ 2)) := ⟨_, rfl⟩
  rw [← hK] at hFle hpos
  have hq2 : (K - ε) * ψ1 u ^ 2 ≤ 0 := by
    by_contra hcon; push Not at hcon
    have := mul_pos hχu hcon
    have e8 : χ * ((K - ε) * ψ1 u ^ 2) = χ * (K * ψ1 u ^ 2) - χ * (ε * ψ1 u ^ 2) := by ring
    linarith
  have h0 : ψ1 u ^ 2 ≤ 0 := by
    by_contra hcon; push Not at hcon; have := mul_pos hpos hcon; linarith
  have h00 : ψ1 u ^ 2 = 0 := le_antisymm h0 (sq_nonneg _)
  exact pow_eq_zero_iff two_ne_zero |>.mp h00

end Static3LineRigid
