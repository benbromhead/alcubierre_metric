import Mathlib

open Real Filter Topology Set

noncomputable section
namespace WeightedRigid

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

/-- `t ≥ 0`, `t² ≤ k² P²`, `P ≥ 0`, `k ≥ 0` ⟹ `t ≤ k P`. -/
lemma le_of_sq_le' {t k P : ℝ} (ht : 0 ≤ t) (hk : 0 ≤ k) (hP : 0 ≤ P) (h : t ^ 2 ≤ (k * P) ^ 2) :
    t ≤ k * P :=
  (pow_le_pow_iff_left₀ ht (mul_nonneg hk hP) (by norm_num)).mp h

/-- `x² ≤ p x + q`, `0 ≤ p` ⟹ `x² ≤ p² + 2 q`. -/
lemma sq_le_of_quad {x p q : ℝ} (h : x ^ 2 ≤ p * x + q) : x ^ 2 ≤ p ^ 2 + 2 * q := by
  have h1 := sq_nonneg (x - p)
  have e : (x - p) ^ 2 = x ^ 2 - 2 * (p * x) + p ^ 2 := by ring
  rw [e] at h1
  linarith

/-- Step B: `y² ≤ 3(β² + m0²α² + κ0²x²)` ⟹ `y ≤ 2(β + m0 α + κ0 x)`. -/
lemma stepB {y β m0 α κ0 x : ℝ} (hy : 0 ≤ y) (hβ : 0 ≤ β) (hm : 0 ≤ m0) (hα : 0 ≤ α)
    (hκ : 0 ≤ κ0) (hx : 0 ≤ x) (hC : y ^ 2 ≤ 3 * (β ^ 2 + m0 ^ 2 * α ^ 2 + κ0 ^ 2 * x ^ 2)) :
    y ≤ 2 * (β + m0 * α + κ0 * x) := by
  have h1 : y ^ 2 ≤ (2 * (β + m0 * α + κ0 * x)) ^ 2 := by
    have e : (2 * (β + m0 * α + κ0 * x)) ^ 2 = 4 * (β ^ 2 + m0 ^ 2 * α ^ 2 + κ0 ^ 2 * x ^ 2)
        + 8 * (β * (m0 * α) + β * (κ0 * x) + (m0 * α) * (κ0 * x)) := by ring
    have p1 := mul_nonneg hβ (mul_nonneg hm hα)
    have p2 := mul_nonneg hβ (mul_nonneg hκ hx)
    have p3 := mul_nonneg (mul_nonneg hm hα) (mul_nonneg hκ hx)
    have p4 : 0 ≤ β ^ 2 + m0 ^ 2 * α ^ 2 + κ0 ^ 2 * x ^ 2 := by positivity
    rw [e]; linarith
  exact (pow_le_pow_iff_left₀ hy (by positivity) (by norm_num)).mp h1

/-- Steps A, C, D: interpolation gives `2 δ α β ≤ P` and `δ γ² ≤ 6 P`. -/
lemma stepACD {s ε κ0 m0 α β γ x y δ P : ℝ} (hs : 0 < s) (hε : 0 < ε) (hκ : 0 ≤ κ0)
    (hm : 0 ≤ m0) (hα : 0 ≤ α) (hβ : 0 ≤ β) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hδ : δ = ε * s) (hP : P = ε ^ 2 * α ^ 2 + 6 * s ^ 2 * β ^ 2)
    (c1 : 16 * δ ≤ 1) (c3 : 64 * κ0 ≤ ε) (c4 : 16 * m0 ≤ ε ^ 2)
    (hint : x ^ 2 ≤ ε * α * x + α * y)
    (hC : y ^ 2 ≤ 3 * (β ^ 2 + m0 ^ 2 * α ^ 2 + κ0 ^ 2 * x ^ 2))
    (hV : γ ^ 2 ≤ 2 * x ^ 2 + 2 * κ0 ^ 2 * α ^ 2) :
    2 * δ * (α * β) ≤ P ∧ δ * γ ^ 2 ≤ 6 * P := by
  have hδpos : 0 < δ := by rw [hδ]; exact mul_pos hε hs
  have hεα : ε ^ 2 * α ^ 2 ≤ P := by
    have : 0 ≤ s ^ 2 * β ^ 2 := by positivity
    rw [hP]; linarith
  have hA : 2 * δ * (α * β) ≤ P := by
    have h1 := sq_nonneg (ε * α - s * β)
    have e1 : (ε * α - s * β) ^ 2 = ε ^ 2 * α ^ 2 - 2 * δ * (α * β) + s ^ 2 * β ^ 2 := by
      rw [hδ]; ring
    have h2 : 0 ≤ s ^ 2 * β ^ 2 := by positivity
    rw [e1] at h1; rw [hP]; linarith
  refine ⟨hA, ?_⟩
  have hB := stepB hy hβ hm hα hκ hx hC
  have hC1 : x ^ 2 ≤ ((ε + 2 * κ0) * α) * x + (2 * (α * β) + 2 * m0 * α ^ 2) := by
    have h1 := mul_le_mul_of_nonneg_left hB hα
    have e : α * (2 * (β + m0 * α + κ0 * x)) = 2 * (α * β) + 2 * m0 * α ^ 2 + 2 * κ0 * α * x := by ring
    have e2 : ((ε + 2 * κ0) * α) * x = ε * α * x + 2 * κ0 * α * x := by ring
    rw [e] at h1; rw [e2]; linarith
  have hC2 := sq_le_of_quad hC1
  have e1 : ((ε + 2 * κ0) * α) ^ 2 ≤ (33 / 32) ^ 2 * (ε ^ 2 * α ^ 2) := by
    have h0 : 0 ≤ ε + 2 * κ0 := by linarith
    have h1 : ε + 2 * κ0 ≤ 33 / 32 * ε := by linarith
    have h2 : (ε + 2 * κ0) ^ 2 ≤ (33 / 32 * ε) ^ 2 := pow_le_pow_left₀ h0 h1 2
    have h3 := mul_le_mul_of_nonneg_right h2 (sq_nonneg α)
    have e : ((ε + 2 * κ0) * α) ^ 2 = (ε + 2 * κ0) ^ 2 * α ^ 2 := by ring
    have e' : (33 / 32 * ε) ^ 2 * α ^ 2 = (33 / 32) ^ 2 * (ε ^ 2 * α ^ 2) := by ring
    rw [e]; rw [e'] at h3; exact h3
  have e2 : 4 * m0 * α ^ 2 ≤ 1 / 4 * (ε ^ 2 * α ^ 2) := by
    have := mul_le_mul_of_nonneg_right c4 (sq_nonneg α)
    have e : 1 / 4 * (ε ^ 2 * α ^ 2) = (ε ^ 2 * α ^ 2) / 4 := by ring
    rw [e]; linarith
  have hk2 : 2 * κ0 ^ 2 * α ^ 2 ≤ 1 / 64 * (ε ^ 2 * α ^ 2) := by
    have h1 : κ0 ^ 2 ≤ (ε / 64) ^ 2 := pow_le_pow_left₀ hκ (by linarith) 2
    have h2 := mul_le_mul_of_nonneg_right h1 (sq_nonneg α)
    have e : (ε / 64) ^ 2 * α ^ 2 = (ε ^ 2 * α ^ 2) / 4096 := by ring
    rw [e] at h2
    have : 0 ≤ ε ^ 2 * α ^ 2 := by positivity
    linarith
  have hγ2 : γ ^ 2 ≤ 3 * (ε ^ 2 * α ^ 2) + 8 * (α * β) := by
    have : 0 ≤ ε ^ 2 * α ^ 2 := by positivity
    nlinarith
  have h4 := mul_le_mul_of_nonneg_left hγ2 hδpos.le
  have h5 : δ * (3 * (ε ^ 2 * α ^ 2)) ≤ 3 / 16 * P := by
    have h6 : δ ≤ 1 / 16 := by linarith
    have := mul_le_mul h6 hεα (by positivity) (by norm_num)
    linarith
  have e3 : δ * (3 * (ε ^ 2 * α ^ 2) + 8 * (α * β)) = δ * (3 * (ε ^ 2 * α ^ 2)) + 4 * (2 * δ * (α * β)) := by
    ring
  rw [e3] at h4
  have hP0 : 0 ≤ P := by rw [hP]; positivity
  linarith

/-- `δ X ≤ δ Y`, `δ > 0` ⟹ `X ≤ Y`, packaged for `k X ≤ δ`, `δ Z ≤ c P` ⟹ `k X Z ≤ c P`. -/
lemma absorb {k X Z δ cP : ℝ} (_hδ : 0 < δ) (_hX : 0 ≤ X) (hZ : 0 ≤ Z) (hk : k * X ≤ δ)
    (hD : δ * Z ≤ cP) : k * X * Z ≤ cP := by
  have h1 : k * X * Z ≤ δ * Z := mul_le_mul_of_nonneg_right hk hZ
  linarith

/-- Step E: the error terms of small14 sec. 3.2 total at most `3 P / 8`. -/
lemma stepE {s ε κ0 m0 d0 z0 N1 N2 α β γ δ P : ℝ} (hs : 0 < s) (hε : 0 < ε) (hκ : 0 ≤ κ0)
    (hm : 0 ≤ m0) (hd : 0 ≤ d0) (hz : 0 ≤ z0) (hN1 : 0 ≤ N1) (hN2 : 0 ≤ N2)
    (hα : 0 ≤ α) (hβ : 0 ≤ β) (hγ : 0 ≤ γ)
    (hδ : δ = ε * s) (hP : P = ε ^ 2 * α ^ 2 + 6 * s ^ 2 * β ^ 2)
    (c1 : 16 * δ ≤ 1) (c2 : 256 * N1 ^ 2 * δ ≤ 1) (c3 : 64 * κ0 ≤ ε)
    (c5 : 6144 * d0 ^ 2 ≤ δ) (c6 : 24576 * (s ^ 2) ^ 2 * m0 ^ 2 ≤ δ)
    (c7 : 192 * z0 ≤ δ) (c8 : 192 * s * κ0 ≤ 1) (c9 : 1024 * N2 ^ 2 * κ0 ^ 2 * s ^ 2 ≤ δ)
    (hA : 2 * δ * (α * β) ≤ P) (hD : δ * γ ^ 2 ≤ 6 * P) :
    2 * ε * κ0 * α ^ 2 + ε * d0 * α * γ + 2 * s ^ 2 * ε * N1 * γ * β
      + 2 * s ^ 2 * ε ^ 2 * α * β + 12 * s ^ 2 * ε * κ0 * α * β + 2 * s ^ 2 * ε * m0 * α * γ
      + z0 * γ ^ 2 + s ^ 2 * N2 * κ0 * γ * β ≤ 3 / 8 * P := by
  have hδpos : 0 < δ := by rw [hδ]; exact mul_pos hε hs
  have hP0 : 0 ≤ P := by rw [hP]; positivity
  have hεα : ε ^ 2 * α ^ 2 ≤ P := by
    have : 0 ≤ s ^ 2 * β ^ 2 := by positivity
    rw [hP]; linarith
  have hsβ : s ^ 2 * β ^ 2 ≤ P / 6 := by
    have : 0 ≤ ε ^ 2 * α ^ 2 := by positivity
    rw [hP]; linarith
  have Ea : 2 * ε * κ0 * α ^ 2 ≤ P / 32 := by
    have h1 := mul_le_mul_of_nonneg_left c3 (mul_nonneg hε.le (sq_nonneg α))
    have e : ε * α ^ 2 * ε = ε ^ 2 * α ^ 2 := by ring
    have e2 : ε * α ^ 2 * (64 * κ0) = 32 * (2 * ε * κ0 * α ^ 2) := by ring
    rw [e, e2] at h1
    linarith
  have Eb : ε * d0 * α * γ ≤ P / 32 := by
    have hdγ : 6144 * d0 ^ 2 * γ ^ 2 ≤ 6 * P :=
      absorb (k := 6144) hδpos (sq_nonneg d0) (sq_nonneg γ) c5 hD
    have h2 : (ε * d0 * α * γ) ^ 2 ≤ (1 / 32 * P) ^ 2 := by
      have e : (ε * d0 * α * γ) ^ 2 = (ε ^ 2 * α ^ 2) * (d0 ^ 2 * γ ^ 2) := by ring
      rw [e]
      have h3 : d0 ^ 2 * γ ^ 2 ≤ P / 1024 := by linarith
      have := mul_le_mul hεα h3 (by positivity) hP0
      have e2 : (1 / 32 * P) ^ 2 = P * (P / 1024) := by ring
      rw [e2]; exact this
    have := le_of_sq_le' (by positivity) (by norm_num) hP0 h2
    linarith
  have Ec : 2 * s ^ 2 * ε * N1 * γ * β ≤ P / 8 := by
    have h2 : (2 * s ^ 2 * ε * N1 * γ * β) ^ 2 ≤ (1 / 8 * P) ^ 2 := by
      have e : (2 * s ^ 2 * ε * N1 * γ * β) ^ 2 = (4 * N1 ^ 2 * δ) * ((δ * γ ^ 2) * (s ^ 2 * β ^ 2)) := by
        rw [hδ]; ring
      rw [e]
      have h1 : 4 * N1 ^ 2 * δ ≤ 1 / 64 := by linarith
      have h3 : (δ * γ ^ 2) * (s ^ 2 * β ^ 2) ≤ 6 * P * (P / 6) :=
        mul_le_mul hD hsβ (by positivity) (by positivity)
      have := mul_le_mul h1 h3 (by positivity) (by norm_num)
      have e2 : (1 / 8 * P) ^ 2 = 1 / 64 * (6 * P * (P / 6)) := by ring
      rw [e2]; exact this
    have := le_of_sq_le' (by positivity) (by norm_num) hP0 h2
    linarith
  have Ed : 2 * s ^ 2 * ε ^ 2 * α * β ≤ P / 16 := by
    have e : 2 * s ^ 2 * ε ^ 2 * α * β = δ * (2 * δ * (α * β)) := by rw [hδ]; ring
    rw [e]
    have h6 : δ ≤ 1 / 16 := by linarith
    have := mul_le_mul h6 hA (by positivity) (by norm_num)
    linarith
  have Ee : 12 * s ^ 2 * ε * κ0 * α * β ≤ P / 32 := by
    have e : 12 * s ^ 2 * ε * κ0 * α * β = 6 * s * κ0 * (2 * δ * (α * β)) := by rw [hδ]; ring
    rw [e]
    have h1 : 6 * s * κ0 ≤ 1 / 32 := by linarith
    have := mul_le_mul h1 hA (by positivity) (by norm_num)
    linarith
  have Ef : 2 * s ^ 2 * ε * m0 * α * γ ≤ P / 32 := by
    have hmγ : 24576 * ((s ^ 2) ^ 2 * m0 ^ 2) * γ ^ 2 ≤ 6 * P :=
      absorb (k := 24576) hδpos (by positivity) (sq_nonneg γ) (by linarith) hD
    have h2 : (2 * s ^ 2 * ε * m0 * α * γ) ^ 2 ≤ (1 / 32 * P) ^ 2 := by
      have e : (2 * s ^ 2 * ε * m0 * α * γ) ^ 2 = 4 * (ε ^ 2 * α ^ 2) * ((s ^ 2) ^ 2 * m0 ^ 2 * γ ^ 2) := by
        ring
      rw [e]
      have h3 : (s ^ 2) ^ 2 * m0 ^ 2 * γ ^ 2 ≤ P / 4096 := by linarith
      have := mul_le_mul hεα h3 (by positivity) hP0
      have e2 : (1 / 32 * P) ^ 2 = 4 * (P * (P / 4096)) := by ring
      rw [e2]; linarith
    have := le_of_sq_le' (by positivity) (by norm_num) hP0 h2
    linarith
  have Eg : z0 * γ ^ 2 ≤ P / 32 := by
    have := absorb (k := 192) hδpos hz (sq_nonneg γ) c7 hD
    linarith
  have Eh : s ^ 2 * N2 * κ0 * γ * β ≤ P / 32 := by
    have hg : 1024 * (N2 ^ 2 * κ0 ^ 2 * s ^ 2) * γ ^ 2 ≤ 6 * P :=
      absorb (k := 1024) hδpos (by positivity) (sq_nonneg γ) (by linarith) hD
    have h2 : (s ^ 2 * N2 * κ0 * γ * β) ^ 2 ≤ (1 / 32 * P) ^ 2 := by
      have e : (s ^ 2 * N2 * κ0 * γ * β) ^ 2 = ((N2 ^ 2 * κ0 ^ 2 * s ^ 2) * γ ^ 2) * (s ^ 2 * β ^ 2) := by ring
      rw [e]
      have h3 : (N2 ^ 2 * κ0 ^ 2 * s ^ 2) * γ ^ 2 ≤ 6 * P / 1024 := by linarith
      have := mul_le_mul h3 hsβ (by positivity) (by positivity)
      have e2 : (1 / 32 * P) ^ 2 = 6 * P / 1024 * (P / 6) := by ring
      rw [e2]; exact this
    have := le_of_sq_le' (by positivity) (by norm_num) hP0 h2
    linarith
  linarith

/-- Step F: the bound on `F`. -/
lemma stepF {s ε κ0 m0 d0 α β γ δ P ν F ψ0 : ℝ} (hs : 0 < s) (hε : 0 < ε) (hκ : 0 ≤ κ0)
    (hm : 0 ≤ m0) (hd : 0 ≤ d0) (hα : 0 ≤ α) (hβ : 0 ≤ β) (hγ : 0 ≤ γ) (hν : 0 ≤ ν)
    (hδ : δ = ε * s) (hP : P = ε ^ 2 * α ^ 2 + 6 * s ^ 2 * β ^ 2)
    (c1 : 16 * δ ≤ 1) (c3 : 64 * κ0 ≤ ε) (c5 : 6144 * d0 ^ 2 ≤ δ)
    (c6 : 24576 * (s ^ 2) ^ 2 * m0 ^ 2 ≤ δ) (c8 : 192 * s * κ0 ≤ 1) (hD : δ * γ ^ 2 ≤ 6 * P)
    (hF : |F| ≤ ν * ((2 * ε + 4 * κ0) * α + (d0 + 2 * s ^ 2 * m0) * γ
      + (2 * s ^ 2 * ε + 12 * s ^ 2 * κ0) * β))
    (hN : ν ^ 2 * (ε - 2 * κ0) ≤ 2 * ψ0 ^ 2) :
    ε * F ^ 2 ≤ 34 * ψ0 ^ 2 * P := by
  have hδpos : 0 < δ := by rw [hδ]; exact mul_pos hε hs
  have hP0 : 0 ≤ P := by rw [hP]; positivity
  have hεα : ε ^ 2 * α ^ 2 ≤ P := by
    have : 0 ≤ s ^ 2 * β ^ 2 := by positivity
    rw [hP]; linarith
  have hsβ : s ^ 2 * β ^ 2 ≤ P / 6 := by
    have : 0 ≤ ε ^ 2 * α ^ 2 := by positivity
    rw [hP]; linarith
  obtain ⟨A1, hA1⟩ : ∃ A1, A1 = (2 * ε + 4 * κ0) * α := ⟨_, rfl⟩
  obtain ⟨B1, hB1⟩ : ∃ B1, B1 = (d0 + 2 * s ^ 2 * m0) * γ := ⟨_, rfl⟩
  obtain ⟨C1, hC1⟩ : ∃ C1, C1 = (2 * s ^ 2 * ε + 12 * s ^ 2 * κ0) * β := ⟨_, rfl⟩
  rw [← hA1, ← hB1, ← hC1] at hF
  have t1 : A1 ^ 2 ≤ 5 * P := by
    have h0 : 0 ≤ 2 * ε + 4 * κ0 := by linarith
    have h1 : 2 * ε + 4 * κ0 ≤ 33 / 16 * ε := by linarith
    have h2 : (2 * ε + 4 * κ0) ^ 2 ≤ (33 / 16 * ε) ^ 2 := pow_le_pow_left₀ h0 h1 2
    have h3 := mul_le_mul_of_nonneg_right h2 (sq_nonneg α)
    have e : A1 ^ 2 = (2 * ε + 4 * κ0) ^ 2 * α ^ 2 := by rw [hA1]; ring
    have e' : (33 / 16 * ε) ^ 2 * α ^ 2 = (33 / 16) ^ 2 * (ε ^ 2 * α ^ 2) := by ring
    rw [e]; rw [e'] at h3
    have : 0 ≤ ε ^ 2 * α ^ 2 := by positivity
    nlinarith
  have t2 : B1 ^ 2 ≤ P / 64 := by
    have h1 : B1 ^ 2 ≤ 2 * (d0 ^ 2 * γ ^ 2) + 8 * ((s ^ 2) ^ 2 * m0 ^ 2 * γ ^ 2) := by
      have e : 2 * (d0 ^ 2 * γ ^ 2) + 8 * ((s ^ 2) ^ 2 * m0 ^ 2 * γ ^ 2) - B1 ^ 2
          = ((d0 - 2 * s ^ 2 * m0) * γ) ^ 2 := by rw [hB1]; ring
      have := sq_nonneg ((d0 - 2 * s ^ 2 * m0) * γ)
      linarith
    have hdγ : 6144 * d0 ^ 2 * γ ^ 2 ≤ 6 * P :=
      absorb (k := 6144) hδpos (sq_nonneg d0) (sq_nonneg γ) c5 hD
    have hmγ : 24576 * ((s ^ 2) ^ 2 * m0 ^ 2) * γ ^ 2 ≤ 6 * P :=
      absorb (k := 24576) hδpos (by positivity) (sq_nonneg γ) (by linarith) hD
    linarith
  have t3 : C1 ^ 2 ≤ P / 64 := by
    have e : C1 ^ 2 = (2 * δ + 12 * s * κ0) ^ 2 * (s ^ 2 * β ^ 2) := by rw [hC1, hδ]; ring
    rw [e]
    have h0 : 0 ≤ 2 * δ + 12 * s * κ0 := by positivity
    have h1 : 2 * δ + 12 * s * κ0 ≤ 3 / 16 := by linarith
    have h2 : (2 * δ + 12 * s * κ0) ^ 2 ≤ (3 / 16) ^ 2 := pow_le_pow_left₀ h0 h1 2
    have := mul_le_mul h2 hsβ (by positivity) (by norm_num)
    linarith
  have hS2 : (A1 + B1 + C1) ^ 2 ≤ 16 * P := by
    have e3 : 3 * (A1 ^ 2 + B1 ^ 2 + C1 ^ 2) - (A1 + B1 + C1) ^ 2
        = (A1 - B1) ^ 2 + (A1 - C1) ^ 2 + (B1 - C1) ^ 2 := by ring
    have := sq_nonneg (A1 - B1); have := sq_nonneg (A1 - C1); have := sq_nonneg (B1 - C1)
    linarith
  have hS0 : 0 ≤ A1 + B1 + C1 := by
    rw [hA1, hB1, hC1]
    have : 0 ≤ 2 * ε + 4 * κ0 := by linarith
    positivity
  have hF2 : F ^ 2 ≤ ν ^ 2 * (A1 + B1 + C1) ^ 2 := by
    have h2 : 0 ≤ ν * (A1 + B1 + C1) := mul_nonneg hν hS0
    have h3 : |F| ^ 2 ≤ (ν * (A1 + B1 + C1)) ^ 2 := pow_le_pow_left₀ (abs_nonneg F) hF 2
    rw [sq_abs] at h3
    have e : (ν * (A1 + B1 + C1)) ^ 2 = ν ^ 2 * (A1 + B1 + C1) ^ 2 := by ring
    rw [e] at h3; exact h3
  have hνε : ν ^ 2 * ε ≤ 64 / 31 * ψ0 ^ 2 := by
    have h1 : ν ^ 2 * (31 / 32 * ε) ≤ ν ^ 2 * (ε - 2 * κ0) :=
      mul_le_mul_of_nonneg_left (by linarith) (sq_nonneg ν)
    have e : ν ^ 2 * (31 / 32 * ε) = 31 / 32 * (ν ^ 2 * ε) := by ring
    rw [e] at h1
    linarith
  have h1 : ε * F ^ 2 ≤ (ν ^ 2 * ε) * (A1 + B1 + C1) ^ 2 := by
    have := mul_le_mul_of_nonneg_left hF2 hε.le
    have e : ε * (ν ^ 2 * (A1 + B1 + C1) ^ 2) = (ν ^ 2 * ε) * (A1 + B1 + C1) ^ 2 := by ring
    rw [e] at this; exact this
  have h2 : (ν ^ 2 * ε) * (A1 + B1 + C1) ^ 2 ≤ (64 / 31 * ψ0 ^ 2) * (16 * P) :=
    mul_le_mul hνε hS2 (sq_nonneg _) (by positivity)
  have hψ2 : 0 ≤ ψ0 ^ 2 := sq_nonneg _
  have h3 : (64 / 31 * ψ0 ^ 2) * (16 * P) ≤ 34 * ψ0 ^ 2 * P := by
    have h4 := mul_nonneg hψ2 hP0
    have e : (64 / 31 * ψ0 ^ 2) * (16 * P) = 1024 / 31 * (ψ0 ^ 2 * P) := by ring
    have e2 : 34 * ψ0 ^ 2 * P = 34 * (ψ0 ^ 2 * P) := by ring
    rw [e, e2]; linarith
  linarith

theorem weighted_rigid :
    ∀ (a s ε κ0 m0 d0 z0 N1 N2 : ℝ) (F F1 ψ0 α β γ x y ν : ℝ → ℝ),
      0 < s → a = s ^ 2 → 0 < ε → 0 ≤ κ0 → 0 ≤ m0 → 0 ≤ d0 → 0 ≤ z0 → 0 ≤ N1 → 0 ≤ N2 →
      16 * (ε * s) ≤ 1 → 256 * N1 ^ 2 * (ε * s) ≤ 1 → 64 * κ0 ≤ ε → 16 * m0 ≤ ε ^ 2 →
      6144 * d0 ^ 2 ≤ ε * s → 24576 * a ^ 2 * m0 ^ 2 ≤ ε * s → 192 * z0 ≤ ε * s →
      192 * s * κ0 ≤ 1 → 1024 * N2 ^ 2 * κ0 ^ 2 * a ≤ ε * s →
      (∀ u, HasDerivAt F (F1 u) u) → Continuous ψ0 → (∀ u, 0 < ψ0 u) →
      (∀ u, 0 ≤ α u ∧ 0 ≤ β u ∧ 0 ≤ γ u ∧ 0 ≤ x u ∧ 0 ≤ y u ∧ 0 ≤ ν u) →
      (∀ u, x u ^ 2 ≤ ε * α u * x u + α u * y u) →
      (∀ u, y u ^ 2 ≤ 3 * (β u ^ 2 + m0 ^ 2 * α u ^ 2 + κ0 ^ 2 * x u ^ 2)) →
      (∀ u, γ u ^ 2 ≤ 2 * x u ^ 2 + 2 * κ0 ^ 2 * α u ^ 2) →
      (∀ u, ε ^ 2 * α u ^ 2 + 6 * a * β u ^ 2
          - (2 * ε * κ0 * α u ^ 2 + ε * d0 * α u * γ u + 2 * a * ε * N1 * γ u * β u
            + 2 * a * ε ^ 2 * α u * β u + 12 * a * ε * κ0 * α u * β u + 2 * a * ε * m0 * α u * γ u
            + z0 * γ u ^ 2 + a * N2 * κ0 * γ u * β u) ≤ F1 u) →
      (∀ u, |F u| ≤ ν u * ((2 * ε + 4 * κ0) * α u + (d0 + 2 * a * m0) * γ u
          + (2 * a * ε + 12 * a * κ0) * β u)) →
      (∀ u, ν u ^ 2 * (ε - 2 * κ0) ≤ 2 * ψ0 u ^ 2) →
      Tendsto (fun t => ∫ u in (0:ℝ)..t, 1 / ψ0 u ^ 2) atTop atTop →
      Tendsto (fun t => ∫ u in t..(0:ℝ), 1 / ψ0 u ^ 2) atBot atTop →
      ∀ u, α u = 0 := by
  intro a s ε κ0 m0 d0 z0 N1 N2 F F1 ψ0 α β γ x y ν hs ha hε hκ hm hd hz hN1 hN2 c1 c2 c3 c4 c5 c6
    c7 c8 c9 hFd hψc hψpos hnn hint hC hV hQ hFb hN hcomp1 hcomp2
  subst ha
  have key : ∀ u, 5 / 8 * (ε ^ 2 * α u ^ 2 + 6 * s ^ 2 * β u ^ 2) ≤ F1 u ∧
      ε * F u ^ 2 ≤ 55 * ψ0 u ^ 2 * F1 u := by
    intro u
    obtain ⟨hα, hβ, hγ, hx, hy, hν⟩ := hnn u
    obtain ⟨δ, hδ⟩ : ∃ δ, δ = ε * s := ⟨_, rfl⟩
    obtain ⟨P, hP⟩ : ∃ P, P = ε ^ 2 * α u ^ 2 + 6 * s ^ 2 * β u ^ 2 := ⟨_, rfl⟩
    rw [← hδ] at c1 c2 c5 c6 c7 c9
    obtain ⟨hA, hD⟩ := stepACD hs hε hκ hm hα hβ hx hy hδ hP c1 c3 c4 (hint u) (hC u) (hV u)
    have hE := stepE hs hε hκ hm hd hz hN1 hN2 hα hβ hγ hδ hP c1 c2 c3 c5 c6 c7 c8 c9 hA hD
    have hFF := stepF hs hε hκ hm hd hα hβ hγ hν hδ hP c1 c3 c5 c6 c8 hD (hFb u) (hN u)
    have hQu := hQ u
    rw [← hP] at hQu ⊢
    have hP0 : 0 ≤ P := by rw [hP]; positivity
    have h1 : 5 / 8 * P ≤ F1 u := by linarith
    refine ⟨h1, ?_⟩
    have hψ2 : 0 ≤ ψ0 u ^ 2 := sq_nonneg _
    have h2 : 34 * ψ0 u ^ 2 * P ≤ 34 * ψ0 u ^ 2 * (8 / 5 * F1 u) :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have h3 : 0 ≤ ψ0 u ^ 2 * F1 u := mul_nonneg hψ2 (by linarith)
    have e : 34 * ψ0 u ^ 2 * (8 / 5 * F1 u) = 272 / 5 * (ψ0 u ^ 2 * F1 u) := by ring
    have e2 : 55 * ψ0 u ^ 2 * F1 u = 55 * (ψ0 u ^ 2 * F1 u) := by ring
    rw [e] at h2; rw [e2]
    linarith
  have hac : Continuous (fun u => 1 / ψ0 u ^ 2) :=
    continuous_const.div (hψc.pow 2) (fun u => by have := hψpos u; positivity)
  have hzero := riccati_weight (w := fun u => -F u) (w' := fun u => -F1 u)
    (a := fun u => 1 / ψ0 u ^ 2) (c := ε / 55) (by positivity)
    (fun u => (hFd u).neg) hac (fun u => by have := hψpos u; positivity)
    (fun u => by
      have hψ2 : 0 < ψ0 u ^ 2 := by have := hψpos u; positivity
      have h := (key u).2
      have e : -(ε / 55) * (1 / ψ0 u ^ 2) * (-F u) ^ 2 = -(ε * F u ^ 2 / (55 * ψ0 u ^ 2)) := by
        field_simp
      show -F1 u ≤ -(ε / 55) * (1 / ψ0 u ^ 2) * (-F u) ^ 2
      rw [e, neg_le_neg_iff, div_le_iff₀ (by positivity)]
      linarith)
    (prim_surj hac hcomp1 hcomp2)
  have hF0 : F = fun _ => (0:ℝ) := funext fun u => by have := hzero u; linarith
  have hF10 : ∀ u, F1 u = 0 := by
    intro u
    have h1 := hFd u
    rw [hF0] at h1
    exact h1.unique (hasDerivAt_const u 0)
  intro u
  obtain ⟨hα, hβ, _, _, _, _⟩ := hnn u
  have h := (key u).1
  rw [hF10 u] at h
  have h2 : 0 ≤ 6 * s ^ 2 * β u ^ 2 := by positivity
  have h3 : ε ^ 2 * α u ^ 2 ≤ 0 := by linarith
  have h4 : α u ^ 2 ≤ 0 := by
    by_contra hc
    push Not at hc
    have : 0 < ε ^ 2 * α u ^ 2 := mul_pos (by positivity) hc
    linarith
  have h5 : α u ^ 2 = 0 := le_antisymm h4 (sq_nonneg _)
  exact pow_eq_zero_iff two_ne_zero |>.mp h5

end WeightedRigid
