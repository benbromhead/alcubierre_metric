import Lemmas.ExtSplice
open MetricExteriorBridge Set Filter Topology MeasureTheory
theorem ExtAttach {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) (T : ℝ) (posT : 0 < T) (slab : ∀ p ∈ K, -T < p.1 ∧ p.1 < T) {n : Space} (hn : ‖n‖ = 1) {a : ℝ} {x y : Event} (hx : x.1 ≤ -T) (hy : T ≤ y.1) (ha : a ≤ phase n x) (hJ : J g U x y) : ∃ c, Route g U n a (phase n y) c := by

  let w := phase n x - a
  have hw : 0 ≤ w := sub_nonneg.mpr ha
  have aeq : phase n (x.1-w,x.2) = a := by simp [w,phase]; ring
  rw [← aeq]
  apply extWaitSplice K met flat hn hJ w hw
  · intro z hz hk
    have h := (slab _ hk).1
    change -T < z at h
    linarith
  · intro z _ hz hk
    exact (not_lt.mpr (hz.le.trans hx)) (slab _ hk).1
  · intro z hz hk
    exact (not_lt.mpr (hy.trans hz)) (slab _ hk).2
