import Lemmas.AxisJet
open Axial

noncomputable def Axial.gammaTable (b : ℝ) (d : Point) : Ix → Ix → Point :=
  let g00 : Point := ![b^2*d 1, (b^3-b)*d 1-d 0, -b*d 2, -b*d 3]
  let g01 : Point := ![-b*d 1, -b^2*d 1, d 2/2, d 3/2]
  let g11 : Point := ![d 1, b*d 1, 0, 0]
  let g0 := fun a : Ix => (![ -b*d a/2, -(b^2+1)*d a/2, 0, 0] : Point)
  let g1 := fun a : Ix => (![d a/2, b*d a/2, 0, 0] : Point)
  ![![g00,g01,g0 2,g0 3], ![g01,g11,g1 2,g1 3], ![g0 2,g1 2,0,0], ![g0 3,g1 3,0,0]]

private theorem dneg (i : Ix) (f : Scalar) (p : Point) :
    coordD i (fun q => -f q) p = -coordD i f p := deriv.fun_neg

private theorem dconst (i : Ix) (c : ℝ) (p : Point) :
    coordD i (fun _ => c) p = 0 := by simp [coordD]

set_option maxHeartbeats 2000000 in
private theorem christoffel {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) (k i j : Ix) (p : Point) :
    conn (metric B X) (inverse B X) k i j p =
      gammaTable (shift B X p) (fun r => coordD r (shift B X) p) i j k := by
  have ds (a : Ix) : coordD a (fun x => shift B X x ^ 2 - 1) p =
      2 * shift B X p * coordD a (shift B X) p := by
    have hb := (axis_jet h).1.differentiable (by simp)
    have line := (((hasDerivAt_id' (0 : ℝ)).smul_const (Pi.single a (1 : ℝ) : Point)).const_add p)
    have hd := ((hb _).hasFDerivAt.comp_hasDerivAt 0 line)
    rw [(axis_jet h).2.1]
    simpa [coordD, Function.comp_def] using ((hd.pow 2).sub_const 1).deriv
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [conn, metric, inverse, gammaTable, Fin.sum_univ_succ, ds, dneg, dconst] <;> ring

theorem Axial.connection_table {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) :
    let Γ := conn (metric B X) (inverse B X)
    (∀ k i j p, Γ k i j p = gammaTable (shift B X p) (fun r => coordD r (shift B X) p) i j k) ∧
    ∀ p i j, curvature B X p i j = ∑ k, (coordD k (Γ k i j) p - ∑ l, Γ k i l p * Γ l j k p) := by
  let Γ := conn (metric B X) (inverse B X)
  refine ⟨christoffel h, ?_⟩
  have pairs (i : Ix) : Γ 0 i 0 = (fun p => -Γ 1 i 1 p) ∧
      Γ 2 i 2 = (fun _ => 0) ∧ Γ 3 i 3 = (fun _ => 0) := by
    refine ⟨?_, ?_, ?_⟩ <;> funext p <;> fin_cases i <;> simp [Γ, christoffel h, gammaTable] <;> ring
  have tr (p : Point) (i : Ix) : ∑ k, Γ k i k p = 0 := by
    obtain ⟨ha,hb,hc⟩ := pairs i
    simp [Fin.sum_univ_succ, ha, hb, hc]
  have dtr (p : Point) (i j : Ix) : ∑ k, coordD j (Γ k i k) p = 0 := by
    obtain ⟨ha,hb,hc⟩ := pairs i
    simp [Fin.sum_univ_succ, ha, hb, hc, dneg, dconst]
  intro p i j
  change (∑ k, (coordD k (Γ k i j) p - coordD j (Γ k i k) p +
    ∑ l, (Γ k i j p * Γ l k l p - Γ k i l p * Γ l j k p))) = _
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, tr, dtr,
    mul_zero, Finset.sum_const_zero, sub_zero]
  rw [zero_sub, ← sub_eq_add_neg]
