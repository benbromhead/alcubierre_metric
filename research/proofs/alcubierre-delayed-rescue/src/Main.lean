import Mathlib

open Set MeasureTheory
namespace Rescue31
private theorem collapse {f d : ℝ → ℝ} {l r b : ℝ} (lr : l ≤ r) (hb : 0 < b)
    (h0 : f l ≤ -b) (hd : ∀ s ∈ Icc l r, HasDerivAt f (d s) s)
    (hn : ∀ s ∈ Ioo l r, d s ≤ 0)
    (he : ∀ s ∈ Ioo l r, f s < 0 → d s ≤ -(f s)^2 / 2) :
    (r-l) * b < 2 ∧ f r ≤ -(2*b / (2-(r-l)*b)) := by
  have hi : interior (Icc l r) = Ioo l r := interior_Icc
  have mono : AntitoneOn f (Icc l r) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc l r)
    · exact fun s hs => (hd s hs).continuousAt.continuousWithinAt
    · exact fun s hs => (hd s (interior_subset hs)).differentiableAt.differentiableWithinAt
    · intro s hs
      rw [(hd s (interior_subset hs)).deriv]
      exact hn s (hi ▸ hs)
  have neg (s : ℝ) (hs : s ∈ Icc l r) : f s < 0 :=
    lt_of_le_of_lt (mono (left_mem_Icc.mpr lr) hs hs.1) (by linarith)
  have dn (s : ℝ) (hs : s ∈ Icc l r) :
      HasDerivAt (fun t => 2 * (f t)⁻¹ - t) (2 * (-d s / f s ^ 2) - 1) s :=
    (((hd s hs).inv (neg s hs).ne).const_mul 2).sub (hasDerivAt_id s)
  have mon : MonotoneOn (fun t => 2 * (f t)⁻¹ - t) (Icc l r) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc l r)
    · exact fun s hs => (dn s hs).continuousAt.continuousWithinAt
    · exact fun s hs => (dn s (interior_subset hs)).differentiableAt.differentiableWithinAt
    · intro s hs
      have h := interior_subset hs
      rw [(dn s h).deriv]
      have hp := sq_pos_of_ne_zero (neg s h).ne
      rw [sub_nonneg, ← mul_div_assoc, le_div_iff₀ hp]
      linarith only [he s (hi ▸ hs) (neg s h)]
  have h := mon (left_mem_Icc.mpr lr) (right_mem_Icc.mpr lr) lr
  have hl := neg l (left_mem_Icc.mpr lr)
  have hr := neg r (right_mem_Icc.mpr lr)
  have lo : -(2/b) ≤ 2 * (f l)⁻¹ := by
    rw [← div_eq_mul_inv, le_div_iff_of_neg hl]
    field_simp
    linarith
  have cmp : r-l - 2/b ≤ 2 / f r := by
    rw [div_eq_mul_inv (2:ℝ) (f r)]
    linarith only [lo,h]
  have gap : (r-l)*b < 2 := by
    apply (lt_div_iff₀ hb).mp
    linarith only [cmp, div_neg_of_pos_of_neg (by norm_num : (0:ℝ) < 2) hr]
  refine ⟨gap, ?_⟩
  rw [le_div_iff_of_neg hr] at cmp
  rw [le_neg, div_le_iff₀ (by linarith : 0 < 2-(r-l)*b)]
  field_simp at cmp
  linarith only [cmp]


theorem delayed_budget {θ D q : ℝ → ℝ} {b a T : ℝ}
    (hb : 0 < b) (ha : 0 ≤ a) (ht : a < T)
    (h0 : θ 0 ≤ -b) (hc : Continuous q)
    (hd : ∀ s ∈ Icc 0 T, HasDerivAt θ (D s) s)
    (he : ∀ s ∈ Ico 0 a, D s ≤ -(θ s)^2 / 2)
    (hq : ∀ s ∈ Icc a T, 0 ≤ q s ∧ D s ≤ q s - (θ s)^2 / 2) :
    a * b < 2 ∧ θ a ≤ -(2 * b / (2 - a * b)) ∧
      2 * b / (2 - a * b) < (∫ s in a..T, q s) + 2 / (T - a) := by
  have hr := collapse ha hb h0 (d := D)
    (fun s hs => hd s ⟨hs.1, hs.2.trans ht.le⟩)
    (fun s hs => (he s ⟨hs.1.le,hs.2⟩).trans (by nlinarith [sq_nonneg (θ s)]))
    (fun s hs _ => he s ⟨hs.1.le,hs.2⟩)
  rw [sub_zero] at hr
  refine ⟨hr.1,hr.2,?_⟩
  let w := fun t => θ t + ∫ s in t..T, q s
  let m := 2 * b / (2 - a * b) - ∫ s in a..T, q s
  have wd (s : ℝ) (hs : s ∈ Icc a T) : HasDerivAt w (D s + -q s) s :=
    (hd s ⟨ha.trans hs.1, hs.2⟩).add (intervalIntegral.integral_hasDerivAt_left
      (hc.intervalIntegrable s T) (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt)
  have len := sub_pos.mpr ht
  by_contra! bad
  have hm : 2 / (T-a) ≤ m := by unfold m; linarith only [bad]
  have hmpos := lt_of_lt_of_le (by positivity : 0 < 2 / (T-a)) hm
  have hinit : w a ≤ -m := by unfold w m; linarith only [hr.2]
  have dn (s : ℝ) (hs : s ∈ Ioo a T) : D s + -q s ≤ -(θ s)^2 / 2 := by
    linarith only [(hq s ⟨hs.1.le,hs.2.le⟩).2]
  have mono (s : ℝ) (hs : s ∈ Ioo a T) : D s + -q s ≤ 0 := by
    linarith only [dn s hs, sq_nonneg (θ s)]
  have cmp (s : ℝ) (hs : s ∈ Ioo a T) (hw : w s < 0) : D s + -q s ≤ -(w s)^2 / 2 := by
    have hi : 0 ≤ ∫ t in s..T, q t := intervalIntegral.integral_nonneg hs.2.le
      (fun t h => (hq t ⟨hs.1.le.trans h.1,h.2⟩).1)
    have le : θ s ≤ w s := le_add_of_nonneg_right hi
    nlinarith only [dn s hs, mul_nonneg (sub_nonneg.mpr le) (show 0 ≤ -w s - θ s by linarith)]
  have lim := (collapse ht.le hmpos hinit wd mono cmp).1
  linarith only [lim,(div_le_iff₀ len).mp hm]

end Rescue31
