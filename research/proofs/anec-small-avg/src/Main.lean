import Mathlib

open Real MeasureTheory

noncomputable section
namespace AvgRiccati

/-- If `w' ≤ -c a w²` on the whole line (`c > 0`, `a > 0` continuous) and the primitive of `a`
takes every real value, then `w ≡ 0`. -/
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

/-- Core of clause (1). -/
theorem avg_core (δ K : ℝ) (U G Y Y1 D : ℝ → ℝ) (hδ : 0 < δ) (hK : K ^ 2 < 8 * δ)
    (hU : ∀ s, 0 < U s) (hD : ∀ s, 0 ≤ D s)
    (dU : ∀ s, HasDerivAt U (Y s + G s) s) (dY : ∀ s, HasDerivAt Y (Y1 s) s)
    (hY1 : ∀ s, Y1 s ≤ -δ * D s) (hG : ∀ s, G s ^ 2 ≤ K ^ 2 * U s * D s)
    (hsurj : ∀ M : ℝ, ∃ s, (∫ t in (0:ℝ)..s, 1 / Real.sqrt (U t)) = M) :
    ∀ s, Y s = 0 ∧ G s = 0 ∧ D s = 0 := by
  have hr : ∀ s, 0 < Real.sqrt (U s) := fun s => Real.sqrt_pos.mpr (hU s)
  have hUc : Continuous U := continuous_iff_continuousAt.mpr fun s => (dU s).continuousAt
  have hac : Continuous (fun s => 1 / Real.sqrt (U s)) :=
    Continuous.div continuous_const (Real.continuous_sqrt.comp hUc) (fun s => (hr s).ne')
  have key : ∀ s, 0 ≤ 16 * δ ^ 2 * (U s * D s) + 8 * δ * (Y s * G s) + K ^ 2 * Y s ^ 2 := by
    intro s
    have hUD : 0 ≤ U s * D s := mul_nonneg (hU s).le (hD s)
    by_cases hK0 : K ^ 2 = 0
    · have hG0 : G s ^ 2 ≤ 0 := by
        have := hG s
        rw [hK0] at this
        simpa using this
      have hG00 : G s = 0 := by nlinarith [sq_nonneg (G s)]
      rw [hK0, hG00]
      nlinarith [mul_nonneg (sq_nonneg δ) hUD]
    · have hKpos : 0 < K ^ 2 := lt_of_le_of_ne (sq_nonneg K) (Ne.symm hK0)
      have h1 : 0 ≤ K ^ 2 * (U s * D s) - G s ^ 2 := by nlinarith [hG s]
      have h2 : 0 ≤ (4 * δ * G s + K ^ 2 * Y s) ^ 2 := sq_nonneg _
      have h3 : 0 ≤ K ^ 2 * (16 * δ ^ 2 * (U s * D s) + 8 * δ * (Y s * G s) + K ^ 2 * Y s ^ 2) := by
        nlinarith [mul_nonneg (sq_nonneg δ) h1]
      exact nonneg_of_mul_nonneg_right h3 hKpos
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = (8 * δ - K ^ 2) / (16 * δ) := ⟨_, rfl⟩
  have hcpos : 0 < c := by rw [hc]; exact div_pos (by linarith) (by linarith)
  have hc2 : c * (16 * δ) = 8 * δ - K ^ 2 := by rw [hc]; field_simp
  have dW : ∀ s, HasDerivAt (fun s => Y s / Real.sqrt (U s))
      ((Y1 s * Real.sqrt (U s) - Y s * ((Y s + G s) / (2 * Real.sqrt (U s))))
        / Real.sqrt (U s) ^ 2) s :=
    fun s => (dY s).div ((dU s).sqrt (hU s).ne') (hr s).ne'
  have hW0 : ∀ s, Y s / Real.sqrt (U s) = 0 := by
    refine riccati_weight (c := c) hcpos dW hac (fun s => one_div_pos.mpr (hr s)) (fun s => ?_) hsurj
    have hr2 : Real.sqrt (U s) ^ 2 = U s := Real.sq_sqrt (hU s).le
    have hrs := hr s
    obtain ⟨r, hrdef⟩ : ∃ r : ℝ, r = Real.sqrt (U s) := ⟨_, rfl⟩
    rw [← hrdef] at hrs hr2 ⊢
    have hk := key s
    have h1 := hY1 s
    have hUs := hU s
    have hpoly : 8 * δ * (2 * Y1 s * U s - Y s * (Y s + G s) + 2 * c * Y s ^ 2) ≤ 0 := by
      have e : 8 * δ * (2 * c * Y s ^ 2) = (8 * δ - K ^ 2) * Y s ^ 2 := by
        have : 8 * δ * (2 * c * Y s ^ 2) = c * (16 * δ) * Y s ^ 2 := by ring
        rw [this, hc2]
      have h4 : Y1 s * U s ≤ -δ * D s * U s := mul_le_mul_of_nonneg_right h1 hUs.le
      nlinarith [mul_nonneg hδ.le (sub_nonneg.mpr h4)]
    have hmain : 2 * Y1 s * U s - Y s * (Y s + G s) + 2 * c * Y s ^ 2 ≤ 0 := by
      by_contra hcon
      have hcon := not_le.mp hcon
      have : 0 < 8 * δ * (2 * Y1 s * U s - Y s * (Y s + G s) + 2 * c * Y s ^ 2) :=
        mul_pos (by linarith) hcon
      linarith
    have e1 : (Y1 s * r - Y s * ((Y s + G s) / (2 * r))) / r ^ 2
        - (-c * (1 / r) * (Y s / r) ^ 2)
        = (2 * Y1 s * r ^ 2 - Y s * (Y s + G s) + 2 * c * Y s ^ 2) / (2 * r ^ 3) := by
      field_simp
      ring
    have e2 : (2 * Y1 s * r ^ 2 - Y s * (Y s + G s) + 2 * c * Y s ^ 2) / (2 * r ^ 3) ≤ 0 := by
      apply div_nonpos_of_nonpos_of_nonneg
      · rw [hr2]; exact hmain
      · positivity
    linarith
  have hY0 : ∀ s, Y s = 0 := fun s => by
    have h := hW0 s
    rcases div_eq_zero_iff.mp h with h1 | h1
    · exact h1
    · exact absurd h1 (hr s).ne'
  have hY10 : ∀ s, Y1 s = 0 := fun s => by
    have hfun : Y = fun _ => (0:ℝ) := funext hY0
    have h0 : HasDerivAt Y 0 s := by
      rw [hfun]; exact hasDerivAt_const s 0
    exact (dY s).unique h0
  intro s
  have hD0 : D s = 0 := by
    have h1 := hY1 s
    rw [hY10 s] at h1
    have : δ * D s ≤ 0 := by linarith
    have h2 : D s ≤ 0 := by
      by_contra hcon
      have hcon := not_le.mp hcon
      have := mul_pos hδ hcon
      linarith
    exact le_antisymm h2 (hD s)
  have hG0 : G s = 0 := by
    have h := hG s
    rw [hD0, mul_zero] at h
    nlinarith [sq_nonneg (G s)]
  exact ⟨hY0 s, hG0, hD0⟩

/-- **Averaged Riccati kernel for the transversally averaged null energy identity.**
Reading. On a null hyperplane `N` of a conformally flat metric `g = ψ⁻² η` with generators along
`∂_s`, the exact identity of `anec-small-bdd-2` clause (1), multiplied by a transverse weight
`ω(x⊥) ≥ 0` and integrated over the transverse plane (or over a period cell when `ψ` is periodic
across the generators), gives functions of the generator parameter `s` alone:
`U = ∫ ω ψ⁴ f`, `G = ∫ ω ψ³ ψ_s g₁`, `D = ∫ ω ψ² ψ_s²`, `Y = U' - G` (minus the averaged flux),
with `Y' ≤ -δ D` (null energy condition of the classical part along the generators and positivity
`≥ δ` of the weighted coefficient) and `G² ≤ K² U D` (Cauchy-Schwarz, `g₁² ≤ K² f`).
(1) If `K² < 8 δ` and the averaged affine parameter `∫ ds / √U` is onto `ℝ` (averaged null
completeness), then `Y = 0`, `G = 0`, `D = 0` everywhere: `ψ_s = 0` on the support of the weight.
No bound on `U` (growth of `ψ` along the generators is allowed up to averaged completeness) and
no bound on any derivative is assumed.
(2) The hypotheses are satisfiable (Minkowski: `U = 1`, `G = Y = D = 0`).
(3) Averaged completeness cannot be dropped: `U = D = e^{2s}`, `G = 6 e^{2s}`, `Y = -4 e^{2s}`
satisfy every other hypothesis of (1) with `δ = 6`, `K = 6`, and `D ≠ 0`. -/
theorem avg_riccati :
    -- (1) averaged Riccati kernel
    (∀ (δ K : ℝ) (U G Y Y1 D : ℝ → ℝ), 0 < δ → K ^ 2 < 8 * δ →
      (∀ s, 0 < U s) → (∀ s, 0 ≤ D s) →
      (∀ s, HasDerivAt U (Y s + G s) s) →
      (∀ s, HasDerivAt Y (Y1 s) s) →
      (∀ s, Y1 s ≤ -δ * D s) →
      (∀ s, G s ^ 2 ≤ K ^ 2 * U s * D s) →
      (∀ M : ℝ, ∃ s, (∫ t in (0:ℝ)..s, 1 / Real.sqrt (U t)) = M) →
      ∀ s, Y s = 0 ∧ G s = 0 ∧ D s = 0) ∧
    -- (2) satisfiable
    (∃ U G Y Y1 D : ℝ → ℝ, (∀ s, 0 < U s) ∧ (∀ s, 0 ≤ D s) ∧
      (∀ s, HasDerivAt U (Y s + G s) s) ∧ (∀ s, HasDerivAt Y (Y1 s) s) ∧
      (∀ s, Y1 s ≤ -6 * D s) ∧ (∀ s, G s ^ 2 ≤ (6:ℝ) ^ 2 * U s * D s) ∧
      (∀ M : ℝ, ∃ s, (∫ t in (0:ℝ)..s, 1 / Real.sqrt (U t)) = M)) ∧
    -- (3) averaged completeness cannot be dropped
    (∃ U G Y Y1 D : ℝ → ℝ, (∀ s, 0 < U s) ∧ (∀ s, 0 ≤ D s) ∧
      (∀ s, HasDerivAt U (Y s + G s) s) ∧ (∀ s, HasDerivAt Y (Y1 s) s) ∧
      (∀ s, Y1 s ≤ -6 * D s) ∧ (∀ s, G s ^ 2 ≤ (6:ℝ) ^ 2 * U s * D s) ∧ D 0 ≠ 0) := by
  refine ⟨avg_core, ?_, ?_⟩
  · refine ⟨fun _ => 1, fun _ => 0, fun _ => 0, fun _ => 0, fun _ => 0, fun _ => one_pos,
      fun _ => le_rfl, fun s => ?_, fun s => hasDerivAt_const s 0, fun _ => by norm_num,
      fun _ => by norm_num, fun M => ⟨M, ?_⟩⟩
    · simpa using hasDerivAt_const s (1:ℝ)
    · simp
  · refine ⟨fun s => Real.exp (2 * s), fun s => 6 * Real.exp (2 * s),
      fun s => -4 * Real.exp (2 * s), fun s => -8 * Real.exp (2 * s), fun s => Real.exp (2 * s),
      fun s => Real.exp_pos _, fun s => (Real.exp_pos _).le, fun s => ?_, fun s => ?_,
      fun s => ?_, fun s => ?_, ?_⟩
    · have h : HasDerivAt (fun s : ℝ => Real.exp (2 * s)) (Real.exp (2 * s) * 2) s := by
        simpa using ((hasDerivAt_id s).const_mul (2:ℝ)).exp
      refine h.congr_deriv ?_
      ring
    · have h : HasDerivAt (fun s : ℝ => Real.exp (2 * s)) (Real.exp (2 * s) * 2) s := by
        simpa using ((hasDerivAt_id s).const_mul (2:ℝ)).exp
      refine (h.const_mul (-4:ℝ)).congr_deriv ?_
      ring
    · have := Real.exp_pos (2 * s)
      show -8 * Real.exp (2 * s) ≤ -6 * Real.exp (2 * s)
      linarith
    · show (6 * Real.exp (2 * s)) ^ 2 ≤ (6:ℝ) ^ 2 * Real.exp (2 * s) * Real.exp (2 * s)
      apply le_of_eq
      ring
    · show Real.exp (2 * 0) ≠ 0
      exact (Real.exp_pos _).ne'

end AvgRiccati
