import Mathlib

open Set Filter Topology MeasureTheory
open scoped ContDiff

namespace MetricExteriorBridge

abbrev Space := EuclideanSpace ℝ (Fin 3)
abbrev Event := ℝ × Space
abbrev Tensor := Event → Event → Event → ℝ

noncomputable def eta (v w : Event) : ℝ := -(v.1 * w.1) + inner ℝ v.2 w.2

def Mink (p q : Event) : Prop := ‖q.2 - p.2‖ ≤ q.1 - p.1

/-- Smooth Lorentz-signature metric in global Cartesian coordinates, with a
continuous timelike field selecting the future cone. Frames are pointwise:
no global choice of smooth orthonormal tetrad is assumed. -/
structure Lorentz (g : Tensor) (U : Event → Event) : Prop where
  smooth : ContDiff ℝ ∞ (fun z : Event × Event × Event => g z.1 z.2.1 z.2.2)
  signature : ∀ p, ∃ A : Event ≃ₗ[ℝ] Event, ∀ v w, g p v w = eta (A v) (A w)
  orientation : Continuous U
  timelike : ∀ p, g p (U p) (U p) < 0

/-- Future causal (including zero tangents) or strictly future timelike.
The derivative condition is a.e. on the *open* parameter interval: corners
at finitely many junctions and constant pieces of a causal path are allowed. -/
def Segment (g : Tensor) (U : Event → Event) (strict : Bool)
    (c : ℝ → Event) (s t : ℝ) : Prop :=
  s ≤ t ∧ AbsolutelyContinuousOnInterval c s t ∧
  ∀ᵐ r ∂volume.restrict (Ioo s t), ∃ v : Event, HasDerivAt c v r ∧
    (if strict then g (c r) v v < 0 ∧ g (c r) v (U (c r)) < 0
     else g (c r) v v ≤ 0 ∧ g (c r) v (U (c r)) ≤ 0)

def J (g : Tensor) (U : Event → Event) (p q : Event) : Prop :=
  ∃ (c : ℝ → Event) (s t : ℝ), Segment g U false c s t ∧ c s = p ∧ c t = q

def I (g : Tensor) (U : Event → Event) (p q : Event) : Prop :=
  ∃ (c : ℝ → Event) (s t : ℝ), s < t ∧ Segment g U true c s t ∧ c s = p ∧ c t = q

/-- Named finite-event causal theorems (GH gives closed J; smooth time-oriented
Lorentz geometry gives openness of chronology and timelike push-up). -/
structure CausalRegularity (g : Tensor) (U : Event → Event) : Prop where
  closedJ : IsClosed {pq : Event × Event | J g U pq.1 pq.2}
  openI : ∀ p, IsOpen {q | I g U p q}
  pushUp : ∀ a b c d, J g U a b → I g U b c → J g U c d → I g U a d

noncomputable def phase (n : Space) (p : Event) : ℝ := p.1 - inner ℝ n p.2

def ray (n : Space) (p : Event) (t : ℝ) : Event := (t, p.2 + (t - p.1) • n)

/-- A single actual locally absolutely continuous future causal spacetime path,
from angle -n and advanced time a to angle n and retarded time u.
The parameter need not be coordinate time, monotone in the interior, affine,
or injective. A finite worldline cannot manufacture an infinity endpoint. -/
def Route (g : Tensor) (U : Event → Event) (n : Space) (a u : ℝ)
    (c : ℝ → Event) : Prop :=
  (∀ s t : ℝ, s ≤ t → Segment g U false c s t) ∧
  Tendsto (fun t => (c t).1) atBot atBot ∧
  Tendsto (fun t => (c t).1 + ‖(c t).2‖) atBot (𝓝 a) ∧
  Tendsto (fun t => ‖(c t).2‖⁻¹ • (c t).2) atBot (𝓝 (-n)) ∧
  Tendsto (fun t => (c t).1) atTop atTop ∧
  Tendsto (fun t => (c t).1 - ‖(c t).2‖) atTop (𝓝 u) ∧
  Tendsto (fun t => ‖(c t).2‖⁻¹ • (c t).2) atTop (𝓝 n)

/-- First/last *parameter values on the given curve*, with genuine flat cone
bounds on both exterior legs. No monotonicity of coordinate time inside K. -/
def Contacts (g : Tensor) (U : Event → Event) (K : Set Event) : Prop :=
  ∀ (c : ℝ → Event) (s t : ℝ), Segment g U false c s t → c s ∉ K → c t ∉ K →
    ((∀ r ∈ Icc s t, c r ∉ K) ∧ Mink (c s) (c t)) ∨
    ∃ b ∈ Icc s t, ∃ e ∈ Icc b t, c b ∈ frontier K ∧ c e ∈ frontier K ∧
      c b ∈ K ∧ c e ∈ K ∧ (∀ r ∈ Ico s b, c r ∉ K) ∧
      (∀ r ∈ Ioc e t, c r ∉ K) ∧ Mink (c s) (c b) ∧ Mink (c e) (c t)

/-- The cuts are found *on the given curve*, and the middle is a restriction
of that very curve. They are not input labels on a transit relation. -/
def Crossings (g : Tensor) (U : Event → Event) (K : Set Event) (T : ℝ) : Prop :=
  ∀ (c : ℝ → Event) (s t : ℝ), Segment g U false c s t →
    (c s).1 ≤ -T → T ≤ (c t).1 →
    ∃ b ∈ Icc s t, ∃ e ∈ Icc b t, (c b).1 = -T ∧ (c e).1 = T ∧
      (∀ r ∈ Icc s b, c r ∉ K) ∧ (∀ r ∈ Icc e t, c r ∉ K) ∧
      Mink (c s) (c b) ∧ Segment g U false c b e ∧ Mink (c e) (c t)

end MetricExteriorBridge

open MetricExteriorBridge Set Filter Topology MeasureTheory
theorem ExtCone {g : Tensor} {U : Event → Event} (K : Set Event) (met : Lorentz g U) (flat : ∀ p ∉ K, (∀ v w, g p v w = eta v w) ∧ 0 < (U p).1) {p v : Event} (hp : p ∉ K) (hv : g p v v ≤ 0) (hu : g p v (U p) ≤ 0) : ‖v.2‖ ≤ v.1 := by
  obtain ⟨hflat, hpos⟩ := flat p hp
  have hut := met.timelike p
  rw [hflat] at hut hv hu
  simp only [eta, real_inner_self_eq_norm_sq] at hut hv hu
  have hY : ‖(U p).2‖ < (U p).1 := by nlinarith [norm_nonneg (U p).2]
  have habs : ‖v.2‖ ≤ |v.1| := by nlinarith [sq_abs v.1, abs_nonneg v.1, norm_nonneg v.2]
  by_cases hd : 0 ≤ v.1
  · simpa [abs_of_nonneg hd] using habs
  · rw [abs_of_neg (lt_of_not_ge hd)] at habs
    have hcs := (abs_le.mp (abs_real_inner_le_norm v.2 (U p).2)).1
    nlinarith [mul_nonneg (sub_nonneg.mpr habs) (norm_nonneg (U p).2), mul_pos (neg_pos.mpr (lt_of_not_ge hd)) (sub_pos.mpr hY)]
