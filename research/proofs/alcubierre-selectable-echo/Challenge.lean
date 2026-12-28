import Mathlib

open Real Set Filter Topology
noncomputable section
namespace Echo31

abbrev Event := ℝ × ℝ × ℝ × ℝ
def A (t : ℝ) : Event := (t,0,0,0)
def B (t : ℝ) : Event := (t,4,0,0)
def S (t : ℝ) := smoothTransition (t-1)
def mask (x y z : ℝ) := smoothTransition (2 - ((x-2)^2 + y^2 + z^2))
def shift (d t x y z : ℝ) := d * deriv S t * mask x y z
-- Squared norm in j of the tangent (1,v,w,r).
def normJ (d t x y z v w r : ℝ) := -1 + (v-shift d t x y z)^2 + w^2 + r^2

def Arc (d : ℝ) (nullOnly : Bool) (p q : Event) : Prop :=
  p.1 < q.1 ∧ ∃ x y z : ℝ → ℝ,
    p = (p.1,x p.1,y p.1,z p.1) ∧ q = (q.1,x q.1,y q.1,z q.1) ∧
    ContinuousOn x (Icc p.1 q.1) ∧ ContinuousOn y (Icc p.1 q.1) ∧ ContinuousOn z (Icc p.1 q.1) ∧
    ∀ t ∈ Ioo p.1 q.1, ∃ v w r : ℝ,
      HasDerivAt x v t ∧ HasDerivAt y w t ∧ HasDerivAt z r t ∧
      let n := normJ d t (x t) (y t) (z t) v w r
      n ≤ 0 ∧ (nullOnly = true → n = 0)

def Earliest (d arrival echo : ℝ) : Prop :=
  Arc d true (A 0) (B arrival) ∧ Arc d true (B arrival) (A echo) ∧
  (∀ s, Relation.TransGen (Arc d false) (A 0) (B s) → arrival ≤ s) ∧
  (∀ s t, Relation.TransGen (Arc d false) (A 0) (B s) →
    Relation.TransGen (Arc d false) (B s) (A t) → echo ≤ t)

theorem clock_gain : Earliest 0 4 8 ∧
    ∀ d ∈ Ioc (0:ℝ) (1/2), Earliest d (4-d) (8-d) ∧ 8-d < 8 ∧
      (∀ t, normJ d t 0 0 0 0 0 0 = -1 ∧ normJ d t 4 0 0 0 0 0 = -1) ∧
      (∀ t x y z, t < 1 ∨ 2 < t ∨ 2 ≤ (x-2)^2+y^2+z^2 → shift d t x y z = 0) := by
  sorry

end Echo31
end
