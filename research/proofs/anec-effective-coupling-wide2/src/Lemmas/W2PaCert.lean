import Mathlib
import Lemmas.W2PaC10

open Real MeasureTheory
open scoped ContDiff
open Filter
open scoped Topology

noncomputable section
namespace MasterConjecture

namespace Pa

lemma pN1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pN x (-1641 / 50000) (11487 / 50000) := by
  rcases le_total x (1 / 2) with hs0 | hs0
  · rw [certN1_0 x]
    have ha : 0 ≤ x - 0 := by linarith
    have hb : 0 ≤ (1 / 2) - x := by linarith
    generalize x - 0 = a at *
    generalize (1 / 2) - x = b at *
    positivity
  rcases le_total x (3 / 4) with hs1 | hs1
  · rw [certN1_1 x]
    have ha : 0 ≤ x - (1 / 2) := by linarith
    have hb : 0 ≤ (3 / 4) - x := by linarith
    generalize x - (1 / 2) = a at *
    generalize (3 / 4) - x = b at *
    positivity
  rcases le_total x (7 / 8) with hs2 | hs2
  · rw [certN1_2 x]
    have ha : 0 ≤ x - (3 / 4) := by linarith
    have hb : 0 ≤ (7 / 8) - x := by linarith
    generalize x - (3 / 4) = a at *
    generalize (7 / 8) - x = b at *
    positivity
  rw [certN1_3 x]
  have ha : 0 ≤ x - (7 / 8) := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - (7 / 8) = a at *
  generalize 1 - x = b at *
  positivity

lemma pF1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pF x (-1641 / 50000) (11487 / 50000) - (21586311 / 1000) := by
  rw [certF1_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma pF1_pos (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 < pF x (-1641 / 50000) (11487 / 50000) := by
  have := pF1_cert x h0 h1
  linarith

lemma pR1_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pR x (-1641 / 50000) (11487 / 50000) := by
  rw [certR1_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma pN2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pN x (-2609 / 100000) (44353 / 200000) := by
  rcases le_total x (1 / 2) with hs0 | hs0
  · rw [certN2_0 x]
    have ha : 0 ≤ x - 0 := by linarith
    have hb : 0 ≤ (1 / 2) - x := by linarith
    generalize x - 0 = a at *
    generalize (1 / 2) - x = b at *
    positivity
  rw [certN2_1 x]
  have ha : 0 ≤ x - (1 / 2) := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - (1 / 2) = a at *
  generalize 1 - x = b at *
  positivity

lemma pF2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pF x (-2609 / 100000) (44353 / 200000) - (8165241 / 500) := by
  rw [certF2_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma pF2_pos (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 < pF x (-2609 / 100000) (44353 / 200000) := by
  have := pF2_cert x h0 h1
  linarith

lemma pR2_cert (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) : 0 ≤ pR x (-2609 / 100000) (44353 / 200000) := by
  rw [certR2_0 x]
  have ha : 0 ≤ x - 0 := by linarith
  have hb : 0 ≤ 1 - x := by linarith
  generalize x - 0 = a at *
  generalize 1 - x = b at *
  positivity

lemma interp {p : ℝ → ℝ → ℝ → ℝ} (hp : ∀ x A B, p x A B = p x 0 0 + A * (p x 1 0 - p x 0 0)
      + B * (p x 0 1 - p x 0 0)) (x A : ℝ) :
    p x A ((-1595 / 1346) * A + (12844107 / 67300000)) = (((-2609 / 100000) - A) * (100000 / 673)) * p x (-1641 / 50000) (11487 / 50000)
      + (1 - (((-2609 / 100000) - A) * (100000 / 673))) * p x (-2609 / 100000) (44353 / 200000) := by
  rw [hp x A, hp x (-1641 / 50000), hp x (-2609 / 100000)]
  ring

lemma pN_affine (x A B : ℝ) : pN x A B = pN x 0 0 + A * (pN x 1 0 - pN x 0 0)
    + B * (pN x 0 1 - pN x 0 0) := by
  simp only [pN]; ring

lemma pF_affine (x A B : ℝ) : pF x A B = pF x 0 0 + A * (pF x 1 0 - pF x 0 0)
    + B * (pF x 0 1 - pF x 0 0) := by
  simp only [pF]; ring

lemma pR_affine (x A B : ℝ) : pR x A B = pR x 0 0 + A * (pR x 1 0 - pR x 0 0)
    + B * (pR x 0 1 - pR x 0 0) := by
  simp only [pR]; ring

section
variable {x A : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) (hA1 : (-1641 / 50000) ≤ A) (hA2 : A ≤ (-2609 / 100000))
include h0 h1 hA1 hA2

lemma pN_nonneg : 0 ≤ pN x A ((-1595 / 1346) * A + (12844107 / 67300000)) := by
  rw [interp pN_affine]
  have hm0 : 0 ≤ (((-2609 / 100000) - A) * (100000 / 673)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-2609 / 100000) - A) * (100000 / 673)) := by nlinarith
  have := pN1_cert x h0 h1
  have := pN2_cert x h0 h1
  positivity

lemma pR_nonneg : 0 ≤ pR x A ((-1595 / 1346) * A + (12844107 / 67300000)) := by
  rw [interp pR_affine]
  have hm0 : 0 ≤ (((-2609 / 100000) - A) * (100000 / 673)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-2609 / 100000) - A) * (100000 / 673)) := by nlinarith
  have := pR1_cert x h0 h1
  have := pR2_cert x h0 h1
  positivity

lemma pF_pos : 0 < pF x A ((-1595 / 1346) * A + (12844107 / 67300000)) := by
  rw [interp pF_affine]
  have hm0 : 0 ≤ (((-2609 / 100000) - A) * (100000 / 673)) := by nlinarith
  have hm1 : 0 ≤ 1 - (((-2609 / 100000) - A) * (100000 / 673)) := by nlinarith
  have e1 := pF1_pos x h0 h1
  have e2 := pF2_pos x h0 h1
  rcases hm0.lt_or_eq with h | h
  · have := mul_pos h e1
    have := mul_nonneg hm1 e2.le
    linarith
  · rw [← h]
    simp only [zero_mul, sub_zero, one_mul, zero_add]
    exact e2

end


end Pa

end MasterConjecture
