import Lemmas.Base
import Lemmas.ClockData
import Lemmas.NullIntegral
import Lemmas.RayAchronal
import Lemmas.AxisContractions
import Lemmas.AffinePath
import Lemmas.CrossingEffects

namespace Axial

theorem axial_obstruction {B : Profile} {X : ℝ → ℝ} (h : Pulse B X) :
    (∀ t z : ℝ, ∃ x : ℝ → ℝ, x t = z ∧ Ray B X x) ∧
    (∀ x : ℝ → ℝ, Ray B X x → ∃ w T : ℝ → ℝ, CompleteLine B X x w T) ∧
    (∀ x w T : ℝ → ℝ, CompleteLine B X x w T → Crosses B X x →
      StrictEffect B X x w T ∧ RelativeGain B X x) ∧
    (∀ t z : ℝ, quad (metric B X) (axis t z) (normal B X (axis t z)) = -1 ∧
      quad (einstein B X) (axis t z) (normal B X (axis t z)) = 0) ∧
    (Nonuniform B → ∃ x w T : ℝ → ℝ,
      CompleteLine B X x w T ∧ Crosses B X x ∧ StrictEffect B X x w T ∧ RelativeGain B X x) := by
  have complete : ∀ x, Ray B X x → ∃ w T, CompleteLine B X x w T := by
    intro x hx
    obtain ⟨sx, _, hint, gain⟩ := ray_facts h hx
    obtain ⟨w, T, sw, sT, hp, hn, hb, hw, hc⟩ := clock_data h hx
    have contract : ∀ l, nullRicci B X x w T l =
        4 * (w (T l))^2 * bs B (T l) ((x (T l)-X (T l))^2) :=
      fun l => ((axis_contractions h (T l) (x (T l))).2 (w (T l))).2
    obtain ⟨hnp, hi, he⟩ := null_integral h hx sw hp hb hc contract
    obtain ⟨R, hR, cut⟩ := h.finite
    exact ⟨w, T, hx, ⟨sx, sw, sT⟩, hp, hn, hb, hw, hc, affine_path h hx hw hc,
      fun l => ⟨hp (T l), ((axis_contractions h (T l) (x (T l))).2 (w (T l))).1⟩,
      ray_achronal h hx sx T, contract, hnp, hi, he, hint, R, hR, cut, gain R hR cut⟩
  refine ⟨ray_through h, complete, crossing_effects h complete, fun t z => (axis_contractions h t z).1, ?_⟩
  intro hu
  obtain ⟨t, s, hs, hbs⟩ := (profile_facts h).2.2.2.2 hu
  obtain ⟨x, hxt, hx⟩ := ray_through h t (X t + Real.sqrt s)
  obtain ⟨w, T, line⟩ := complete x hx
  have cross : Crosses B X x := by
    refine ⟨t, ?_⟩
    rw [hxt, add_sub_cancel_left, Real.sq_sqrt hs.le]
    exact hbs
  exact ⟨x, w, T, line, cross, crossing_effects h complete x w T line cross⟩

end Axial
