import Mathlib

open scoped ContDiff

namespace Delay

structure Pulse (I f : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ I
  mono : Monotone I
  early : ∀ u ≤ (100 : ℝ), I u = 0
  late : ∀ u ≥ (101 : ℝ), I u = 1
  radial : ContDiff ℝ ∞ f
  range : ∀ r ≥ (0 : ℝ), f r ∈ Set.Icc (0 : ℝ) 1
  core : ∀ r ∈ Set.Icc (0 : ℝ) 17, f r = 1
  exterior : ∀ r ≥ (18 : ℝ), f r = 0

noncomputable section
abbrev Pos := ℝ × (Fin 3 → ℝ)
def P : Pos := (80, ![20,0,0])
def Q : Pos := (120, ![-20,0,0])
def diamond (c : Pos) (δ : ℝ) : Set Pos :=
  {p | |p.1 - c.1| + Real.sqrt ((p.2 0 - c.2 0)^2 + (p.2 1 - c.2 1)^2 + (p.2 2 - c.2 2)^2) < δ}

def rad (p : Pos) : ℝ := Real.sqrt (p.2 0 ^ 2 + p.2 1 ^ 2 + p.2 2 ^ 2)
def beta (I f : ℝ → ℝ) (m : ℝ) (p : Pos) : ℝ := m * deriv I p.1 * f (rad p)

/-- Coordinate time is the parameter. J is accumulated longitudinal drift.
E is an arbitrary continuous increasing extra length allowance of total cost at
most η. At η=0 the arc condition is exactly a 1-Lipschitz path after subtracting
J longitudinally. At η>0 this envelope includes any integrable nonnegative
excess-speed bound of integral at most η; it also allows singular continuous E. -/
structure Trip (b : Pos → ℝ) (η : ℝ) (p q : Pos) (x y z J E : ℝ → ℝ) : Prop where
  time : p.1 ≤ q.1
  cx : ContinuousOn x (Set.Icc p.1 q.1)
  cy : ContinuousOn y (Set.Icc p.1 q.1)
  cz : ContinuousOn z (Set.Icc p.1 q.1)
  cJ : ContinuousOn J (Set.Icc p.1 q.1)
  cE : ContinuousOn E (Set.Icc p.1 q.1)
  start : x p.1 = p.2 0 ∧ y p.1 = p.2 1 ∧ z p.1 = p.2 2
  stop : x q.1 = q.2 0 ∧ y q.1 = q.2 1 ∧ z q.1 = q.2 2
  drift : ∀ t ∈ Set.Ioo p.1 q.1, HasDerivAt J (b (t, ![x t, y t, z t])) t
  extra : MonotoneOn E (Set.Icc p.1 q.1)
  cost : E q.1 - E p.1 ≤ η
  arc : ∀ s t : ℝ, p.1 ≤ s → s ≤ t → t ≤ q.1 →
    (x t - x s - (J t - J s))^2 + (y t - y s)^2 + (z t - z s)^2 ≤
      (t - s + (E t - E s))^2

def Reach (b : Pos → ℝ) (η : ℝ) (p q : Pos) : Prop :=
  ∃ x y z J E : ℝ → ℝ, Trip b η p q x y z J E

def Gap (b : Pos → ℝ) (δ η : ℝ) : Prop :=
  ∀ p ∈ diamond P δ, ∀ q ∈ diamond Q δ, ¬ Reach b η p q

/-- First: a positive encounter along the reference null line suffices for a
robust gap even without radiality. Second: the exact gap threshold for the
radial pulse. Third: a center-to-center arrival bound attained for the entire
small and moderate amplitude range, including the flat control m=0.
No causal regularity beyond Trip, no source equation, energy condition,
flat-net axiom, or quantum scattering statement is part of this theorem. -/
theorem robust_delay :
    (∀ b : Pos → ℝ, Continuous b → (∀ p, 0 ≤ b p) →
      (∃ s ∈ Set.Ioo (100 : ℝ) 101, 0 < b (s, ![100-s,0,0])) →
      ∃ δ ∈ Set.Ioc (0 : ℝ) 1, Gap b δ δ) ∧
    ∀ (I f : ℝ → ℝ) (m : ℝ), Pulse I f → 0 ≤ m →
      (∀ δ ∈ Set.Ioc (0 : ℝ) 1, ∀ η ∈ Set.Icc (0 : ℝ) 1,
        Gap (beta I f m) δ η ↔ 2 * δ + η ≤ m) ∧
      (∀ t : ℝ, Reach (beta I f m) 0 P (t, Q.2) →
        120 + min m (Real.sqrt 978 - 20) ≤ t) ∧
      (m ≤ Real.sqrt 978 - 20 → Reach (beta I f m) 0 P (120 + m, Q.2)) := by
  sorry

end
end Delay
