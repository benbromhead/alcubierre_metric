import Lemmas.ExtContacts
import Lemmas.ExtCrossings
import Lemmas.ExtTailPhase
import Lemmas.ExtBypass
open MetricExteriorBridge Set Filter Topology MeasureTheory
theorem ExtPair {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) (compactK : IsCompact K) (T : ℝ) (posT : 0 < T) (slab : ∀ p ∈ K, -T < p.1 ∧ p.1 < T) {n : Space} (hn : ‖n‖ = 1) {R : ℝ} (hR : ∀ p ∈ K, ‖p.2‖ ≤ R) {a u : ℝ} {c : ℝ → Event} (hr : Route g U n a u c) (hu : u < a) : ∃ x y : Event, x.1 = -T ∧ y.1 = T ∧ ‖x.2‖ ≤ R + 2*T ∧ ‖y.2‖ ≤ R + 2*T ∧ a ≤ phase n x ∧ phase n y ≤ u ∧ J g U x y := by

  obtain ⟨l, hl⟩ := eventually_atBot.mp (hr.2.1.eventually (eventually_le_atBot (-T)))
  obtain ⟨r, hr'⟩ := eventually_atTop.mp (hr.2.2.2.2.1.eventually (eventually_ge_atTop T))
  let s := min l 0
  let t := max r 0
  have st : s ≤ t := (min_le_right l 0).trans (le_max_right r 0)
  have before (v : ℝ) (hv : v ≤ s) : (c v).1 ≤ -T := hl v (hv.trans (min_le_left ..))
  have after (v : ℝ) (hv : t ≤ v) : T ≤ (c v).1 := hr' v ((le_max_left ..).trans hv)
  obtain ⟨b,hb,e,he,fb,fe,lb,re,_,seg,_⟩ := ExtCrossings K met flat T posT slab c s t (hr.1 s t st) (before s le_rfl) (after t le_rfl)
  have left (v : ℝ) (hv : v ≤ b) : c v ∉ K := by
    rcases le_total v s with h|h
    · exact fun hk => (not_lt.mpr (before v h)) (slab _ hk).1
    · exact lb v ⟨h,hv⟩
  have right (v : ℝ) (hv : e ≤ v) : c v ∉ K := by
    rcases le_total t v with h|h
    · exact fun hk => (not_lt.mpr (after v h)) (slab _ hk).2
    · exact re v ⟨hv,h⟩
  have low := (ExtTailPhase K met flat hn hr b).1 left
  have high := (ExtTailPhase K met flat hn hr e).2 right
  rcases ExtContacts K met flat compactK c b e seg (left _ le_rfl) (right _ le_rfl) with no | hit
  · have allout (v : ℝ) : c v ∉ K := by
      rcases le_total v b with h|h
      · exact left _ h
      rcases le_total e v with h'|h'
      · exact right _ h'
      exact no.1 v ⟨h,h'⟩
    have p := ExtTailPhase K met flat hn hr b
    exact (hu.not_ge ((p.1 (fun z _ => allout z)).trans (p.2 (fun z _ => allout z)))).elim
  · obtain ⟨k,_,m,_,_,_,hk,hm,_,_,xk,my⟩ := hit
    unfold Mink at xk my
    refine ⟨c b, c e, fb, fe, ?_, ?_, low, high, c, b, e, seg, rfl, rfl⟩
    · have bound : ‖(c b).2‖ ≤ ‖(c k).2‖ + ‖(c k).2 - (c b).2‖ := by
        calc ‖(c b).2‖ = ‖(c k).2 - ((c k).2 - (c b).2)‖ := by abel_nf
             _ ≤ _ := norm_sub_le _ _
      linarith [(slab _ hk).2, hR _ hk]
    · have bound : ‖(c e).2‖ ≤ ‖(c e).2 - (c m).2‖ + ‖(c m).2‖ := by
        calc ‖(c e).2‖ = ‖(c e).2 - (c m).2 + (c m).2‖ := by rw [sub_add_cancel]
             _ ≤ _ := norm_add_le _ _
      linarith [(slab _ hm).1, hR _ hm]
