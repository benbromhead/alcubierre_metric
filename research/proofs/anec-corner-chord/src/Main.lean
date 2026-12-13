import Mathlib

/-!
# anec-corner-chord (task #655, corner {α = 0, β < 0}, NEC law): null-chord lemma

corner3.md §8. Along a null segment, w := u − u_A has w″ = Hess u(k,k) (u_A is affine on null lines);
in a classical region w″ ≥ 0, in a hyperbolic one w″ ≤ 0. At a point of the AdS_L set with factor u_A,
w = w′ = 0. Clause (1): a chord starting there and ending at a point with u = u_A carries u ≡ u_A.
Clause (2) (shadow bound): along a classical null ray from such a point, w ≥ 0, i.e. u ≥ u_A.
(Hyperbolic: apply to −w.)
-/

namespace Corner3C

/-- Chord and shadow lemma on [0, 1]. -/
theorem chord (w w' w'' : ℝ → ℝ)
    (hw : ∀ x, HasDerivAt w (w' x) x) (hw' : ∀ x, HasDerivAt w' (w'' x) x)
    (hconv : ∀ x, 0 < x → x < 1 → 0 ≤ w'' x) (h0 : w 0 = 0) (h0' : w' 0 = 0) :
    (∀ s, 0 ≤ s → s ≤ 1 → 0 ≤ w s) ∧ (w 1 = 0 → ∀ s, 0 ≤ s → s ≤ 1 → w s = 0) := by
  have mono : ∀ a b, 0 ≤ a → a ≤ b → b ≤ 1 → w' a ≤ w' b := by
    intro a b ha hab hb
    rcases eq_or_lt_of_le hab with h | h
    · rw [h]
    obtain ⟨c, hc, hceq⟩ := exists_hasDerivAt_eq_slope w' w'' h
      (fun z _ => (hw' z).continuousAt.continuousWithinAt) (fun z _ => hw' z)
    have hc0 : 0 ≤ w'' c := hconv c (by linarith [hc.1]) (by linarith [hc.2])
    rw [hceq] at hc0
    have hba : 0 < b - a := by linarith
    have := (div_nonneg_iff.mp hc0)
    rcases this with ⟨h1, _⟩ | ⟨_, h2⟩
    · linarith
    · linarith
  have dpos : ∀ x, 0 ≤ x → x ≤ 1 → 0 ≤ w' x := fun x hx hx1 => by
    have := mono 0 x le_rfl hx hx1; rwa [h0'] at this
  have incr : ∀ a b, 0 ≤ a → a ≤ b → b ≤ 1 → w a ≤ w b := by
    intro a b ha hab hb
    rcases eq_or_lt_of_le hab with h | h
    · rw [h]
    obtain ⟨c, hc, hceq⟩ := exists_hasDerivAt_eq_slope w w' h
      (fun z _ => (hw z).continuousAt.continuousWithinAt) (fun z _ => hw z)
    have hc0 : 0 ≤ w' c := dpos c (by linarith [hc.1]) (by linarith [hc.2])
    rw [hceq] at hc0
    have hba : 0 < b - a := by linarith
    rcases div_nonneg_iff.mp hc0 with ⟨h1, _⟩ | ⟨_, h2⟩
    · linarith
    · linarith
  refine ⟨fun s hs hs1 => ?_, fun h1 s hs hs1 => ?_⟩
  · have := incr 0 s le_rfl hs hs1; rwa [h0] at this
  · have a := incr 0 s le_rfl hs hs1
    have b := incr s 1 hs hs1 le_rfl
    rw [h0] at a; rw [h1] at b
    linarith

end Corner3C
