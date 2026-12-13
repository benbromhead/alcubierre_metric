import Mathlib

noncomputable section
open Set Filter Topology MeasureTheory
open scoped ContDiff
namespace Plane

abbrev E := Fin 4 → ℝ
abbrev P := Fin 2 → ℝ
abbrev Shift := E → P

def pt (t : ℝ) (u : P) (z : ℝ) : E := ![t, u 0, u 1, z]

def g (b : Shift) (p v w : E) : ℝ :=
  -(v 0 * w 0) + (v 1 - b p 0 * v 0) * (w 1 - b p 0 * w 0) +
  (v 2 - b p 1 * v 0) * (w 2 - b p 1 * w 0) + v 3 * w 3

def normal (b : Shift) (p : E) : E := pt 1 (b p) 0

def TimelikeAC (b : Shift) (c : ℝ → E) (a d : ℝ) : Prop :=
  a < d ∧ AbsolutelyContinuousOnInterval c a d ∧
  ∀ᵐ s ∂volume.restrict (Ioc a d), ∃ v : E, HasDerivAt c v s ∧
    g b (c s) v v < 0 ∧ g b (c s) v (normal b (c s)) < 0

def alcShape (v σ R s : ℝ) := v *
  ((Real.tanh (σ * (Real.sqrt s + R)) - Real.tanh (σ * (Real.sqrt s - R))) /
   (2 * Real.tanh (σ * R)))

def flight (V X : ℝ → ℝ) (σ R : ℝ) : Shift := fun p =>
  ![V (p 0) * alcShape 1 σ R ((p 1 - X (p 0))^2 + p 2^2 + p 3^2), 0]

-- The closed future cone includes pauses. No choice of time parameter is required.
def CausalAC (b : Shift) (c : ℝ → E) (a d : ℝ) : Prop :=
  a ≤ d ∧ AbsolutelyContinuousOnInterval c a d ∧
  ∀ᵐ w ∂volume.restrict (Ioc a d), ∃ z : E, HasDerivAt c z w ∧
    g b (c w) z z ≤ 0 ∧ g b (c w) z (normal b (c w)) ≤ 0

def ground (x Y t : ℝ) : E := ![t,x,Y,0]
def cabin (X : ℝ → ℝ) (t : ℝ) : E := ![t,X t,0,0]

def Link (b : Shift) (p q : E) : Prop :=
  ∃ (c : ℝ → E) (a d : ℝ), CausalAC b c a d ∧ c a = p ∧ c d = q

def FrontBarrier (V X : ℝ → ℝ) (σ R v s u : ℝ) : Prop :=
  let b := flight V X σ R
  ∃ ρ : ℝ, 0 < ρ ∧ v * (1 - alcShape 1 σ R (ρ ^ 2)) = 1 ∧
    (∀ r : ℝ, 0 < r → v * (1 - alcShape 1 σ R (r ^ 2)) = 1 → r = ρ) ∧
    (let γ := fun t => pt t ![X t + ρ, 0] 0
     let z := pt 1 ![v, 0] 0
     ∀ t ∈ Icc s u, HasDerivAt γ z t ∧ g b (γ t) z z = 0 ∧
       g b (γ t) z (normal b (γ t)) < 0 ∧ z 1 - b (γ t) 0 * z 0 = z 0) ∧
    (∀ t ∈ Icc s u, ∀ p : E, p 0 ∈ Icc t u → ρ ≤ p 1 - X (p 0) → ¬ Link b (cabin X t) p) ∧
    ∀ (c : ℝ → E) (a d : ℝ), CausalAC b c a d → s ≤ c a 0 → c d 0 ≤ u →
      c a 1 - X (c a 0) < ρ → ∀ w ∈ Icc a d, c w 1 - X (c w 0) < ρ


def rate (b : Shift) (c : ℝ → E) (t : ℝ) :=
  Real.sqrt (-g b (c t) (deriv c t) (deriv c t))

def elapsed (b : Shift) (c : ℝ → E) (a d : ℝ) := ∫ t in a..d, rate b c t

def GroundClocks (b : Shift) (Y δ : ℝ) : Prop :=
  ∀ x : ℝ,
    (∀ t, |b (ground x Y t) 0| < min δ (1/2) ∧
      g b (ground x Y t) (deriv (ground x Y) t) (deriv (ground x Y) t) < 0 ∧
      g b (ground x Y t) (deriv (ground x Y) t) (normal b (ground x Y t)) < 0) ∧
    ∀ a d : ℝ, a < d → TimelikeAC b (ground x Y) a d ∧
      (d - a) * (1 - min δ (1/2)) ≤ elapsed b (ground x Y) a d ∧
      elapsed b (ground x Y) a d ≤ d - a


def ExteriorLink (b : Shift) (Y : ℝ) (p q : E) : Prop :=
  ∃ (c : ℝ → E) (a d : ℝ), CausalAC b c a d ∧ c a = p ∧ c d = q ∧
    ∀ w ∈ Icc a d, Y^2 ≤ c w 2 ^ 2 + c w 3 ^ 2

def GroundComparison (b : Shift) (d Y δ : ℝ) : Prop :=
  let η := min δ (1/2)
  ∀ T U W : ℝ, ExteriorLink b Y (ground 0 Y T) (ground d Y U) →
    ExteriorLink b Y (ground d Y U) (ground 0 Y W) →
    2*d*(1-η)/(1+η) ≤ elapsed b (ground 0 Y) T W

-- The exterior comparison class is nonempty for every departure time.
def ExteriorTrips (b : Shift) (d Y : ℝ) : Prop :=
  ∀ T : ℝ, ExteriorLink b Y (ground 0 Y T) (ground d Y (T+2*d)) ∧
    ExteriorLink b Y (ground d Y (T+2*d)) (ground 0 Y (T+4*d))

def LightLeg (b : Shift) (c : ℝ → E) (a d : ℝ) (p q : E) : Prop :=
  c a = p ∧ c d = q ∧ a < d ∧ CausalAC b c a d ∧
  ∀ t ∈ Icc a d, HasDerivAt c (deriv c t) t ∧
    g b (c t) (deriv c t) (deriv c t) = 0 ∧ g b (c t) (deriv c t) (normal b (c t)) < 0

-- A sharp calibration in the actual initial flat region, using the same worldlines.
def InitialRadar (b : Shift) (d Y : ℝ) : Prop :=
  ∀ T : ℝ, T ≤ 0 →
    LightLeg b (fun t => ground (t - (T-2*d)) Y t) (T-2*d) (T-d)
      (ground 0 Y (T-2*d)) (ground d Y (T-d)) ∧
    LightLeg b (fun t => ground (T - t) Y t) (T-d) T (ground d Y (T-d)) (ground 0 Y T) ∧
    elapsed b (ground 0 Y) (T-2*d) T = 2*d ∧
    ∀ U W : ℝ, Link b (ground 0 Y (T-2*d)) (ground d Y U) →
      Link b (ground d Y U) (ground 0 Y W) → T ≤ W

-- Coincidence includes the same coordinate-time tangent, not just the same event.
def Meets (c e : ℝ → E) (t : ℝ) : Prop := c t = e t ∧ deriv c t = deriv e t

def Voyage (b : Shift) (X : ℝ → ℝ) (d Y a f : ℝ) : Prop :=
  (∀ t, HasDerivAt (cabin X) (normal b (cabin X t)) t ∧
    g b (cabin X t) (deriv (cabin X) t) (deriv (cabin X) t) = -1) ∧
  ∃ y : ℝ → ℝ, ContDiff ℝ ∞ y ∧
    let c := fun t => ground (X t) (y t) t
    ContDiff ℝ ∞ c ∧
    (∀ t, y t ∈ Icc 0 Y ∧ |deriv y t| ≤ 2/3 ∧
      HasDerivAt c ![1,deriv X t,deriv y t,0] t ∧
      g b (c t) (deriv c t) (deriv c t) = -1 + (deriv y t)^2 ∧
      g b (c t) (deriv c t) (deriv c t) < 0 ∧
      g b (c t) (deriv c t) (normal b (c t)) < 0) ∧
    (∀ l r : ℝ, l < r → TimelikeAC b c l r) ∧
    (∀ t ≤ -2*Y, Meets c (ground 0 Y) t) ∧
    (∀ t : ℝ, t ∈ Icc 0 a ∨ t ∈ Icc (a+4*Y) f → Meets c (cabin X) t) ∧
    Meets c (ground d Y) (a+2*Y) ∧
    (∀ t ≥ f+2*Y, Meets c (ground 0 Y) t)

def pulse (H t : ℝ) := Real.smoothTransition t - Real.smoothTransition (t-H)

def Planned (V X : ℝ → ℝ) (d Y a f v s u : ℝ) : Prop :=
  s = 1 ∧ a = u+1 ∧ d = v*u ∧ f = (a+4*Y)+a ∧
  (∀ t, V t = v * (pulse u t - pulse u (t-(a+4*Y)))) ∧
  (∀ t ∈ Icc s u, V ((a+4*Y)+t) = -v) ∧
  MonotoneOn X (Iic a) ∧ AntitoneOn X (Ici (a+4*Y))

def OperationalMission : Prop :=
  ∀ σ R ε δ : ℝ, 0 < σ → 0 < R → 0 < ε → 0 < δ → ∀ L : ℝ,
    ∃ (V X : ℝ → ℝ) (d Y a f v s u : ℝ),
      ContDiff ℝ ∞ V ∧ HasCompactSupport V ∧ V ≠ 0 ∧ ContDiff ℝ ∞ X ∧ HasCompactSupport X ∧
      (∀ t, HasDerivAt X (V t) t) ∧ 0 < d ∧ L < d ∧ 0 < Y ∧ 0 < a ∧ a+4*Y < f ∧
      f+4*Y < ε*(2*d) ∧ (∀ t ≤ 0, X t = 0 ∧ V t = 0) ∧
      (∀ t ∈ Icc a (a+4*Y), X t = d ∧ V t = 0) ∧ (∀ t ≥ f, X t = 0 ∧ V t = 0) ∧
      1 < v ∧ 0 < s ∧ s < u ∧ L < u-s ∧ u < a ∧ (∀ t ∈ Icc s u, V t = v) ∧
      Planned V X d Y a f v s u ∧
      let b := flight V X σ R
      ContDiff ℝ ∞ b ∧
      (∀ p : E, p 0 ≤ 0 ∨ p 0 ∈ Icc a (a+4*Y) ∨ f ≤ p 0 → b p = 0) ∧
      GroundClocks b Y δ ∧ GroundComparison b d Y δ ∧ ExteriorTrips b d Y ∧
      InitialRadar b d Y ∧ Voyage b X d Y a f ∧
      0 < elapsed b (ground 0 Y) (-2*Y) (f+2*Y) ∧
      elapsed b (ground 0 Y) (-2*Y) (f+2*Y) < ε * elapsed b (ground 0 Y) (-2*Y-2*d) (-2*Y) ∧
      elapsed b (ground 0 Y) (-2*Y) (f+2*Y) < ε * (2*d*(1-min δ (1/2))/(1+min δ (1/2))) ∧
      FrontBarrier V X σ R v s u

theorem operational_mission : OperationalMission := by
  sorry

end Plane
end
