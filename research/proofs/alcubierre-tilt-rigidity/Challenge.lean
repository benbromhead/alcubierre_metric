import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped ContDiff
namespace Plane

abbrev E := Fin 4 → ℝ
abbrev P := Fin 2 → ℝ
abbrev Shift := E → P

def pt (t : ℝ) (u : P) (z : ℝ) : E := ![t, u 0, u 1, z]
def e (i : Fin 4) : E := Pi.single i 1
def D (i : Fin 4) (f : E → ℝ) (p : E) : ℝ := fderiv ℝ f p (e i)
end Plane

namespace Lens
open Plane


def AxisFlow (b : Shift) (d a : ℝ) (X : ℝ → P → P) : Prop :=
  ContDiff ℝ ∞ (Function.uncurry X) ∧ X a = id ∧
  ∀ t y, HasDerivAt (fun s => X s y) (b (pt t (X t y) (t+d))) t


abbrev Mom := Fin 3 → ℝ

def rho (p : Mom) : ℝ := Real.sqrt (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2)

def kick (i : Fin 2) (r : ℝ) : Mom := ![r * (Pi.single i (1 : ℝ) : P) 0,
  r * (Pi.single i (1 : ℝ) : P) 1, 1]

-- Hamiltonian |p| + b¹ p₀ + b² p₁, in coordinate time. The initial
-- momentum is e_z + r e_i. The exit is compared to a flat spatial ball.
structure HamiltonTilt (b : Shift) (d a : ℝ) (y : P) (i : Fin 2) (F : ℝ → P)
    (X : ℝ → ℝ → E) (Y : ℝ → ℝ → Mom) : Prop where
  sx : ContDiff ℝ ∞ (Function.uncurry X)
  sy : ContDiff ℝ ∞ (Function.uncurry Y)
  baseX : ∀ t, X 0 t = pt t (F t) (t + d)
  baseY : ∀ t, Y 0 t = ![0, 0, 1]
  startX : ∀ᶠ r in 𝓝 0, X r a = pt a y (a + d)
  startY : ∀ᶠ r in 𝓝 0, Y r a = kick i r
  vel : ∀ᶠ r in 𝓝 0, ∀ t, 0 < rho (Y r t) ∧ HasDerivAt (X r)
    ![1, b (X r t) 0 + Y r t 0 / rho (Y r t), b (X r t) 1 + Y r t 1 / rho (Y r t),
      Y r t 2 / rho (Y r t)] t
  force : ∀ᶠ r in 𝓝 0, ∀ t, HasDerivAt (Y r) (fun j : Fin 3 =>
    -(D j.succ (fun q => b q 0) (X r t) * Y r t 0 +
      D j.succ (fun q => b q 1) (X r t) * Y r t 1)) t



def distSq (a d : ℝ) (y : P) (x : E) : ℝ :=
  (x 1 - y 0)^2 + (x 2 - y 1)^2 + (x 3 - (a + d))^2

def NoAdvance (a c d : ℝ) (y : P) (X : ℝ → ℝ → E) : Prop :=
  ∀ᶠ r in 𝓝 0, distSq a d y (X r c) ≤ (c - a)^2


theorem no_advance_rigidity (b : Shift) (a c : ℝ)
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hac : a < c)
    (hcut : ∀ p, b p ≠ 0 → p 0 ∈ Ioo a c)
    (hrays : ∀ d, ∃ F, AxisFlow b d a F ∧ ∀ y i, ∃ X Y,
      HamiltonTilt b d a y i (fun t => F t y) X Y ∧ NoAdvance a c d y X) :
    b = 0 := by
  sorry

end Lens
end
