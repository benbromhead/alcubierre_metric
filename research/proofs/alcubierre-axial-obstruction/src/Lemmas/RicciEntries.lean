import Lemmas.ConnectionTable
open Axial

private theorem along {f : Scalar} (hf : Differentiable ℝ f) (p : Point) (i : Ix) :
    HasDerivAt (fun r : ℝ => f (p + r • Pi.single i (1 : ℝ))) (coordD i f p) 0 := by
  have line := (((hasDerivAt_id' (0 : ℝ)).smul_const (Pi.single i (1 : ℝ) : Point)).const_add p)
  exact ((hf _).hasFDerivAt.comp_hasDerivAt 0 line).differentiableAt.hasDerivAt

set_option maxHeartbeats 1800000 in
theorem Axial.ricci_entries {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) (t z : ℝ) :
    let b := shift B X (axis t z)
    let c := bs B t ((z-X t)^2)
    let R := curvature B X (axis t z)
    ∃ L : ℝ, R 0 0 = (b^2-1)*L - 4*b*c ∧ R 0 1 = -b*L + 2*c ∧
      R 1 0 = -b*L + 2*c ∧ R 1 1 = L ∧ R 2 2 = 0 ∧ R 3 3 = 0 := by
  obtain ⟨hb, _, hd, hj⟩ := axis_jet h
  obtain ⟨_, h2, h3, h22, h33, hm⟩ := hj t z
  have tab (k i j : Ix) := funext ((connection_table h).1 k i j)
  have a := along (hb.differentiable (by simp)) (axis t z)
  have d (j : Ix) := along ((hd j).differentiable (by simp)) (axis t z)
  have e00 := (((a 0).fun_pow 2).fun_mul (d 1 0)).deriv
  have e10 := (((((a 1).fun_pow 3).fun_sub (a 1)).fun_mul (d 1 1)).fun_sub (d 0 1)).deriv
  have em (i j : Ix) := ((a i).fun_neg.fun_mul (d j i)).deriv
  have en := (((a 1).fun_pow 2).fun_neg.fun_mul (d 1 1)).deriv
  have eh (i j : Ix) := (d j i).deriv
  have ep := ((a 1).fun_mul (d 1 1)).deriv
  have dc (k i j : Ix) : coordD k (conn (metric B X) (inverse B X) k i j) (axis t z) =
      deriv (fun r : ℝ => conn (metric B X) (inverse B X) k i j (axis t z + r • Pi.single k 1)) 0 := rfl
  refine ⟨coordD 0 (coordD 1 (shift B X)) (axis t z) +
    shift B X (axis t z) * coordD 1 (coordD 1 (shift B X)) (axis t z) +
    coordD 1 (shift B X) (axis t z)^2, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals
    rw [(connection_table h).2]
    simp only [dc]
    simp [tab, gammaTable, Fin.sum_univ_succ, -neg_mul, h2, h3, h22, h33, hm, e00, e10, em, en, eh, ep]
  all_goals ring
