import Mathlib

open Set
namespace Front29

theorem exterior_front
    {H T t b K L r : ℝ} {E s z x B R v : ℝ → ℝ} {c : ℝ → ℝ → ℝ}
    (hT : T ∈ Ioc 0 H) (ht : t ∈ Icc 0 H) (hK : 0 ≤ K) (hL : 0 ≤ L)
    (hE : Continuous E) (hn : ∀ u ∈ Icc 0 H, 0 ≤ E u)
    (he : ∀ u ∈ Icc 0 H, E u ≤ K * ∫ q in (0 : ℝ)..u, E q)
    (hc : ∀ u ∈ Icc 0 H, ∀ y ≥ s u, (c u y - v y)^2 ≤ K * E u)
    (hv : Continuous v) (hl : ∀ a d : ℝ, a ≤ d → v d - v a ≤ L * (d - a))
    (hs : Continuous s) (hz : Continuous z) (hx : Continuous x)
    (hcs : Continuous (fun u => c u (s u))) (hcx : Continuous (fun u => c u (x u)))
    (hsd : ∀ u ∈ Ioo 0 H, HasDerivAt s (c u (s u)) u)
    (hzd : ∀ u ∈ Ioo 0 H, HasDerivAt z (v (z u)) u)
    (hp : ∀ u ∈ Ioo 0 H, 0 < v (z u))
    (hstart : s 0 = z 0) (hinit : x 0 ≤ s 0) (href : z T = b)
    (hpath : ∀ a d : ℝ, 0 ≤ a → a ≤ d → d ≤ t →
      x d - x a ≤ ∫ u in a..d, c u (x u))
    (hR : Continuous R) (hr : ∀ u ∈ Icc 0 H, 0 ≤ R u)
    (hstation : ∀ u ∈ Icc 0 H, s u ≤ b → (B u - b)^2 + (R u - r)^2 ≤ K * E u)
    (harrive : B t ≤ x t) :
    (∀ u ∈ Icc 0 H, E u = 0 ∧ s u = z u ∧ ∀ y ≥ s u, c u y = v y) ∧
    (∀ u ∈ Icc 0 t, x u ≤ s u) ∧
    (∀ u ∈ Icc 0 T, B u = b ∧ R u = r) ∧
    T ≤ t ∧ r * T ≤ ∫ u in (0 : ℝ)..t, R u := by
  sorry

end Front29
