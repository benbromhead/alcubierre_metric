import Lemmas.RicciEntries
open Axial

set_option maxHeartbeats 800000 in
theorem Axial.axis_contractions {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) (t z : ℝ) :
    (quad (metric B X) (axis t z) (normal B X (axis t z)) = -1 ∧
      quad (einstein B X) (axis t z) (normal B X (axis t z)) = 0) ∧
    ∀ w : ℝ, quad (metric B X) (axis t z) (tangent B X t z w) = 0 ∧
      quad (curvature B X) (axis t z) (tangent B X t z w) = 4 * w^2 * bs B t ((z-X t)^2) := by
  obtain ⟨L, r00, r01, r10, r11, r22, r33⟩ := ricci_entries h t z
  have hs : speed B X t z = 1 + shift B X (axis t z) := by simp [speed, shift, axis]
  refine ⟨⟨?_, ?_⟩, fun w => ⟨?_, ?_⟩⟩
  · simp [metric_square, normal]
  · simp [quad, normal, einstein, metric, inverse, Fin.sum_univ_succ, r00, r01, r10, r11, r22, r33]
    ring
  · simp [metric_square, tangent, hs]
    ring
  · simp [quad, tangent, Fin.sum_univ_succ, hs, r00, r01, r10, r11]
    ring
