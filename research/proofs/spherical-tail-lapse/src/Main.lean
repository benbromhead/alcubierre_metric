import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic

open Set

namespace Lapse27

structure Scale (M h c K ε a b : ℝ) : Prop where
  mass : 0 < M
  box : 0 < h
  anomaly : 0 ≤ c
  density : 0 < K
  radius : 0 < a
  interval : a < b
  enclosed : 3 * M ≤ 2 * K * a ^ 3
  cutoff : M ^ 2 < 8 * h * ε / 3
  epsilon : 0 < ε
  curvature : ε ≤ 1 / 16
  densityBox : h * K ≤ 1 / 16
  densityAnomaly : c * K ≤ 1 / 16

structure Tail (M c K ε a b : ℝ) (N v B σ V : ℝ → ℝ) : Prop where
  anchor : a * (v a) ^ 2 = a - 2 * M
  matched : N b = v b
  vacuum : σ b = 0
  bounds : ∀ r ∈ Icc a b, 0 < N r ∧ 0 < v r ∧ v r ≤ 1 ∧
    1 - 4 * c * K / 3 ≤ B r ∧ |σ r| ≤ ε / 2 ∧
    0 ≤ V r ∧ a ^ 3 * V r ≤ 16 * c * M
  slopes : ∀ r ∈ Icc a b, ∃ n' v' b' s' w' : ℝ,
    HasDerivAt N n' r ∧ HasDerivAt v v' r ∧ HasDerivAt B b' r ∧
    HasDerivAt σ s' r ∧ HasDerivAt V w' r ∧ 0 ≤ v' ∧
    B r * n' - N r * s' ≤ v' ∧ |b'| ≤ -w'

private lemma barrier_slope {B σ b' s' w' : ℝ} (hb : 11/12 ≤ B)
    (hs : |σ| ≤ 1/32) (hw : |b'| ≤ -w') :
    -((s' * B - σ * b') / B ^ 2) + 9/242 * w' ≤ -(s' / B) := by
  have bp : 0 < B := by linarith
  have coeff : |σ| ≤ 9/242 * B ^ 2 := by
    linarith only [hs, pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 11/12) hb 2]
  have err : σ * b' / B ^ 2 ≤ 9/242 * |b'| := by
    apply (div_le_iff₀ (pow_pos bp 2)).2
    calc
      _ ≤ |σ * b'| := le_abs_self _
      _ = |σ| * |b'| := abs_mul _ _
      _ ≤ 9/242 * B ^ 2 * |b'| := mul_le_mul_of_nonneg_right coeff (abs_nonneg _)
      _ = _ := by ring
  have split : -((s' * B - σ * b') / B ^ 2) = σ * b' / B ^ 2 - s' / B := by
    field_simp
    ring
  rw [split]
  linarith only [err, hw]

theorem tail_lapse_lower_bound (M h c K ε a b : ℝ) (N v B σ V : ℝ → ℝ)
    (scale : Scale M h c K ε a b) (tail : Tail M c K ε a b N v B σ V) :
    2 / 3 < N a := by
  have ha : a ∈ Icc a b := left_mem_Icc.mpr scale.interval.le
  have hb : b ∈ Icc a b := right_mem_Icc.mpr scale.interval.le
  have ac : 0 < a ^ 3 := pow_pos scale.radius 3
  have small : M ^ 2 * K < 1 / 96 := by
    linarith only [mul_lt_mul_of_pos_right scale.cutoff scale.density,
      mul_le_mul_of_nonneg_right scale.densityBox scale.epsilon.le, scale.curvature]
  have far : 5 * M < a := by
    by_contra! hle
    linarith only [pow_le_pow_left₀ scale.radius.le hle 3, ac,
      mul_le_mul_of_nonneg_right scale.enclosed (sq_nonneg M), mul_lt_mul_of_pos_right small ac]
  have start : 3 / 4 < v a := by
    by_contra! hle
    have sq := pow_le_pow_left₀ (tail.bounds a ha).2.1.le hle 2
    linarith only [mul_le_mul_of_nonneg_left sq scale.radius.le, tail.anchor, far, scale.radius]
  let φ := fun r => -(σ r / B r) + 9/242 * V r - 57/968
  let g := fun r => Real.exp (φ r) * N r - 12/11 * v r
  have control : ∀ r ∈ Icc a b, 11/12 ≤ B r ∧ |σ r| ≤ 1/32 ∧ Real.exp (φ r) ≤ 1 := by
    intro r hr
    obtain ⟨_, _, _, hB, hs, _, hV⟩ := tail.bounds r hr
    have lo : 11/12 ≤ B r := by linarith only [hB, scale.densityAnomaly]
    have amp : |σ r| ≤ 1/32 := by linarith only [hs, scale.curvature]
    have variation : V r ≤ 2/3 := by
      apply le_of_mul_le_mul_left _ ac
      linarith only [hV, mul_le_mul_of_nonneg_left scale.enclosed scale.anomaly,
        mul_le_mul_of_nonneg_right scale.densityAnomaly ac.le]
    have ratio : -(σ r / B r) ≤ 3/88 := by
      rw [← neg_div]
      apply (div_le_iff₀ (by linarith only [lo] : 0 < B r)).2
      linarith only [lo, (abs_le.mp amp).1]
    refine ⟨lo, amp, Real.exp_le_one_iff.mpr ?_⟩
    dsimp [φ]
    linarith only [ratio, variation]
  have slopes : ∀ r ∈ Icc a b, ∃ d, HasDerivAt g d r ∧ d ≤ 0 := by
    intro r hr
    obtain ⟨n', v', b', s', w', dn, dv, db, ds, dw, hv, flux, var⟩ := tail.slopes r hr
    obtain ⟨lo, amp, eh⟩ := control r hr
    have bp : 0 < B r := by linarith only [lo]
    obtain ⟨z, dz, hz⟩ : ∃ z, HasDerivAt φ z r ∧ z ≤ -(s' / B r) := by
      refine ⟨_, (((ds.div db bp.ne').neg.add (dw.const_mul (9/242))).sub_const (57/968)), ?_⟩
      exact barrier_slope lo amp var
    have step : z * N r + n' ≤ 12/11 * v' := by
      calc
        _ ≤ -(s' / B r) * N r + n' := by
          linarith only [mul_le_mul_of_nonneg_right hz (tail.bounds r hr).1.le]
        _ = (B r * n' - N r * s') / B r := by field_simp; ring
        _ ≤ v' / B r := div_le_div_of_nonneg_right flux bp.le
        _ ≤ 12/11 * v' := by
          apply (div_le_iff₀ bp).2
          linarith only [mul_le_mul_of_nonneg_left lo hv]
    refine ⟨_, (dz.exp.mul dn).sub (dv.const_mul (12/11)), ?_⟩
    apply sub_nonpos.mpr
    calc
      _ = Real.exp (φ r) * (z * N r + n') := by ring
      _ ≤ Real.exp (φ r) * (12/11 * v') := mul_le_mul_of_nonneg_left step (Real.exp_pos _).le
      _ ≤ 12/11 * v' := mul_le_of_le_one_left (by positivity) eh
  have mono : AntitoneOn g (Icc a b) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc a b)
    · intro r hr
      exact (slopes r hr).choose_spec.1.continuousAt.continuousWithinAt
    · intro r hr
      exact (slopes r (interior_subset hr)).choose_spec.1.differentiableAt.differentiableWithinAt
    · intro r hr
      obtain ⟨d, hd, hle⟩ := slopes r (interior_subset hr)
      exact hd.deriv.trans_le hle
  have init : g a ≤ N a - 12/11 * v a := by
    dsimp [g]
    linarith only [mul_le_of_le_one_left (tail.bounds a ha).1.le (control a ha).2.2]
  have fin : 1 - 57/968 - 12/11 ≤ g b := by
    obtain ⟨_, vb, vb1, _, _, vb0, _⟩ := tail.bounds b hb
    have z : -(57/968) ≤ φ b := by
      simp only [φ, tail.vacuum, zero_div, neg_zero, zero_add]
      linarith only [vb0]
    have ez : 1 - 57/968 ≤ Real.exp (φ b) := by linarith only [Real.add_one_le_exp (φ b), z]
    dsimp [g]
    rw [tail.matched]
    linarith only [mul_le_mul_of_nonneg_right ez vb.le, vb1]
  linarith only [init, mono ha hb scale.interval.le, fin, start]

end Lapse27
