import Mathlib
open Real Set Filter Topology
noncomputable section
namespace Aperture32

def step (r c t : ℝ) := smoothTransition ((t-c+r)/(2*r))
def window (r b x y z : ℝ) := smoothTransition ((8*r^2-((x-b)^2+y^2+z^2))/(4*r^2))
def gate (r c b t x y z : ℝ) := deriv (step r c) t * window r b x y z
def shift (r d t x y z : ℝ) := d * (gate r (5/2) (5/2) t x y z + gate r 6 1 t x y z)

def Flight (r d e f : ℝ) (x y z : ℝ → ℝ) : Prop :=
  e ≤ f ∧ ContinuousOn x (Icc e f) ∧ ContinuousOn y (Icc e f) ∧ ContinuousOn z (Icc e f) ∧
  ∀ u v : ℝ, e ≤ u → u ≤ v → v ≤ f →
    (x v - x u - ∫ t in u..v, shift r d t (x t) (y t) (z t))^2 +
      (y v-y u)^2 + (z v-z u)^2 ≤ (v-u)^2

def Leg (r d e X f Y : ℝ) : Prop := ∃ x y z, Flight r d e f x y z ∧
  x e = X ∧ x f = Y ∧ y e = 0 ∧ z e = 0 ∧ y f = 0 ∧ z f = 0

def Radar (r d e L s t : ℝ) : Prop :=
  Leg r d e 0 s L ∧ Leg r d s L t 0 ∧
  (∀ b, Leg r d e 0 b L → s ≤ b) ∧
  (∀ b a, Leg r d e 0 b L → Leg r d b L a 0 → t ≤ a)

def FromBall (r d a f : ℝ) : Prop := ∃ x y z, Flight r d 0 f x y z ∧
  (x 0)^2 + (y 0)^2 + (z 0)^2 ≤ a^2 ∧ x f = 4 ∧ y f = 0 ∧ z f = 0

theorem outbound (a r d : ℝ) (ha : a ≤ 1/10) (hr : 0 < r) (hra : 8*r < a)
    (hd : 0 ≤ d) (hdr : d < r) :
    Radar r d 0 4 (4-d) (8-d) ∧ Radar r d 5 (3/2) (13/2-d) (8-d) ∧
    Radar r d (1/2) 4 (9/2) (17/2) ∧ Radar r d (1/2) (3/2) 2 (7/2) ∧
    IsLeast {f | FromBall r d a f} (4-a) ∧ 4-a < 4-d ∧
    (∀ t, shift r d t 0 0 0 = 0 ∧ shift r d t (3/2) 0 0 = 0 ∧ shift r d t 4 0 0 = 0) := by
  sorry
end Aperture32
