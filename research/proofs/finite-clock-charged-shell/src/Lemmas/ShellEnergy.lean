import Lemmas.DirectionalJet
import Lemmas.ShellRegional
open Set Filter MeasureTheory FiniteMatterClock
open scoped BigOperators Interval ContDiff Topology
noncomputable section
set_option maxHeartbeats 1200000 in
theorem shellEnergy (x v : X) (hv : dotG starU x v v ≤ 0) : 0 ≤ ∑ a, ∑ b, stress starU starDensity x a b * v a * v b := by
  let U := starU (rad x)
  let e (i : I) := D i (fun y => 1 / starU (rad y)) x
  have hU : 0 < U := lt_of_lt_of_le zero_lt_one (shellProfile.2.1 _)
  have hρ := shellRegional.2.2.1 (rad x) (Real.sqrt_nonneg _)
  have hF (a b : I) : F starU x a b = (if b = 0 then e a else 0) - (if a = 0 then e b else 0) := by
    by_cases ha : a = 0 <;> by_cases hb : b = 0 <;> simp [F,A,ha,hb,e,D]
  let Q := e 1 ^ 2 + e 2 ^ 2 + e 3 ^ 2
  let C := (e 1 * v 2 - e 2 * v 1)^2 + (e 1 * v 3 - e 3 * v 1)^2 + (e 2 * v 3 - e 3 * v 2)^2
  have hform : (∑ a, ∑ b, stress starU starDensity x a b * v a * v b) = starDensity (rad x) * (v 0 / U)^2 + ((-dotG starU x v v) * Q + 2 * U^2 * C) / (8 * Real.pi) := by
    simp [stress,lowerFlow,flow,axis,Fup,dotG,Fin.sum_univ_four,g,gi,hF,← show U = starU (rad x) from rfl,Q,C]
    field_simp [hU.ne',Real.pi_ne_zero]; ring
  rw [hform]; have hQ : 0 ≤ Q := by dsimp [Q]; positivity
  have hC : 0 ≤ C := by dsimp [C]; positivity
  exact add_nonneg (mul_nonneg hρ (sq_nonneg _)) (div_nonneg (add_nonneg (mul_nonneg (neg_nonneg.mpr hv) hQ) (mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg _)) hC)) (by positivity))
end
