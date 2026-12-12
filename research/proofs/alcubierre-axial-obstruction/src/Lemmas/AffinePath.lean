import Lemmas.ConnectionTable
open Axial

set_option maxHeartbeats 900000 in
theorem Axial.affine_path {B : Profile} {X x w T : ℝ → ℝ} (h : Pulse B X) (hx : Ray B X x)
    (hw : ∀ t, HasDerivAt w (-bx B X t (x t) * w t) t) (hc : ∀ l, HasDerivAt T (w (T l)) l) :
    Geodesic B X (path x T) (velocity B X x w T) := by
  have hp (l : ℝ) : HasDerivAt (path x T) (velocity B X x w T l) l := by
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · exact hc l
    · exact ((hx (T l)).comp l (hc l)).congr_deriv (mul_comm _ _)
    · exact hasDerivAt_const l (0:ℝ)
    · exact hasDerivAt_const l (0:ℝ)
  refine ⟨hp, ?_⟩
  intro l k
  obtain ⟨hb, he, _, hj⟩ := axis_jet h
  obtain ⟨h1, h2, h3, _⟩ := hj (T l) (x (T l))
  have hs (t z : ℝ) : speed B X t z = 1 + shift B X (axis t z) := by simp [speed, shift, axis]
  have hv : velocity B X x w T l = w (T l) • (Pi.single (0:Ix) (1:ℝ) : Point) +
      (w (T l) * speed B X (T l) (x (T l))) • (Pi.single (1:Ix) (1:ℝ) : Point) := by
    funext i
    fin_cases i <;> simp [velocity, tangent]
  have hd := ((hb.differentiable (by simp) _).hasFDerivAt.comp_hasDerivAt l (hp l)).const_add 1
  rw [hv, map_add, map_smul, map_smul, ← he, ← he, smul_eq_mul, smul_eq_mul] at hd
  have hw' := (hw (T l)).comp l (hc l)
  have tab := (connection_table h).1
  fin_cases k
  · apply hw'.congr_deriv
    simp [velocity, tangent, path, Fin.sum_univ_succ, tab, gammaTable, h1, hs]
    ring
  · simp only [velocity, tangent, hs]
    apply (hw'.fun_mul hd).congr_deriv
    simp [path, Fin.sum_univ_succ, tab, gammaTable, h1, hs]
    ring
  · apply (hasDerivAt_const l (0:ℝ)).congr_deriv
    simp [velocity, tangent, path, Fin.sum_univ_succ, tab, gammaTable, h2]
  · apply (hasDerivAt_const l (0:ℝ)).congr_deriv
    simp [velocity, tangent, path, Fin.sum_univ_succ, tab, gammaTable, h3]
