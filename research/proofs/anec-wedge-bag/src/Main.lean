import Mathlib
import Lemmas.BagK1
import Lemmas.BagC1
import Lemmas.BagWb

open Real MeasureTheory
open scoped ContDiff

noncomputable section
namespace MasterConjecture

/-! ## Root: the bag witness from K1 (`BagKernel`) and C1 (`BagProfile`) -/

lemma iterD_two (f : ℝ → ℝ) : iteratedDeriv 2 f = deriv (deriv f) := by
  rw [iteratedDeriv_succ, iteratedDeriv_one]

lemma iterD_three (f : ℝ → ℝ) : iteratedDeriv 3 f = deriv (deriv (deriv f)) := by
  rw [iteratedDeriv_succ, iterD_two]

lemma Sk_lt_one {z : ℝ} (h1 : 3 / 2 < z) (h2 : z < 43 / 2) :
    BagKernel.Sk z < Real.exp (-(2 * (z - 3 / 2))) := by
  rw [(BagKernel.Sk_jets h2).1]
  unfold BagKernel.Eloc BagKernel.tt
  apply Real.exp_lt_exp.mpr
  have ht : 0 < 43 / 2 - z := by linarith
  have : 1 / 20 < (43 / 2 - z)⁻¹ := by
    rw [← one_div, one_div_lt_one_div (by norm_num) ht]; linarith
  linarith

lemma gBk_le {z : ℝ} (hz : z ≤ 43 / 2) (hz0 : 0 ≤ z) : BagKernel.gB z ≤ (43 / 2) ^ 2 := by
  unfold BagKernel.gB BagKernel.cstep
  have h1 := Real.smoothTransition.le_one (z - 2)
  have h0 := Real.smoothTransition.nonneg (z - 2)
  have : z ^ 2 ≤ (43 / 2) ^ 2 := by nlinarith
  nlinarith

lemma Fbag_lt_one {ε z : ℝ} (hε : 0 ≤ ε) (hε' : ε ≤ 1 / 50000) (h1 : 3 / 2 < z) (h2 : z < 43 / 2) :
    BagKernel.Fbag ε z < 1 := by
  unfold BagKernel.Fbag
  have hS := Sk_lt_one h1 h2
  rcases lt_or_ge z 2 with h | h
  · rw [(BagKernel.gB_jets_lo h).1, mul_zero, add_zero]
    have : Real.exp (-(2 * (z - 3 / 2))) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
    linarith
  · have he : Real.exp (-(2 * (z - 3 / 2))) ≤ Real.exp (-1) := Real.exp_le_exp.mpr (by linarith)
    have hE : Real.exp (-1) < 1 / 2 := by
      rw [Real.exp_neg]; have := Real.exp_one_gt_d9
      rw [inv_lt_comm₀ (Real.exp_pos 1) (by norm_num)]; linarith
    have hg := gBk_le h2.le (by linarith)
    have : ε * BagKernel.gB z ≤ 1 / 50000 * (43 / 2) ^ 2 := by
      have := BagKernel.gB_nonneg z
      calc ε * BagKernel.gB z ≤ 1 / 50000 * BagKernel.gB z := by nlinarith
        _ ≤ _ := by nlinarith
    norm_num at this
    linarith

lemma phiN_eq (r z a b c d : ℝ) : BagKernel.PhiN r z a b c d = PhiN r z a b c d := rfl
lemma phiE_eq (r z a b c d : ℝ) : BagKernel.PhiE r z a b c d = PhiE r z a b c d := rfl
lemma phiY_eq (z a b : ℝ) : BagKernel.PhiY z a b = PhiY z a b := rfl

/-- **WEC wedge, `A_complete` column (bag witness).** For every `α < 0` and `β ≥ -α` the
weak-energy anomaly law `T_anomW α β` violates the Master Conjecture under null-geodesic
completeness admissibility: `MC[T_anomW α β, A_complete]` is false. -/
theorem wedge_bag_acomplete :
    ∀ α β : ℝ, α < 0 → -α ≤ β → ¬ MC (T_anomW α β) A_complete := by
  intro α β hα hβ
  obtain ⟨⟨ε₀, hε0, hε0s, hK⟩, hF, -⟩ := BagKernel.bag_kernel
  set r := β / -α with hr
  have hr1 : 1 ≤ r := by rw [hr, le_div_iff₀ (by linarith)]; linarith
  set ε := min ε₀ (1 / (8 * r)) with hεd
  have hεp : 0 < ε := lt_min hε0 (by positivity)
  have hεle : ε ≤ ε₀ := min_le_left _ _
  have hεr : ε * r ≤ 1 / 8 := by
    have : ε ≤ 1 / (8 * r) := min_le_right _ _
    rw [le_div_iff₀ (by positivity)] at this; linarith
  set Fe := BagKernel.Fbag ε
  set F0 := BagKernel.Fbag 0
  have hagree : ∀ z, z < 3 / 2 + 1 / 2 → Fe z = F0 z := fun z hz => by
    simp only [Fe, F0, BagKernel.Fbag]
    rw [(BagKernel.gB_jets_lo (by linarith)).1]; ring
  have hD : deriv Fe (3 / 2) < 0 := by
    simp only [Fe]
    rw [(BagKernel.Fbag_jets ε).1]
    simp only
    rw [(BagKernel.Sk_jets (by norm_num)).2.1, (BagKernel.gB_jets_lo (by norm_num)).2.1, mul_zero,
      add_zero]
    have hE : 0 < BagKernel.Eloc (3 / 2) := Real.exp_pos _
    have he : BagKernel.e1 (3 / 2) < 0 := by
      unfold BagKernel.e1 BagKernel.tt
      have : 0 < ((43 / 2 - 3 / 2 : ℝ) ^ 2)⁻¹ := by positivity
      linarith
    exact mul_neg_of_pos_of_neg hE he
  obtain ⟨Z, V, ζ1, ζt, ζ2, h1, h1t, ht2, hZc, hVc, hZp, hcap, hz0, hZt, hZ, hodeE, hode0, hflat,
      hZ1, hodeC⟩ :=
    BagProfile.bag_profile (ε := ε) (z0 := 3 / 2) (Z1 := 43 / 2) (d := 1 / 2) (Fe := Fe) (F0 := F0)
      hεp (by norm_num) (by norm_num) (by norm_num)
      (by nlinarith) (BagKernel.Fbag_contDiff ε) (BagKernel.Fbag_contDiff 0) (hF ε).2.1 hD hagree
      (fun z h1 h2 => Fbag_lt_one hεp.le (by linarith) h1 h2)
      (fun z h1 => by
        rcases lt_or_ge z (43 / 2) with h2 | h2
        · exact Fbag_lt_one le_rfl (by norm_num) h1 h2
        · simp only [F0]; rw [(hF 0).2.2.1 z h2]; norm_num)
      (hF ε).2.2.1
      (fun z h => by simp only [F0]; rw [(hF 0).2.2.1 z h]; ring)
  have kconv : ∀ e : ℝ, 0 ≤ e → e ≤ ε₀ → e * r ≤ 1 / 8 → ∀ z, 3 / 2 ≤ z →
      0 ≤ PhiN r z (BagKernel.Fbag e z) (iteratedDeriv 1 (BagKernel.Fbag e) z)
        (iteratedDeriv 2 (BagKernel.Fbag e) z) (iteratedDeriv 3 (BagKernel.Fbag e) z) ∧
      0 ≤ PhiE r z (BagKernel.Fbag e z) (iteratedDeriv 1 (BagKernel.Fbag e) z)
        (iteratedDeriv 2 (BagKernel.Fbag e) z) (iteratedDeriv 3 (BagKernel.Fbag e) z) ∧
      0 ≤ PhiY z (BagKernel.Fbag e z) (iteratedDeriv 1 (BagKernel.Fbag e) z) := by
    intro e he0 he1 her z hz
    obtain ⟨a, b, c, -⟩ := hK e r z he0 he1 hr1 her hz
    simp only [iteratedDeriv_one, iterD_two, iterD_three, ← phiN_eq, ← phiE_eq, ← phiY_eq]
    exact ⟨a, b, c⟩
  have D : BagData r ε :=
    { Z := Z, V := V, Fe := Fe, F0 := F0, ζ1 := ζ1, ζt := ζt, ζ2 := ζ2,
      hε := hεp, hεr := by linarith, h1 := h1, h1t := h1t, ht2 := ht2, hZc := hZc, hVc := hVc,
      hFe := BagKernel.Fbag_contDiff ε, hF0 := BagKernel.Fbag_contDiff 0, hZp := hZp,
      hcap := hcap, hz0 := hz0, hZt := hZt, hZ := hZ,
      hodeE := fun ζ a b => by rw [iteratedDeriv_one]; exact hodeE ζ a b,
      hode0 := fun ζ a => by rw [iteratedDeriv_one]; exact hode0 ζ a,
      hflat := hflat, hZ1 := hZ1,
      hodeC := fun ζ a b => by rw [iteratedDeriv_one]; exact hodeC ζ a b,
      hagree := fun z hz => hagree z (by linarith),
      kE := kconv ε hεp.le hεle hεr,
      k0 := kconv 0 le_rfl hε0.le (by simp),
      kT := by
        have := (hK ε r (3 / 2) hεp.le hεle hr1 hεr le_rfl).2.2.2 (by norm_num)
        rw [iteratedDeriv_one, ← phiY_eq]; exact this }
  exact D.not_MC hα hr

end MasterConjecture
