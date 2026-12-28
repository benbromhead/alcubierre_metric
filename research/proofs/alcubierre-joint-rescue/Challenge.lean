import Mathlib

noncomputable section
open Set Filter Topology
open scoped ContDiff
namespace InverseWall

abbrev I := Fin 4
abbrev E := I → ℝ
abbrev Form := I → I → ℝ

def e (i : I) : E := Pi.single i 1
def d (i : I) (f : E → ℝ) (p : E) := fderiv ℝ f p (e i)
def jet : List I → (E → ℝ) → E → ℝ
  | [], f => f
  | i :: w, f => d i (jet w f)

def dot (v w : E) := ∑ i, v i * w i
def pair (M : Form) (v w : E) := ∑ i, ∑ j, M i j * v i * w j
def unitForm : Form := fun i j => e i j

def radiusSq (p : E) := p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2
def weight (μ : ℝ) (p : E) := Real.exp (-μ * Real.sqrt (1 + radiusSq p))
def slab (T : ℝ) : Set E := {p | |p 0| < T}

structure Wall (T μ : ℝ) (b : E → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ b
  off : ∀ p, p 0 ≤ 0 → b p = 0
  decay : ∀ w : List I, ∃ C : ℝ, ∀ p ∈ slab (T+1), |jet w b p| ≤ C * weight μ p

-- Coordinate metric u⁻² (−dt² + (dx¹−b dt)² + (dx²)² + (dx³)²) and inverse.
def g (u b : E → ℝ) (i j : I) (p : E) :=
  (-e i 0 * e j 0 + (e i 1 - b p * e i 0) * (e j 1 - b p * e j 0) +
    e i 2 * e j 2 + e i 3 * e j 3) / u p ^ 2

def gi (u b : E → ℝ) (i j : I) (p : E) :=
  u p ^ 2 * (-(e i 0 + b p * e i 1) * (e j 0 + b p * e j 1) +
    e i 1 * e j 1 + e i 2 * e j 2 + e i 3 * e j 3)

def gamma (u b : E → ℝ) (k i j : I) (p : E) :=
  (∑ l, gi u b k l p * (d i (g u b j l) p + d j (g u b i l) p - d l (g u b i j) p)) / 2

def ric (u b : E → ℝ) (i j : I) (p : E) :=
  ∑ k, (d k (gamma u b k i j) p - d j (gamma u b k i k) p +
    ∑ l, (gamma u b k k l p * gamma u b l i j p - gamma u b k j l p * gamma u b l i k p))

def c (T : ℝ) := (2*T + 3)^2 + 2
def den (T : ℝ) (p : E) (i : I) :=
  c T + radiusSq p - (p 0 + (T+2))^2 + if i = 0 then 0 else 1 - 2*p i

def fields (T ε : ℝ) (p : E) : E := fun i => ε / den T p i

def decode (T ε : ℝ) (y : E) : E :=
  let x : E := fun i => (1 + ε / y 0 - ε / y i) / 2
  fun i => if i = 0 then Real.sqrt (c T + radiusSq x - ε / y 0) - (T+2) else x i

def B (y : E) := 1 - dot y y / 6
def U₀ (y : E) := (Real.sqrt (B y))⁻¹
def P₀ (T ε : ℝ) (y : E) := -2 * c T * (∑ i, y i ^ 4) / (ε^2 * B y ^ 2)
def H₀ (y : E) : Form := fun i j => unitForm i j / B y + y i * y j / (6 * B y ^ 2)

def boost (τ L : ℝ) (t : ℝ) := Real.exp (L * (t-τ)) * expNegInvGlue (t-τ)
def scale (T ε μ τ A L : ℝ) (p : E) :=
  U₀ (fields T ε p) + A * boost τ L (p 0) * weight μ p

structure Regular (T ε : ℝ) (U P : E → ℝ) (H : E → Form) : Prop where
  smoothU : ContDiff ℝ ∞ U
  smoothP : ContDiff ℝ ∞ P
  smoothH : ContDiff ℝ ∞ H
  exterior : ∃ R : ℝ, ∀ y : E, R ≤ ‖y‖ → U y = 1 ∧ P y = 0 ∧ H y = unitForm
  positive : ∀ y, 1 ≤ U y
  symmetric : ∀ y i j, H y i j = H y j i
  elliptic : ∃ m M : ℝ, 0 < m ∧ ∀ y v, m * dot v v ≤ pair (H y) v v ∧ pair (H y) v v ≤ M * dot v v
  vacuum : ∀ᶠ y in 𝓝[≠] (0 : E), P y < 0
  jets : ∀ w, jet w U 0 = jet w U₀ 0 ∧ jet w P 0 = jet w (P₀ T ε) 0 ∧
    ∀ i j, jet w (fun y => H y i j) 0 = jet w (fun y => H₀ y i j) 0

structure Realizes (T ε μ τ A L : ℝ) (b U P : E → ℝ) (H : E → Form) (p : E) : Prop where
  smooth : ContDiffAt ℝ ∞ (fields T ε) p
  inverse : decode T ε (fields T ε p) = p
  smoothInverse : ContDiffAt ℝ ∞ (decode T ε) (fields T ε p)
  rank : Function.Bijective (fderiv ℝ (fields T ε) p)
  coupling : U (fields T ε p) = scale T ε μ τ A L p
  kinetic : ∀ v : E, v ≠ 0 →
    0 < pair (H (fields T ε p)) (fderiv ℝ (fields T ε) p v) (fderiv ℝ (fields T ε) p v)
  einstein : ∀ i j, let Y := fields T ε; let u := U ∘ Y
    ric u b i j p = pair (H (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e j)) + P (Y p) * g u b i j p

namespace WallMap

-- MAP DEFINITIONS
abbrev Scalar := E → ℝ
abbrev Tensor := I → I → Scalar

def velocity (Y : E → E) (i : I) (p : E) : E := fderiv ℝ Y p (e i)
def acceleration (u b : Scalar) (Y : E → E) (i j : I) (p : E) : E :=
  fderiv ℝ (velocity Y j) p (e i) - ∑ k, gamma u b k i j p • velocity Y k p

-- H(v, Hess_ij Y) + (D_{Y_i} H)(v, Y_j) - (D_v H)(Y_i, Y_j)/2.
def force (u b : Scalar) (Y : E → E) (H : E → Form) (p v : E) (i j : I) :=
  pair (H (Y p)) v (acceleration u b Y i j p) +
  pair (fderiv ℝ H (Y p) (velocity Y i p)) v (velocity Y j p) -
  pair (fderiv ℝ H (Y p) v) (velocity Y i p) (velocity Y j p) / 2

def residual (u b : Scalar) (Y : E → E) (H : E → Form) (P : Scalar) (p v : E) :=
  (∑ i, ∑ j, gi u b i j p * force u b Y H p v i j) - fderiv ℝ P (Y p) v

end WallMap
end InverseWall

namespace Plane
open MeasureTheory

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

end Plane

namespace InverseWall

namespace Preflight

def origin (T : ℝ) : E := ![-T,0,0,0]

-- Einstein-frame unit-normal energy density at a zero-shift event.
def rho (T ε : ℝ) (U P : E → ℝ) (H : E → Form) (p : E) :=
  let Y := fields T ε
  U (Y p) ^ 2 / 2 * (∑ i, pair (H (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e i))) + P (Y p)

end Preflight

-- One theory and one set of scalar fields for the entire open cap.
def Coupled (T ε μ τ : ℝ) (B : Plane.Shift) : Prop :=
  let b : E → ℝ := fun p => B p 0
  let Y := fields T ε
  ∃ (A L : ℝ) (U P : E → ℝ) (H : E → Form), 0 < A ∧ 0 < L ∧ Regular T ε U P H ∧
    Preflight.rho T ε U P H (Preflight.origin T) < 0 ∧
    ∀ p ∈ slab (T+1/2), Realizes T ε μ τ A L b U P H p ∧
      (∀ v : E, WallMap.residual (U ∘ Y) b Y H P p v = 0) ∧
      ∀ v w : E, U (Y p)^2 * pair (fun i j => g (U ∘ Y) b i j p) v w = Plane.g B p v w

-- The kinematic clauses concern the full physical metric. Each field realization below
-- is on its own finite cap, using the very same program and measured voyage.
open Plane in
def CoupledMission : Prop :=
  ∀ σ R ratio δ : ℝ, 0 < σ → 0 < R → 0 < ratio → 0 < δ → ∀ L : ℝ,
    ∃ (V X : ℝ → ℝ) (d Y a f v s u : ℝ),
      ContDiff ℝ ∞ V ∧ HasCompactSupport V ∧ V ≠ 0 ∧ ContDiff ℝ ∞ X ∧ HasCompactSupport X ∧
      (∀ t, HasDerivAt X (V t) t) ∧ 0 < d ∧ L < d ∧ 0 < Y ∧ 0 < a ∧ a+4*Y < f ∧
      f+4*Y < ratio*(2*d) ∧ (∀ t ≤ 0, X t = 0 ∧ V t = 0) ∧
      (∀ t ∈ Icc a (a+4*Y), X t = d ∧ V t = 0) ∧ (∀ t ≥ f, X t = 0 ∧ V t = 0) ∧
      1 < v ∧ 0 < s ∧ s < u ∧ L < u-s ∧ u < a ∧ (∀ t ∈ Icc s u, V t = v) ∧
      Planned V X d Y a f v s u ∧
      let b := flight V X σ R
      ContDiff ℝ ∞ b ∧
      (∀ p : E, p 0 ≤ 0 ∨ p 0 ∈ Icc a (a+4*Y) ∨ f ≤ p 0 → b p = 0) ∧
      GroundClocks b Y δ ∧ GroundComparison b d Y δ ∧ ExteriorTrips b d Y ∧
      InitialRadar b d Y ∧ Voyage b X d Y a f ∧
      0 < elapsed b (ground 0 Y) (-2*Y) (f+2*Y) ∧
      elapsed b (ground 0 Y) (-2*Y) (f+2*Y) < ratio * elapsed b (ground 0 Y) (-2*Y-2*d) (-2*Y) ∧
      elapsed b (ground 0 Y) (-2*Y) (f+2*Y) < ratio * (2*d*(1-min δ (1/2))/(1+min δ (1/2))) ∧
      FrontBarrier V X σ R v s u ∧
      let T₀ := f+2*Y+4*d
      0 < T₀ ∧ ∀ T : ℝ, T₀ ≤ T →
        Icc (-2*Y-2*d) (f+2*Y+4*d) ⊆ Ioo (-(T+1/2)) (T+1/2) ∧
        ∀ ε ∈ Ioc (0:ℝ) 1, ∀ τ ∈ Ioo (-T) 0, Coupled T ε (σ/2) τ b


namespace Trap

abbrev Scalar := E → ℝ

def shift (V X : ℝ → ℝ) (σ R : ℝ) (p : E) := Plane.flight V X σ R p 0

-- Only program, time and ground-clock data from the operational witness.
structure Run (V X : ℝ → ℝ) (σ R ratio δ d Y a f v s u : ℝ) : Prop where
  width : 0 < σ
  radius : 0 < R
  fast : ratio ∈ Ioc (0 : ℝ) (1/8)
  tolerance : 0 < δ
  smoothV : ContDiff ℝ ∞ V
  smoothX : ContDiff ℝ ∞ X
  smoothB : ContDiff ℝ ∞ (Plane.flight V X σ R)
  motion : ∀ t, HasDerivAt X (V t) t
  separation : 0 < d
  height : 0 < Y
  arrival : 0 < a
  turnaround : a+4*Y < f
  duration : f+4*Y < ratio*(2*d)
  early : ∀ t ≤ 0, X t = 0 ∧ V t = 0
  stop : ∀ t ∈ Icc a (a+4*Y), X t = d ∧ V t = 0
  late : ∀ t ≥ f, X t = 0 ∧ V t = 0
  speed : 1 < v
  start : 0 < s
  plateau : s < u
  finish : u < a
  cruise : ∀ t ∈ Icc s u, V t = v
  plan : Plane.Planned V X d Y a f v s u
  clocks : Plane.GroundClocks (Plane.flight V X σ R) Y δ

-- No field equations beyond Realizes, no choice rule or quantitative bound for A,L.
def Exact (T ε σ τ A L : ℝ) (b U P : Scalar) (H : E → Form) : Prop :=
  0 < A ∧ 0 < L ∧ Regular T ε U P H ∧
    ∀ p ∈ slab (T+1/2), Realizes T ε (σ/2) τ A L b U P H p

def sphere (a d : ℝ) : Set E := {p | p 0 = a ∧ Real.sqrt (radiusSq p) = d/4}
def radial (p : E) : E := fun i => if i = 0 then 0 else p i / Real.sqrt (radiusSq p)
def tangent (p w : E) : Prop := w 0 = 0 ∧ dot (radial p) w = 0

-- All contractions below use the Einstein metric g, not the physical metric Plane.g.
def metric (w b : Scalar) (p x y : E) := pair (fun i j => g w b i j p) x y
def observer (w b : Scalar) (p : E) : E := w p • ![1,b p,0,0]
def normal (w b : Scalar) (η : ℝ) (p : E) : E :=
  observer w b p + (η * w p) • radial p
def conormal (w b : Scalar) (η : ℝ) (j : I) (p : E) :=
  metric w b p (normal w b η p) (e j)

-- Contravariant screen tensor from the two null normals normalized to mutual product -2.
def screen (w b : Scalar) (p : E) (i j : I) :=
  gi w b i j p + (normal w b 1 p i * normal w b (-1) p j +
    normal w b (-1) p i * normal w b 1 p j) / 2

def expansion (w b : Scalar) (η : ℝ) (p : E) :=
  ∑ i, ∑ j, screen w b p i j * (d i (conormal w b η j) p -
    ∑ k, gamma w b k i j p * conormal w b η k p)

def Trapped (T a d : ℝ) (w b : Scalar) : Prop :=
  (sphere a d).Nonempty ∧ ∀ p ∈ sphere a d, p ∈ slab (T+1/2) ∧
    0 < observer w b p 0 ∧ metric w b p (observer w b p) (observer w b p) = -1 ∧
    metric w b p (normal w b 1 p) (normal w b (-1) p) = -2 ∧
    ∀ η : ℝ, η = 1 ∨ η = -1 →
      let k := normal w b η p
      metric w b p k k = 0 ∧ metric w b p k (observer w b p) = -1 ∧
      (∀ x, tangent p x → metric w b p k x = 0) ∧ expansion w b η p < 0

def Forced : Prop :=
  ∀ {V X : ℝ → ℝ} {σ R ratio δ d Y a f v s u : ℝ}, Run V X σ R ratio δ d Y a f v s u →
    ∀ {T ε τ A L : ℝ} {U P : Scalar} {H : E → Form}, f+2*Y+4*d ≤ T →
      ε ∈ Ioc (0 : ℝ) 1 → τ ∈ Ioo (-T) 0 →
      Exact T ε σ τ A L (shift V X σ R) U P H →
      Trapped T a d (U ∘ fields T ε) (shift V X σ R)

-- Instantiation from the mission theorem, without making it a hypothesis of Forced.
def Attained : Prop :=
  ∀ σ R ratio δ : ℝ, 0 < σ → 0 < R → ratio ∈ Ioc (0 : ℝ) (1/8) → 0 < δ → ∀ D : ℝ,
    ∃ (V X : ℝ → ℝ) (d Y a f v s u : ℝ), D < d ∧ D < u-s ∧
      Run V X σ R ratio δ d Y a f v s u ∧ 0 < f+2*Y+4*d ∧
      ∀ T : ℝ, f+2*Y+4*d ≤ T → ∀ ε ∈ Ioc (0 : ℝ) 1, ∀ τ ∈ Ioo (-T) 0,
        ∃ (A L : ℝ) (U P : Scalar) (H : E → Form),
          Exact T ε σ τ A L (shift V X σ R) U P H ∧
          Trapped T a d (U ∘ fields T ε) (shift V X σ R)

def debt (σ D : ℝ) : ℝ :=
  ((3 * ((σ / 2) * D) - 20) * Real.exp (((σ / 2) * D) / 4 - 1) - 18) / D

def Priced : Prop :=
  ∀ {V X : ℝ → ℝ} {σ R ratio δ D Y a f v s u : ℝ}, Run V X σ R ratio δ D Y a f v s u →
    ∀ {T ε τ A L : ℝ} {U P : Scalar} {H : E → Form}, f+2*Y+4*D ≤ T →
      ε ∈ Ioc (0 : ℝ) 1 → τ ∈ Ioo (-T) 0 →
      Exact T ε σ τ A L (shift V X σ R) U P H →
      let w := U ∘ fields T ε
      let b := shift V X σ R
      Trapped T a D w b ∧ 94 / D < debt σ D ∧
      ∀ p ∈ sphere a D, ∀ η : ℝ, η = 1 ∨ η = -1 →
        expansion w b η p < -debt σ D ∧
        ∀ {θ J q : ℝ → ℝ} {h t : ℝ}, 0 ≤ h → h < t →
          θ 0 = expansion w b η p → Continuous q →
          (∀ z ∈ Icc 0 t, HasDerivAt θ (J z) z) →
          (∀ z ∈ Ico 0 h, J z ≤ -(θ z)^2 / 2) →
          (∀ z ∈ Icc h t, 0 ≤ q z ∧ J z ≤ q z - (θ z)^2 / 2) →
          h * debt σ D < 2 ∧
          2 * debt σ D / (2 - h * debt σ D) < (∫ z in h..t, q z) + 2 / (t - h)

theorem mission_price : CoupledMission ∧ Attained ∧ Priced := by
  sorry

end Trap
end InverseWall
end
