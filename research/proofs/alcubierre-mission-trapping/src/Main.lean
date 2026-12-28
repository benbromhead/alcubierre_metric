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

end Trap
abbrev Fn := E → ℝ
def pull (M : Form) (D : E →L[ℝ] E) : Form := fun i j => pair M (D (e i)) (D (e j))
def Sym (M : Form) := ∀ i j, M i j = M j i
def met (b : Fn) (p : E) : Form := fun i j => g 1 b i j p
def curv (b : Fn) (p : E) : Form := fun i j => ric 1 b i j p
def hess (b u : Fn) (p : E) : Form := fun i j =>
  d i (d j u) p - ∑ k, gamma 1 b k i j p * d k u p
def box (b u : Fn) (p : E) := ∑ i, ∑ j, gi 1 b i j p * hess b u p i j
def gradSq (b u : Fn) (p : E) := ∑ i, ∑ j, gi 1 b i j p * d i u p * d j u p
def kineticForm (b u ℓ : Fn) (p : E) : Form := fun i j =>
  curv b p i j + (2 * hess b u p i j + ℓ p * met b p i j) / u p
def potential (b u ℓ : Fn) (p : E) := u p * box b u p - 3 * gradSq b u p - u p * ℓ p
-- PULL: finite-dimensional coordinate algebra.
theorem pull_pair (M : Form) (D : E →L[ℝ] E) (v w : E) :
    pair (pull M D) v w = pair M (D v) (D w) := by
  have hv (u : E) : D u = ∑ i, u i • D (e i) := by
    rw [← show D (∑ i, u i • e i) = ∑ i, u i • D (e i) by simp]
    congr 1
    funext i
    simp [e, Pi.single_apply]
  have swap (f : I → I → I → I → ℝ) :
      ∑ i, ∑ j, ∑ k, ∑ l, f i j k l = ∑ k, ∑ l, ∑ i, ∑ j, f i j k l := by
    simpa only [Fintype.sum_prod_type] using
      (Finset.sum_comm (s := Finset.univ) (t := Finset.univ)
        (f := fun (ij kl : I × I) => f ij.1 ij.2 kl.1 kl.2))
  rw [hv v, hv w]
  simp only [pair, pull, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_mul, Finset.mul_sum]
  rw [swap]
  iterate 2 apply Finset.sum_congr rfl; intro _ _
  rw [Finset.sum_comm]
  iterate 2 apply Finset.sum_congr rfl; intro _ _
  ring

namespace RicShift

variable {b u : E → ℝ} {p : E}

private theorem ds (i : I) {f : I → Fn} (hf : ∀ k, DifferentiableAt ℝ (f k) p) :
    d i (fun x => ∑ k, f k x) p = ∑ k, d i (f k) p := by
  unfold d
  rw [fderiv_fun_sum (A := f) (fun k _ => hf k), sum_apply]

private theorem dm (i : I) {f h : Fn} (hf : DifferentiableAt ℝ f p)
    (hh : DifferentiableAt ℝ h p) :
    d i (fun x => f x * h x) p = d i f p * h p + f p * d i h p := by
  simp only [d, fderiv_fun_mul hf hh, add_apply,
    smul_apply, smul_eq_mul]
  ring

private theorem dq (i : I) {f h : Fn} (hf : DifferentiableAt ℝ f p)
    (hh : DifferentiableAt ℝ h p) (hn : h p ≠ 0) :
    d i (fun x => f x / h x) p = (d i f p * h p - f p * d i h p) / h p ^ 2 := by
  have he : (fun x => f x / h x * h x) =ᶠ[𝓝 p] f := by
    filter_upwards [hh.continuousAt.eventually_ne hn] with x hx using div_mul_cancel₀ _ hx
  have hd : DifferentiableAt ℝ (fun x => f x / h x) p := by
    simp only [div_eq_mul_inv]; exact hf.mul (hh.fun_inv hn)
  have hm := dm i hd hh
  change d i (fun x => f x / h x * h x) p = _ at hm
  rw [show d i (fun x => f x / h x * h x) p = d i f p from
    congrArg (fun L : E →L[ℝ] ℝ => L (e i)) he.fderiv_eq] at hm
  rw [hm]; field_simp; ring

private theorem dd (hu : ContDiffAt ℝ ∞ u p) (i : I) : ContDiffAt ℝ ∞ (d i u) p :=
  (hu.fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const

private theorem commute (hu : ContDiffAt ℝ ∞ u p) (i j : I) : d i (d j u) p = d j (d i u) p := by
  have hd := (hu.fderiv_right (m := ∞) (by simp)).differentiableAt (by simp)
  have h (i j : I) : d i (d j u) p = fderiv ℝ (fderiv ℝ u) p (e i) (e j) := by
    unfold d
    rw [fderiv_clm_apply hd (differentiableAt_const (e j))]
    simp
  rw [h, h]; exact hu.isSymmSndFDerivAt (by simp) _ _

private theorem gs (hb : ContDiff ℝ ∞ b) (i j : I) : ContDiff ℝ ∞ (g 1 b i j) := by
  unfold g; simp only [Pi.one_apply, one_pow, div_one]; fun_prop

private theorem gis (hb : ContDiff ℝ ∞ b) (i j : I) : ContDiff ℝ ∞ (gi 1 b i j) := by
  unfold gi; simp only [Pi.one_apply, one_pow, one_mul]; fun_prop

private theorem cs (hb : ContDiff ℝ ∞ b) (k i j : I) : ContDiffAt ℝ ∞ (gamma 1 b k i j) p := by
  have hd (i j k : I) := dd ((gs hb j k).contDiffAt (x := p)) i
  have hv (i j : I) := (gis hb i j).contDiffAt (x := p)
  unfold gamma
  apply ContDiffAt.div_const
  exact ContDiffAt.sum fun l _ => (hv k l).mul (((hd i j l).add (hd j i l)).sub (hd l i j))

private theorem sym (b : Fn) (i j : I) : g 1 b i j = g 1 b j i := by
  funext x; unfold g; ring

private theorem conn (b : Fn) (k i j : I) : gamma 1 b k i j = gamma 1 b k j i := by
  funext x; unfold gamma; rw [sym b i j]; simp only [add_comm]

private theorem del (i j : I) : e i j = if i = j then 1 else 0 := by
  simp [e, Pi.single_apply, eq_comm]

private theorem inv (b : Fn) (p : E) (i j : I) :
    ∑ k, gi 1 b i k p * g 1 b j k p = e i j := by
  fin_cases i <;> fin_cases j <;> norm_num [Fin.sum_univ_four, g, gi, e, Pi.single_apply]
  ring

private theorem flipInv (b : Fn) (p : E) (i j : I) :
    ∑ k, g 1 b i k p * gi 1 b k j p = e i j := by
  have hs (k : I) : gi 1 b k j p = gi 1 b j k p := by unfold gi; ring
  simp_rw [hs, mul_comm (g 1 b i _ p), inv, del, eq_comm]

private theorem cancel (A B : Form) (h : ∀ i j, ∑ k, A i k * B k j = e i j) (v : E) (i : I) :
    ∑ k, A i k * (∑ j, B k j * v j) = v i := by
  simp only [Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  simp [← Finset.sum_mul, h, del]

private theorem compat (b : Fn) (p : E) (k i j : I) :
    d k (g 1 b i j) p = ∑ l, (gamma 1 b l k i p * g 1 b j l p + gamma 1 b l k j p * g 1 b i l p) := by
  have lower (i j : I) : (∑ l, gamma 1 b l k i p * g 1 b j l p) =
      (d k (g 1 b i j) p + d i (g 1 b k j) p - d j (g 1 b k i) p) / 2 := by
    unfold gamma
    simp_rw [div_mul_eq_mul_div, mul_comm _ (g 1 b j _ p), ← Finset.sum_div]
    rw [cancel (fun j l => g 1 b j l p) (fun i l => gi 1 b i l p) (flipInv b p)
      (fun l => d k (g 1 b i l) p + d i (g 1 b k l) p - d l (g 1 b k i) p) j]
  rw [Finset.sum_add_distrib, lower, lower, sym b j i]; ring

private def F (u : Fn) (i : I) (p : E) := d i u p / u p
private def V (b u : Fn) (k : I) (p : E) := ∑ l, gi 1 b k l p * F u l p
private def C (G : Form) (f v : E) (k i j : I) := G i j * v k - e k i * f j - e k j * f i
private def shift (b u : Fn) (k i j : I) (p : E) :=
  C (met b p) (fun t => F u t p) (fun t => V b u t p) k i j

private theorem lowerV (b u : Fn) (p : E) (i : I) :
    ∑ k, g 1 b i k p * V b u k p = F u i p :=
  cancel (met b p) (fun k l => gi 1 b k l p) (flipInv b p) (fun t => F u t p) i

private theorem scaleG (b u : Fn) (i j : I) : g u b i j = fun x => g 1 b i j x / u x ^ 2 := by
  funext x; simp [g]

private theorem changeC (hb : ContDiff ℝ ∞ b) (hu : DifferentiableAt ℝ u p)
    (hp : u p ≠ 0) (k i j : I) : gamma u b k i j p = gamma 1 b k i j p + shift b u k i j p := by
  have hg (l : I) : gi u b k l p = u p ^ 2 * gi 1 b k l p := by simp [gi]
  have dg (i j l : I) : d i (g u b j l) p =
      (d i (g 1 b j l) p - 2 * g 1 b j l p * F u i p) / u p ^ 2 := by
    rw [scaleG, dq i ((gs hb j l).differentiable (by simp) p) (hu.fun_pow 2) (pow_ne_zero _ hp)]
    have h2 : d i (fun x => u x ^ 2) p = 2 * u p * d i u p := by
      simp only [sq, dm i hu hu]; ring
    rw [h2]; unfold F; field_simp
  unfold shift C met V gamma
  rw [← inv b p k i, ← inv b p k j]
  simp only [Finset.sum_div, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib,
    ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro l _
  rw [hg, dg, dg, dg]; field_simp; ring

private abbrev Conn := I → Form
private def Q (A B : Conn) (i j : I) := ∑ k, ∑ l, (A k k l * B l i j - A k j l * B l i k)

private theorem trC (G : Form) (f v : E) (h : ∀ i, ∑ k, G i k * v k = f i) (i : I) :
    ∑ k, C G f v k i k = -4 * f i := by
  simp [C, Finset.sum_sub_distrib, h, del, I]

set_option maxHeartbeats 800000 in
private theorem cross (G : Form) (f v : E) (h : ∀ i, ∑ k, G i k * v k = f i)
    (hg : Sym G) (A : Conn) (ha : ∀ k i j, A k i j = A k j i) (i j : I) :
    Q A (C G f v) i j + Q (C G f v) A i j =
      ∑ k, (G i j * (∑ l, A k k l * v l) - 2 * A k i j * f k -
        (∑ l, (A l k i * G j l + A l k j * G i l)) * v k) := by
  have first (k : I) : ∑ l, A k k l * C G f v l i j =
      G i j * (∑ l, A k k l * v l) - A k k i * f j - A k k j * f i := by
    simp [C, mul_sub, Finset.sum_sub_distrib, del, Finset.mul_sum, mul_left_comm (G i j)]
  have second (i j k : I) : ∑ l, A k j l * C G f v l i k =
      (∑ l, A k j l * G i k * v l) - A k j i * f k - A k j k * f i := by
    simp [C, mul_sub, Finset.sum_sub_distrib, del, mul_assoc]
  have third : ∑ k, ∑ l, C G f v k k l * A l i j = ∑ l, -4 * f l * A l i j := by
    rw [Finset.sum_comm]; apply Finset.sum_congr rfl; intro l _
    rw [← Finset.sum_mul]
    have hc (k : I) : C G f v k k l = C G f v k l k := by
      unfold C; rw [hg k l]; ring
    simp_rw [hc, trC G f v h]
  have fourth : ∑ k, ∑ l, C G f v k j l * A l i k = ∑ k, ∑ l, A k i l * C G f v l j k := by
    rw [Finset.sum_comm]; simp only [mul_comm]
  have last : ∑ k, (∑ l, (A l k i * G j l + A l k j * G i l)) * v k =
      ∑ k, ((∑ l, A k i l * G j k * v l) + (∑ l, A k j l * G i k * v l)) := by
    simp only [Finset.sum_mul, add_mul, ← Finset.sum_add_distrib]
    rw [Finset.sum_comm]; apply Finset.sum_congr rfl; intro k _
    apply Finset.sum_congr rfl; intro l _; rw [ha k l i, ha k l j]
  unfold Q
  simp only [Finset.sum_sub_distrib, third, fourth, last]
  simp only [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro k _
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, first, second, second, ha k j i, ha k i k, ha k j k]; ring

private theorem pureC (G : Form) (f v : E) (h : ∀ i, ∑ k, G i k * v k = f i)
    (hg : Sym G) (i j : I) : Q (C G f v) (C G f v) i j = 2 * f i * f j - 2 * G i j * dot f v := by
  have hs (k i j : I) : C G f v k i j = C G f v k j i := by unfold C; rw [hg i j]; ring
  have ht : ∑ k, ∑ l, C G f v k k l * v l = -4 * dot f v := by
    rw [Finset.sum_comm]; unfold dot; rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro l _
    rw [← Finset.sum_mul, show ∑ k, C G f v k k l = -4 * f l from by
      simp_rw [fun k => hs k k l]; exact trC G f v h l]; ring
  have hm (k : I) : ∑ l, (C G f v l k i * G j l + C G f v l k j * G i l) = -2 * G i j * f k := by
    have hh (i j : I) : ∑ l, C G f v l k i * G j l =
        G k i * f j - f i * G j k - f k * G j i := by
      unfold C
      simp only [sub_mul, Finset.sum_sub_distrib, mul_assoc, mul_comm (v _) (G j _),
        ← Finset.mul_sum, h]
      simp [del]
    rw [Finset.sum_add_distrib, hh, hh, hg k i, hg k j, hg j i]; ring
  have hf : ∑ k, C G f v k i j * f k = G i j * dot f v - 2 * f i * f j := by
    unfold C dot
    simp only [sub_mul, Finset.sum_sub_distrib, mul_assoc, mul_comm (v _) (f _), ← Finset.mul_sum]
    simp [del]; ring
  have hx := cross G f v h hg _ hs i j
  simp only [hm, Finset.sum_sub_distrib, mul_assoc (2 : ℝ), mul_assoc (-2 * G i j),
    ← Finset.mul_sum, ht, hf] at hx
  unfold dot at *; linarith only [hx]

private theorem expand (A B : Conn) (i j : I) :
    Q (A + B) (A + B) i j = Q A A i j + (Q A B i j + Q B A i j) + Q B B i j := by
  simp only [Q, Pi.add_apply, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro k _; apply Finset.sum_congr rfl; intro l _; ring

private theorem diffF (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (i : I) :
    DifferentiableAt ℝ (F u i) p :=
  ((dd hu i).div hu hp).differentiableAt (by simp)

private theorem diffV (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (k : I) :
    DifferentiableAt ℝ (V b u k) p :=
  DifferentiableAt.fun_sum fun l _ => ((gis hb k l).differentiable (by simp) p).mul (diffF hu hp l)

private theorem dlow (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (k i : I) :
    (∑ l, (d k (g 1 b i l) p * V b u l p + g 1 b i l p * d k (V b u l) p)) = d k (F u i) p := by
  have hd (l : I) := (gs hb i l).differentiable (by simp) p
  have he : (fun x => ∑ l, g 1 b i l x * V b u l x) = F u i := funext fun x => lowerV b u x i
  have hh := ds k (f := fun l x => g 1 b i l x * V b u l x) (fun l => (hd l).mul (diffV hb hu hp l))
  rw [he] at hh
  simp_rw [hh, dm k (hd _) (diffV hb hu hp _)]

private theorem dchange (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p)
    (hp : u p ≠ 0) (n k i j : I) :
    d n (gamma u b k i j) p = d n (gamma 1 b k i j) p +
      (d n (g 1 b i j) p * V b u k p + g 1 b i j p * d n (V b u k) p -
        e k i * d n (F u j) p - e k j * d n (F u i) p) := by
  have he : gamma u b k i j =ᶠ[𝓝 p] (fun x => gamma 1 b k i j x + shift b u k i j x) := by
    filter_upwards [(hu.of_le (m := 1) (by simp)).eventually (by simp),
      hu.continuousAt.eventually_ne hp] with x hx hn using changeC hb hx.differentiableAt_one hn k i j
  have hg := (gs hb i j).differentiable (by simp) p
  have hv := diffV hb hu hp k
  have hf := diffF hu hp
  have h1 := (differentiableAt_const (𝕜 := ℝ) (x := p) (e k i)).fun_mul (hf j)
  have h2 := (differentiableAt_const (𝕜 := ℝ) (x := p) (e k j)).fun_mul (hf i)
  have hc := (cs (p := p) hb k i j).differentiableAt (by simp)
  unfold d
  rw [he.fderiv_eq]
  unfold shift C met
  rw [fderiv_fun_add hc (((hg.fun_mul hv).fun_sub h1).fun_sub h2),
    fderiv_fun_sub ((hg.fun_mul hv).fun_sub h1) h2, fderiv_fun_sub (hg.fun_mul hv) h1,
    fderiv_fun_mul hg hv, fderiv_fun_mul (differentiableAt_const _) (hf j),
    fderiv_fun_mul (differentiableAt_const _) (hf i)]
  simp; ring

private theorem raiseD (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p)
    (hp : u p ≠ 0) (i k : I) :
    d i (V b u k) p + (∑ r, gamma 1 b k i r p * V b u r p) =
      ∑ j, gi 1 b k j p * (d i (F u j) p - ∑ r, gamma 1 b r i j p * F u r p) := by
  let v : E := fun k => d i (V b u k) p + (∑ r, gamma 1 b k i r p * V b u r p)
  have hv (j : I) : d i (F u j) p - (∑ r, gamma 1 b r i j p * F u r p) =
      ∑ l, g 1 b j l p * v l := by
    rw [← dlow hb hu hp, Finset.sum_add_distrib]
    have hh : ∑ l, d i (g 1 b j l) p * V b u l p =
        (∑ r, gamma 1 b r i j p * F u r p) +
        ∑ r, g 1 b j r p * (∑ l, gamma 1 b r i l p * V b u l p) := by
      simp only [compat b p i j, Finset.sum_mul]
      rw [Finset.sum_comm, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl; intro r _
      rw [← lowerV b u p r]
      simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl; intro l _; rw [sym b l r]; ring
    rw [hh]; unfold v; simp only [mul_add, Finset.sum_add_distrib]; ring
  simp_rw [hv]
  exact (cancel (fun k j => gi 1 b k j p) (fun j l => g 1 b j l p)
    (fun k j => by simp_rw [fun l => sym b l j]; exact inv b p k j) v k).symm

private def D (b u : Fn) (p : E) (i j : I) :=
  ∑ k, (d k (gamma u b k i j) p - d j (gamma u b k i k) p)

private theorem derivShift (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p)
    (hp : u p ≠ 0) (i j : I) :
    D b u p i j = D b 1 p i j +
      (∑ k, (d k (g 1 b i j) p * V b u k p + g 1 b i j p * d k (V b u k) p)) +
      2 * d i (F u j) p := by
  have hs : d j (F u i) p = d i (F u j) p := by
    have hd := hu.differentiableAt (by simp)
    have hh (i : I) := (dd hu i).differentiableAt (by simp)
    unfold F
    rw [dq j (hh i) hd hp, dq i (hh j) hd hp, commute hu j i]; ring
  unfold D
  simp only [dchange hb hu hp, Finset.sum_sub_distrib, Finset.sum_add_distrib]
  have hl := dlow hb hu hp j i
  rw [Finset.sum_add_distrib] at hl
  simp [del, I] at hl ⊢
  linarith only [hl, hs]

private def A (b : Fn) (p : E) : Conn := fun k i j => gamma 1 b k i j p
private def Z (b u : Fn) (p : E) : Conn := C (met b p) (fun t => F u t p) (fun t => V b u t p)
private def H (b u : Fn) (p : E) (i j : I) := d i (F u j) p - ∑ r, gamma 1 b r i j p * F u r p

private theorem mix (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p)
    (hp : u p ≠ 0) (i j : I) :
    D b u p i j + (Q (A b p) (Z b u p) i j + Q (Z b u p) (A b p) i j) =
      D b 1 p i j + 2 * H b u p i j + g 1 b i j p * ∑ k, ∑ l, gi 1 b k l p * H b u p k l := by
  have ha (k i j : I) : A b p k i j = A b p k j i := congrFun (conn b k i j) p
  have hg : Sym (met b p) := fun i j => congrFun (sym b i j) p
  unfold Z
  rw [derivShift hb hu hp, cross (met b p) _ _ (lowerV b u p) hg _ ha]
  have hh (k : I) : ∑ l, gi 1 b k l p * H b u p k l =
      d k (V b u k) p + ∑ r, gamma 1 b k k r p * V b u r p := (raiseD hb hu hp k k).symm
  simp_rw [hh]
  unfold met A H
  simp_rw [← compat b p _ i j]
  simp only [ Finset.sum_sub_distrib, Finset.sum_add_distrib,
    ← Finset.mul_sum, mul_assoc (2 : ℝ)]
  ring

private theorem sqF (b u : Fn) (p : E) :
    (∑ i, ∑ j, gi 1 b i j p * (F u i p * F u j p)) = gradSq b u p / u p ^ 2 := by
  unfold gradSq F
  simp only [Finset.sum_div]
  apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl; intro j _
  simp only [div_eq_mul_inv, sq, mul_inv]; ring

private theorem normF (b u : Fn) (p : E) :
    dot (fun i => F u i p) (fun k => V b u k p) = gradSq b u p / u p ^ 2 := by
  rw [← sqF]; unfold dot V
  simp only [Finset.mul_sum, mul_left_comm (F u _ p)]

private theorem Hval (b : Fn) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (i j : I) :
    H b u p i j = hess b u p i j / u p - F u i p * F u j p := by
  unfold H hess F
  rw [dq i ((dd hu j).differentiableAt (by simp)) (hu.differentiableAt (by simp)) hp]
  simp only [← mul_div_assoc, ← Finset.sum_div]; field_simp; ring

private theorem traceH (b : Fn) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) :
    (∑ k, ∑ l, gi 1 b k l p * H b u p k l) = box b u p / u p - gradSq b u p / u p ^ 2 := by
  simp only [Hval b hu hp, mul_sub, Finset.sum_sub_distrib, sqF, ← mul_div_assoc,
    ← Finset.sum_div, box]

private theorem splitRic (b u : Fn) (p : E) (i j : I) :
    ric u b i j p = D b u p i j + Q (fun k i j => gamma u b k i j p) (fun k i j => gamma u b k i j p) i j := by
  unfold ric D Q; rw [Finset.sum_add_distrib]

private theorem formula (hb : ContDiff ℝ ∞ b) (hu : ContDiffAt ℝ ∞ u p) (hp : u p ≠ 0) (i j : I) :
    ric u b i j p = ric 1 b i j p + 2 * (hess b u p i j / u p) +
      g 1 b i j p * (box b u p / u p - 3 * gradSq b u p / u p ^ 2) := by
  have hc : (fun k i j => gamma u b k i j p) = A b p + Z b u p := by
    funext k i j; exact changeC hb (hu.differentiableAt (by simp)) hp k i j
  have hg : Sym (met b p) := fun i j => congrFun (sym b i j) p
  have hq : Q (Z b u p) (Z b u p) i j =
      2 * F u i p * F u j p - 2 * g 1 b i j p * (gradSq b u p / u p ^ 2) := by
    unfold Z; rw [pureC (met b p) _ _ (lowerV b u p) hg, normF]; rfl
  rw [splitRic, hc, expand, hq, splitRic]
  change _ = (D b 1 p i j + Q (A b p) (A b p) i j) + _ + _
  have hx := mix hb hu hp i j
  rw [traceH b hu hp, Hval b hu hp] at hx
  linear_combination hx

end RicShift

theorem conformal_ric {b u : Fn} (hb : ContDiff ℝ ∞ b) (ℓ : Fn) (p : E)
    (hu : ContDiffAt ℝ ∞ u p) (hp : 0 < u p) (i j : I) :
    ric u b i j p = kineticForm b u ℓ p i j + potential b u ℓ p * g u b i j p := by
  rw [RicShift.formula hb hu hp.ne', RicShift.scaleG b u i j]
  unfold kineticForm potential curv met
  field_simp; ring


namespace Trap
end Trap
abbrev J (T : ℝ) := slab (T+1)
def radicand (T ε : ℝ) (y : E) :=
  c T + radiusSq (fun i => (1 + ε / y 0 - ε / y i) / 2) - ε / y 0
def chart (T ε : ℝ) : Set E := {y | (∀ i, 0 < y i) ∧ radicand T ε y ∈ Ioo 1 ((2*T+3)^2)}
def K (T ε : ℝ) (p : E) := fderiv ℝ (decode T ε) (fields T ε p)
def seedU (T ε : ℝ) : Fn := U₀ ∘ fields T ε
structure ChartFacts (T ε : ℝ) : Prop where
  opened : IsOpen (chart T ε)
  source : ∀ p ∈ J T, fields T ε p ∈ chart T ε
  target : ∀ y ∈ chart T ε, decode T ε y ∈ J T
  left : ∀ p ∈ J T, decode T ε (fields T ε p) = p
  right : ∀ y ∈ chart T ε, fields T ε (decode T ε y) = y
  smooth : ∀ p ∈ J T, ContDiffAt ℝ ∞ (fields T ε) p
  inverseSmooth : ∀ y ∈ chart T ε, ContDiffAt ℝ ∞ (decode T ε) y
  inv : ∀ p ∈ J T, ∀ v, K T ε p (fderiv ℝ (fields T ε) p v) = v
  rev : ∀ p ∈ J T, ∀ v, fderiv ℝ (fields T ε) p (K T ε p v) = v
  denom : ∀ p ∈ J T, ∀ i, 2 < den T p i
  ratio : ∀ y ∈ chart T ε, ∀ i j, y i ≤ 3 * y j
  small : ∀ y ∈ chart T ε, dot y y < 1
  localB : ∀ p ∈ J T, 5/6 < B (fields T ε p)
  lower : ∀ p ∈ J T, 1 ≤ seedU T ε p

namespace ChartProof

variable {T ε : ℝ} {p y : E}

private theorem time_bounds (hp : p ∈ J T) :
    1 < p 0 + (T+2) ∧ p 0 + (T+2) < 2*T+3 := by
  obtain ⟨hl, hu⟩ := abs_lt.mp (show |p 0| < T+1 from hp)
  constructor <;> linarith

private theorem time_sq (hp : p ∈ J T) :
    (p 0 + (T+2)) ^ 2 ∈ Ioo (1 : ℝ) ((2*T+3)^2) := by
  obtain ⟨hl, hu⟩ := time_bounds hp
  constructor <;> nlinarith

private theorem den_gt (hp : p ∈ J T) (i : I) : 2 < den T p i := by
  have ht := (time_sq hp).2
  fin_cases i <;> norm_num [den, c, radiusSq] <;>
    linarith only [ht, sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3),
      sq_nonneg (p 1 - 1), sq_nonneg (p 2 - 1), sq_nonneg (p 3 - 1)]

private theorem den_pos (hp : p ∈ J T) (i : I) : 0 < den T p i :=
  lt_trans (by norm_num) (den_gt hp i)

private theorem den_ratio (hp : p ∈ J T) (i j : I) : den T p j ≤ 3 * den T p i := by
  have ht := (time_sq hp).2
  fin_cases i <;> fin_cases j <;> norm_num [den, c, radiusSq] <;>
    linarith only [ht, sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3),
      sq_nonneg (2*p 1 + 1), sq_nonneg (2*p 2 + 1), sq_nonneg (2*p 3 + 1),
      sq_nonneg (2*p 1 - 3), sq_nonneg (2*p 2 - 3), sq_nonneg (2*p 3 - 3)]

private def spatial (ε : ℝ) (y : E) : E := fun i => (1 + ε / y 0 - ε / y i) / 2

private theorem spatial_fields (hε : 0 < ε) (p : E) (i : I) (hi : i ≠ 0) :
    spatial ε (fields T ε p) i = p i := by
  simp only [spatial, fields, div_div_cancel₀ hε.ne', den, ite_true, ite_eq_right hi]
  ring

private theorem rad_fields (hε : 0 < ε) (p : E) :
    radicand T ε (fields T ε p) = (p 0 + (T+2))^2 := by
  change c T + radiusSq (spatial ε (fields T ε p)) - ε / (ε / den T p 0) = _
  rw [div_div_cancel₀ hε.ne']
  simp only [radiusSq, spatial_fields hε p 1 (by decide), spatial_fields hε p 2 (by decide),
    spatial_fields hε p 3 (by decide), den, ite_true]
  ring

private theorem source (hε : 0 < ε) (hp : p ∈ J T) : fields T ε p ∈ chart T ε := by
  refine ⟨fun i => div_pos hε (den_pos hp i), ?_⟩
  rw [rad_fields hε]
  exact time_sq hp

private theorem left (hε : 0 < ε) (hp : p ∈ J T) : decode T ε (fields T ε p) = p := by
  funext i
  by_cases hi : i = 0
  · subst i
    change (if (0 : I) = 0 then Real.sqrt (radicand T ε (fields T ε p)) - (T+2)
      else spatial ε (fields T ε p) 0) = _
    rw [ite_eq_left rfl, rad_fields hε, Real.sqrt_sq (by linarith [(time_bounds hp).1])]
    ring
  · simpa only [decode, spatial, ite_eq_right hi] using spatial_fields (T := T) hε p i hi

private theorem decode_time (T ε : ℝ) (y : E) :
    decode T ε y 0 = Real.sqrt (radicand T ε y) - (T+2) := by
  simp only [decode, ite_eq_left rfl, radicand]

private theorem target (hT : 0 < T) (hy : y ∈ chart T ε) : decode T ε y ∈ J T := by
  obtain ⟨hl, hu⟩ := hy.2
  have hlo : 1 < Real.sqrt (radicand T ε y) := (Real.lt_sqrt (by norm_num)).2 (by simpa using hl)
  have hup := (Real.sqrt_lt (by linarith : 0 ≤ radicand T ε y) (by linarith : 0 ≤ 2*T+3)).2 hu
  change |decode T ε y 0| < T+1
  rw [decode_time, abs_lt]
  constructor <;> linarith

private theorem right (hε : 0 < ε) (hy : y ∈ chart T ε) : fields T ε (decode T ε y) = y := by
  have hq : 0 ≤ radicand T ε y := le_trans zero_le_one hy.2.1.le
  have hr : radiusSq (decode T ε y) = radiusSq (spatial ε y) := by
    norm_num [radiusSq, decode, spatial]
  funext i
  have hd : den T (decode T ε y) i = ε / y i := by
    rw [den, hr, decode_time, sub_add_cancel, Real.sq_sqrt hq]
    change c T + radiusSq (spatial ε y) - (c T + radiusSq (spatial ε y) - ε / y 0) + _ = _
    by_cases hi : i = 0
    · subst i; rw [ite_eq_left rfl]; ring
    · simp only [decode, ite_eq_right hi]; ring
  rw [fields, hd, div_div_cancel₀ hε.ne']

private theorem field_smooth (ε : ℝ) (hp : p ∈ J T) : ContDiffAt ℝ ∞ (fields T ε) p := by
  apply contDiffAt_pi.mpr
  intro i
  change ContDiffAt ℝ ∞ (fun q => ε / den T q i) p
  refine contDiffAt_const.div ?_ (den_pos hp i).ne'
  by_cases hi : i = 0 <;> simp [den, radiusSq, hi] <;> fun_prop

private theorem rad_smooth (hy : y ∈ chart T ε) : ContDiffAt ℝ ∞ (radicand T ε) y := by
  have hy' (i : I) : y i ≠ 0 := (hy.1 i).ne'
  unfold radicand radiusSq
  fun_prop (disch := exact hy' _)

private theorem chart_open (T ε : ℝ) : IsOpen (chart T ε) := by
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  have hpos : ∀ᶠ z in 𝓝 y, ∀ i, 0 < z i := by
    apply eventually_all.mpr
    intro i
    exact (continuous_apply i).continuousAt.preimage_mem_nhds (isOpen_Ioi.mem_nhds (hy.1 i))
  exact hpos.and ((rad_smooth hy).continuousAt.preimage_mem_nhds (isOpen_Ioo.mem_nhds hy.2))

private theorem dec_smooth (hy : y ∈ chart T ε) : ContDiffAt ℝ ∞ (decode T ε) y := by
  apply contDiffAt_pi.mpr
  intro i
  by_cases hi : i = 0
  · subst i
    simp only [decode_time]
    exact ((rad_smooth hy).sqrt (lt_trans zero_lt_one hy.2.1).ne').sub contDiffAt_const
  · have hy' (j : I) : y j ≠ 0 := (hy.1 j).ne'
    simp only [decode, ite_eq_right hi]
    fun_prop (disch := exact hy' _)

private theorem dinv {f g : E → E} (hf : ContDiffAt ℝ ∞ f p) (hg : ContDiffAt ℝ ∞ g (f p))
    (he : g ∘ f =ᶠ[𝓝 p] id) (v : E) : fderiv ℝ g (f p) (fderiv ℝ f p v) = v := by
  have h := he.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp p (hg.differentiableAt (by simp)) (hf.differentiableAt (by simp)),
    fderiv_id] at h
  exact DFunLike.congr_fun h v

private theorem norm_small (hε : ε ∈ Ioc (0 : ℝ) 1) (hp : p ∈ J T) :
    dot (fields T ε p) (fields T ε p) < 1 := by
  have hb (i : I) : fields T ε p i * fields T ε p i < 1 / 4 := by
    have ha : 0 < fields T ε p i := (source hε.1 hp).1 i
    have hc : fields T ε p i < 1 / 2 := by
      apply (div_lt_iff₀ (den_pos hp i)).2
      linarith [den_gt hp i, hε.2]
    nlinarith
  rw [dot, Fin.sum_univ_four]
  linarith [hb 0, hb 1, hb 2, hb 3]

end ChartProof

open ChartProof in
theorem chart_facts {T ε : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) :
    ChartFacts T ε := by
  have hB (p : E) (hp : p ∈ J T) : 5 / 6 < B (fields T ε p) := by
    unfold B
    linarith [norm_small hε hp]
  refine ⟨chart_open T ε, fun _ => source hε.1, fun _ => target hT, fun _ => left hε.1,
    fun _ => right hε.1, fun _ => field_smooth ε, fun _ => dec_smooth, ?_, ?_,
    fun _ => den_gt, ?_, ?_, hB, ?_⟩
  · intro p hp
    apply dinv (field_smooth ε hp) (dec_smooth (source hε.1 hp))
    have ho : IsOpen (J T) := isOpen_lt (continuous_apply (0 : I)).abs continuous_const
    filter_upwards [ho.mem_nhds hp] with q hq using left hε.1 hq
  · intro p hp v
    have hy := source hε.1 hp
    have he : fields T ε ∘ decode T ε =ᶠ[𝓝 (fields T ε p)] id := by
      filter_upwards [(chart_open T ε).mem_nhds hy] with z hz using right hε.1 hz
    have hv := dinv (dec_smooth hy) (field_smooth ε (target hT hy)) he v
    rw [left hε.1 hp] at hv
    exact hv
  · intro y hy i j
    have hp := target hT hy
    rw [← right hε.1 hy, fields, fields, ← mul_div_assoc]
    apply (div_le_div_iff₀ (den_pos hp i) (den_pos hp j)).2
    calc
      _ ≤ ε * (3 * den T (decode T ε y) i) := mul_le_mul_of_nonneg_left (den_ratio hp i j) hε.1.le
      _ = _ := by ring
  · intro y hy
    rw [← right hε.1 hy]
    exact norm_small hε (target hT hy)
  · intro p hp
    have hb : 0 < B (fields T ε p) := lt_trans (by norm_num) (hB p hp)
    apply (one_le_inv₀ (Real.sqrt_pos.mpr hb)).2
    apply Real.sqrt_le_one.mpr
    have hs : 0 ≤ dot (fields T ε p) (fields T ε p) := Finset.sum_nonneg fun i _ => mul_self_nonneg _
    unfold B
    linarith

namespace SeedCalc
variable {T ε : ℝ} {p : E} {i : I} {f g' : Fn} {x y : ℝ}

def Der (p : E) (i : I) (f : Fn) (x : ℝ) : Prop :=
  ∃ A : E →L[ℝ] ℝ, HasFDerivAt f A p ∧ A (e i) = x

theorem Der.eq (h : Der p i f x) : d i f p = x := by
  obtain ⟨A,hA,rfl⟩ := h
  rw [d,hA.fderiv]

theorem con (z : ℝ) : Der p i (fun _ => z) 0 :=
  ⟨_, hasFDerivAt_const z p, rfl⟩

theorem coord (a : I) : Der p i (fun q => q a) (e i a) :=
  ⟨_, hasFDerivAt_apply a p, rfl⟩

theorem Der.add (h : Der p i f x) (l : Der p i g' y) :
    Der p i (fun q => f q + g' q) (x + y) := by
  obtain ⟨A,hA,rfl⟩ := h
  obtain ⟨C,hC,rfl⟩ := l
  exact ⟨_, hA.fun_add hC, rfl⟩

theorem Der.sub (h : Der p i f x) (l : Der p i g' y) :
    Der p i (fun q => f q - g' q) (x - y) := by
  obtain ⟨A,hA,rfl⟩ := h
  obtain ⟨C,hC,rfl⟩ := l
  exact ⟨_, hA.fun_sub hC, rfl⟩

theorem Der.mul (h : Der p i f x) (l : Der p i g' y) :
    Der p i (fun q => f q * g' q) (f p * y + g' p * x) := by
  obtain ⟨A,hA,rfl⟩ := h
  obtain ⟨C,hC,rfl⟩ := l
  exact ⟨_, hA.fun_mul hC, rfl⟩

theorem Der.pow (h : Der p i f x) (n : ℕ) :
    Der p i (fun q => f q ^ n) (n * f p ^ (n-1) * x) := by
  obtain ⟨A,hA,rfl⟩ := h
  exact ⟨_, hA.pow n, by simp [nsmul_eq_mul]⟩

theorem Der.inv (h : Der p i f x) (hn : f p ≠ 0) :
    Der p i (fun q => (f q)⁻¹) (- (f p)⁻¹ ^ 2 * x) := by
  obtain ⟨A,hA,rfl⟩ := h
  exact ⟨_, (hasDerivAt_inv hn).comp_hasFDerivAt p hA, by simp [inv_pow]⟩

theorem Der.sqrt (h : Der p i f x) (hn : f p ≠ 0) :
    Der p i (fun q => Real.sqrt (f q)) (1 / (2 * Real.sqrt (f p)) * x) := by
  obtain ⟨A,hA,rfl⟩ := h
  exact ⟨_, hA.sqrt hn, rfl⟩

theorem dsum {F : I → Fn} {X : E} (h : ∀ a, Der p i (F a) (X a)) :
    Der p i (fun q => ∑ a, F a q) (∑ a, X a) := by
  unfold Der at h
  choose A hA he using h
  refine ⟨_,HasFDerivAt.fun_sum (fun a _ => hA a), ?_⟩
  simp only [sum_apply, he]

def D (T : ℝ) (a i : I) (p : E) := 2 * (- (p 0 + (T+2)) * e i 0 + p 1 * e i 1 +
  p 2 * e i 2 + p 3 * e i 3 - if a = 0 then 0 else e i a)

theorem dd (T : ℝ) (a : I) : Der p i (fun q => den T q a) (D T a i p) := by
  have H : Der p i (fun q => if a = 0 then 0 else 1 - 2*q a)
      (if a = 0 then 0 else 0 - (2 * e i a + p a * 0)) := by
    by_cases h : a = 0
    · simp only [h, ite_true]; exact con 0
    · simp only [h, ite_false]; exact (con 1).sub ((con 2).mul (coord a))
  have R := (((con (c T)).add ((((coord 1).pow 2).add ((coord 2).pow 2)).add ((coord 3).pow 2))).sub
    (((coord 0).add (con (T+2))).pow 2)).add H
  convert R using 1 <;> try rfl
  unfold D
  split <;> norm_num <;> ring

theorem ddD (T : ℝ) (a j : I) : Der p i (D T a j) (2 * met 0 p i j) := by
  have R : Der p i _ _ := (con 2).mul (((((((con (-1)).mul ((coord 0).add (con (T+2)))).mul
    (con (e j 0))).add ((coord 1).mul (con (e j 1)))).add ((coord 2).mul (con (e j 2)))).add
    ((coord 3).mul (con (e j 3)))).sub (con (if a = 0 then 0 else e j a)))
  simp only [neg_one_mul] at R
  convert R using 1 <;> try rfl
  simp [met,g]; ring

theorem dfield (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i a : I) :
    fderiv ℝ (fields T ε) p (e i) a = -ε * (den T p a)⁻¹ ^ 2 * D T a i p := by
  have hn : den T p a ≠ 0 := by linarith [hc.denom p hp a]
  have R := ((con (p:=p) (i:=i) ε).mul ((dd T a).inv hn)).eq
  have F := (hasFDerivAt_apply (𝕜:=ℝ) a (fields T ε p)).comp p
    ((hc.smooth p hp).differentiableAt (by simp)).hasFDerivAt
  have he : d i (fun q => ε * (den T q a)⁻¹) p = fderiv ℝ (fields T ε) p (e i) a := by
    simp only [← div_eq_mul_inv]
    change d i ((fun y : E => y a) ∘ fields T ε) p = _
    rw [d,F.fderiv]; rfl
  rw [← he,R]; ring

abbrev Y (T ε : ℝ) (p : E) (i : I) := fderiv ℝ (fields T ε) p (e i)
def Q (T ε : ℝ) (i : I) (p : E) := dot (fields T ε p) (Y T ε p i)
def W (T ε : ℝ) (p : E) := ε ^ 2 * ∑ a, (den T p a)⁻¹ ^ 3

theorem derU (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i : I) :
    Der p i (seedU T ε) (seedU T ε p ^ 3 / 6 * Q T ε i p) := by
  have h (a : I) : Der p i (fun q => fields T ε q a) (Y T ε p i a) := by
    have F := (hasFDerivAt_apply (𝕜:=ℝ) a (fields T ε p)).comp p
      ((hc.smooth p hp).differentiableAt (by simp)).hasFDerivAt
    exact ⟨_, F, rfl⟩
  have Z : Der p i (fun q => dot (fields T ε q) (fields T ε q)) (2 * Q T ε i p) := by
    unfold Q dot
    rw [Finset.mul_sum]
    refine dsum (F:=fun a q => fields T ε q a * fields T ε q a)
      (X:=fun a => 2 * (fields T ε p a * Y T ε p i a)) (fun a => ?_)
    simpa only [two_mul] using (h a).mul (h a)
  have C : Der p i (fun q => B (fields T ε q)) (-(Q T ε i p)/3) := by
    unfold B
    simp only [div_eq_mul_inv]
    convert (con 1).sub (Z.mul (con (6:ℝ)⁻¹)) using 1 <;> ring
  have hb : 0 < B (fields T ε p) := by linarith [hc.localB p hp]
  have R := (C.sqrt hb.ne').inv (Real.sqrt_pos.2 hb).ne'
  convert R using 1 <;> try rfl
  simp only [seedU,Function.comp_apply,U₀,div_eq_mul_inv,mul_inv_rev]
  ring

theorem du (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i : I) :
    d i (seedU T ε) p = seedU T ε p ^ 3 / 6 * dot (fields T ε p) (fderiv ℝ (fields T ε) p (e i)) :=
  (derU hc p hp i).eq

theorem nearJ (hp : p ∈ J T) : ∀ᶠ q in 𝓝 p, q ∈ J T :=
  (isOpen_lt (continuous_apply (0:I) |>.abs) continuous_const).mem_nhds hp

theorem derQ (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i j : I) :
    Der p i (Q T ε j) (3 * dot (Y T ε p i) (Y T ε p j) - 2 * W T ε p * met 0 p i j) := by
  let F := fun (a : I) (q : E) => -ε ^ 2 * (den T q a)⁻¹ ^ 3 * D T a j q
  have H : Q T ε j =ᶠ[𝓝 p] (fun q => ∑ a, F a q) := by
    filter_upwards [nearJ hp] with q hq
    unfold Q dot Y
    apply Finset.sum_congr rfl
    intro a _
    rw [dfield hc q hq]
    simp only [fields,F,div_eq_mul_inv]; ring
  let X := fun a => 3 * (Y T ε p i a * Y T ε p j a) -
    2 * (ε^2 * (den T p a)⁻¹ ^ 3) * met 0 p i j
  have R (a : I) : Der p i (F a) (X a) := by
    have hn : den T p a ≠ 0 := by linarith [hc.denom p hp a]
    convert ((con (-ε^2)).mul (((dd T a).inv hn).pow 3)).mul (ddD T a j) using 1
    unfold X Y
    rw [dfield hc p hp, dfield hc p hp]
    norm_num; ring
  obtain ⟨A,hA,he⟩ := dsum R
  refine ⟨A,hA.congr_of_eventuallyEq H, ?_⟩
  rw [he]
  simp only [X, W, dot, Finset.sum_sub_distrib, Finset.mul_sum, Finset.sum_mul]

theorem second (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i j : I) :
    d i (d j (seedU T ε)) p = seedU T ε p ^ 5 / 12 * Q T ε i p * Q T ε j p +
      seedU T ε p ^ 3 / 6 * (3 * dot (Y T ε p i) (Y T ε p j) - 2 * W T ε p * met 0 p i j) := by
  have H : d j (seedU T ε) =ᶠ[𝓝 p] (fun q => seedU T ε q ^ 3 * (6:ℝ)⁻¹ * Q T ε j q) := by
    filter_upwards [nearJ hp] with q hq
    rw [(derU hc q hq j).eq, div_eq_mul_inv]
  have R := ((((derU hc p hp i).pow 3).mul (con (6:ℝ)⁻¹)).mul (derQ hc p hp i j)).eq
  unfold d at R
  rw [d]
  rw [H.fderiv_eq,R]
  norm_num; ring


end SeedCalc
namespace Trap
-- COMMON START
def star (u : ℝ) := max 1 (u/2)
def point (X : ℝ → ℝ) (u r : ℝ) : E := ![star u, X (star u), r, 0]
def ray (v : ℝ) : E := ![1,v/2,0,1]
def D2 (w : Scalar) (p k : E) := pair (fun i j => d i (d j w) p) k k
def Dr (w : Scalar) (p : E) := fderiv ℝ w p (radial p)
def seed (T ε : ℝ) : Scalar := U₀ ∘ fields T ε
def F (μ τ A L : ℝ) (p : E) := A * boost τ L (p 0) * weight μ p
def rate (τ L t : ℝ) := L + ((t-τ)⁻¹)^2
def drift (μ v : ℝ) (p : E) := μ * v * p 1 / (2 * Real.sqrt (1 + radiusSq p))

structure Cruise (V X : ℝ → ℝ) (d a v u : ℝ) : Prop where
  span : 1 < u
  speed : 8 < v
  length : d = v*u
  arrival : a = u+1
  time : 1 ≤ star u
  upper : star u ≤ u
  gap : u/2 ≤ a - star u
  xpos : d/4 ≤ X (star u)
  value : V (star u) = v
  flat : HasDerivAt V 0 (star u)

structure WallJet (b : Scalar) (p : E) (v μ : ℝ) : Prop where
  value : b p = v/2
  time : d 0 b p = 0
  axial : d 1 b p = 0
  slope : d 2 b p ≤ -(v*μ)
  lateral : d 3 b p = 0
  bend : 0 ≤ d 0 (d 1 b) p + (v/2) * d 1 (d 1 b) p + d 3 (d 1 b) p
-- COMMON END
section TrapTasks
variable {V X : ℝ → ℝ} {σ R ratio δ D Y a f v s u T ε τ A L μ r : ℝ}
  {U P b w : Scalar} {H : E → Form} {p : E}

-- SCALE: on open cap, actual Einstein factor equals explicit seed + F locally.
theorem scale_jets (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hp : p ∈ slab (T+1/2))
    (μ τ A L : ℝ) :
    let w := scale T ε μ τ A L
    let z := F μ τ A L
    (∀ k : E, D2 w p k = D2 (seed T ε) p k + D2 z p k) ∧
    d 0 w p = d 0 (seed T ε) p + d 0 z p ∧
    Dr w p = Dr (seed T ε) p + Dr z p := by
  have hc := chart_facts hT hε
  have hJ : p ∈ J T := by
    change |p 0| < T+1/2 at hp
    change |p 0| < T+1
    linarith
  have near : ∀ᶠ q in 𝓝 p, q ∈ J T :=
    (isOpen_lt (continuous_apply (0:I) |>.abs) continuous_const).mem_nhds hJ
  have hs (q : E) (hq : q ∈ J T) : ContDiffAt ℝ ∞ (seed T ε) q := by
    have hB : ContDiff ℝ ∞ B := by unfold B dot; fun_prop
    have hb : 0 < B (fields T ε q) := lt_trans (by norm_num) (hc.localB q hq)
    exact (((hB.contDiffAt.comp q (hc.smooth q hq)).sqrt hb.ne').inv (Real.sqrt_pos.mpr hb).ne')
  have hf : ContDiff ℝ ∞ (F μ τ A L) := by
    have hwt : ContDiff ℝ ∞ (weight μ) := by
      have hr : ContDiff ℝ ∞ (fun q => Real.sqrt (1 + radiusSq q)) := by
        apply ContDiff.sqrt
        · unfold radiusSq; fun_prop
        · intro q; unfold radiusSq; positivity
      exact (contDiff_const.mul hr).exp
    have htr : ContDiff ℝ ∞ expNegInvGlue := expNegInvGlue.contDiff
    unfold F boost
    fun_prop
  have hd (i : I) : d i (scale T ε μ τ A L) =ᶠ[𝓝 p]
      fun q => d i (seed T ε) q + d i (F μ τ A L) q := by
    filter_upwards [near] with q hq
    change fderiv ℝ (fun x => seed T ε x + F μ τ A L x) q (e i) = _
    rw [fderiv_fun_add ((hs q hq).differentiableAt (by simp)) (hf.differentiable (by simp) q)]
    rfl
  have hdd (i j : I) : d i (d j (scale T ε μ τ A L)) p =
      d i (d j (seed T ε)) p + d i (d j (F μ τ A L)) p := by
    have aux {g : Scalar} (hg : ContDiffAt ℝ ∞ g p) : DifferentiableAt ℝ (d j g) p :=
      ((hg.fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const).differentiableAt (by simp)
    rw [d, (hd j).fderiv_eq, fderiv_fun_add (aux (hs p hJ)) (aux hf.contDiffAt)]
    rfl
  refine ⟨fun k => ?_, (hd 0).eq_of_nhds, ?_⟩
  · simp only [D2, pair, hdd, add_mul, Finset.sum_add_distrib]
  · change fderiv ℝ (fun x => seed T ε x + F μ τ A L x) p (radial p) = _
    rw [fderiv_fun_add ((hs p hJ).differentiableAt (by simp)) (hf.differentiable (by simp) p)]
    rfl

end TrapTasks

section
variable {V X : ℝ → ℝ} {σ R ratio δ D Y a f v s u : ℝ}

private theorem pgTrapTiming (h : Run V X σ R ratio δ D Y a f v s u) :
    8 < v ∧ 32*Y < D := by
  obtain ⟨hs,ha,hd,hf,_⟩ := h.plan
  have ht := h.duration.trans_le (mul_le_mul_of_nonneg_right h.fast.2
    (show 0 ≤ 2*D by linarith [h.separation]))
  constructor
  · apply lt_of_mul_lt_mul_right _ (show 0 ≤ u by linarith [h.plateau])
    linarith [h.height]
  · linarith [h.arrival]

private theorem pgTrapRamp (h : Run V X σ R ratio δ D Y a f v s u) : X 1 = v/2 := by
  obtain ⟨hs,ha,_,_,hV,_⟩ := h.plan
  have hv : ∀ t ∈ Ioo (0 : ℝ) 1, V t = v * Real.smoothTransition t := by
    intro t ht
    have hu : 1 < u := by linarith [h.plateau]
    have ht' : t-(a+4*Y) ≤ 0 := by linarith [ht.2,h.height]
    rw [hV,Plane.pulse,Plane.pulse,
      Real.smoothTransition.zero_of_nonpos (show t-u ≤ 0 by linarith [ht.2]),
      Real.smoothTransition.zero_of_nonpos ht',
      Real.smoothTransition.zero_of_nonpos (show t-(a+4*Y)-u ≤ 0 by linarith)]
    simp
  let g := fun t => X t - X (1-t)
  have hg : ∀ t ∈ Ioo (0 : ℝ) 1, HasDerivAt g v t := by
    intro t ht
    have ht' : 1-t ∈ Ioo (0 : ℝ) 1 := ⟨by linarith [ht.2],by linarith [ht.1]⟩
    have he : Real.smoothTransition t + Real.smoothTransition (1-t) = 1 := by
      unfold Real.smoothTransition
      rw [sub_sub_cancel,add_comm (expNegInvGlue (1-t)),← add_div,div_self]
      exact (add_pos (expNegInvGlue.pos_of_pos ht.1) (expNegInvGlue.pos_of_pos ht'.1)).ne'
    have hd := (h.motion t).sub ((h.motion (1-t)).comp t ((hasDerivAt_id' t).const_sub 1))
    have he' : V t - V (1-t)*(-1) = v := by
      rw [hv t ht,hv _ ht']
      linear_combination v * he
    rw [he'] at hd
    exact hd
  have hc : Continuous g := by
    have hx := h.smoothX.continuous
    unfold g
    fun_prop
  obtain ⟨t,_,he⟩ := exists_hasDerivAt_eq_slope g (fun _ => v) zero_lt_one hc.continuousOn hg
  simp [g,(h.early 0 le_rfl).1] at he
  linarith

theorem cruise_facts (h : Run V X σ R ratio δ D Y a f v s u) :
    Cruise V X D a v u := by
  obtain ⟨hs,ha,hd,_⟩ := h.plan
  have hu : 1 < u := hs ▸ h.plateau
  have hl : 1 ≤ star u := le_max_left _ _
  have hq : u/2 ≤ star u := le_max_right _ _
  have hr : star u ≤ u := max_le hu.le (by linarith)
  have ht : star u ∈ Icc s u := ⟨hs.trans_le hl,hr⟩
  refine ⟨hu,(pgTrapTiming h).1,hd,ha,hl,hr,?_,?_,h.cruise _ ht,?_⟩
  · rw [ha,star]
    rcases max_choice (1:ℝ) (u/2) with h' | h' <;> rw [h'] <;> linarith
  · have hx : X (star u) = X 1 + v * (star u - 1) := by
      rcases hl.eq_or_lt with ht' | ht'
      · simp [← ht']
      obtain ⟨t,ht'',he⟩ := exists_hasDerivAt_eq_slope X V ht' h.smoothX.continuous.continuousOn
        (fun t _ => h.motion t)
      rw [h.cruise t ⟨by linarith [ht''.1],ht''.2.le.trans hr⟩,eq_div_iff (sub_pos.mpr ht').ne'] at he
      linarith
    rw [hx,pgTrapRamp h,hd]
    nlinarith [h.speed,mul_le_mul_of_nonneg_left (show u/4+1/2 ≤ star u by linarith)
      (show 0 ≤ v by linarith [h.speed])]
  · have hwd : HasDerivWithinAt V 0 (Icc s u) (star u) :=
      (hasDerivAt_const (star u) v).hasDerivWithinAt.congr h.cruise (h.cruise _ ht)
    have hv := h.smoothV.differentiable (by simp) (star u)
    have hd' := hwd.derivWithin (uniqueDiffOn_Icc h.plateau _ ht)
    rw [hv.derivWithin (uniqueDiffOn_Icc h.plateau _ ht)] at hd'
    exact hd' ▸ hv.hasDerivAt

open Real in
private theorem pgTrapRatio (a b : ℝ) (hb : 0 < b) :
    (tanh (a + b) - tanh (a - b)) / (2 * tanh b) =
      cosh b ^ 2 / (sinh a ^ 2 + cosh b ^ 2) := by
  have hc := cosh_pos b
  have hs := sinh_pos_iff.mpr hb
  have hp := cosh_pos (a + b)
  have hm := cosh_pos (a - b)
  have hprod : cosh (a + b) * cosh (a - b) = sinh a ^ 2 + cosh b ^ 2 := by
    rw [cosh_add, cosh_sub, ← sq_sub_sq, mul_pow, mul_pow, cosh_sq a, cosh_sq b]
    ring
  rw [tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh,
    div_sub_div _ _ hp.ne' hm.ne', ← sinh_sub,
    show a + b - (a - b) = 2*b by ring, sinh_two_mul, ← hprod]
  field_simp


open Real in
theorem guard_bound (h : Run V X σ R ratio δ D Y a f v s u) :
    16 < (σ/2) * D := by
  obtain ⟨hv,hD⟩ := pgTrapTiming h
  have hσ := h.width
  have hY := h.height
  have hb := ((h.clocks (X s)).1 s).1.trans_le (min_le_right _ _)
  have hsmall := (le_abs_self _).trans_lt hb
  change V s * Plane.alcShape 1 σ R ((X s - X s)^2 + Y^2 + 0^2) < 1/2 at hsmall
  rw [sub_self,show (0 : ℝ)^2 = 0 by norm_num,zero_add,add_zero] at hsmall
  rw [h.cruise s ⟨le_rfl,h.plateau.le⟩,Plane.alcShape,one_mul,sqrt_sq hY.le,
    mul_add σ, mul_sub σ, pgTrapRatio _ _ (mul_pos hσ h.radius), ← mul_div_assoc,
    div_lt_iff₀ (by positivity)] at hsmall
  by_contra! hn
  have hy : σ*Y < 1 := by nlinarith [mul_lt_mul_of_pos_left hD hσ]
  have hs : sinh (σ*Y) < 2 := by
    rw [sinh_eq]
    linarith [exp_lt_exp.mpr hy,exp_one_lt_d9,exp_pos (-(σ*Y))]
  have hq : sinh (σ*Y)^2 < 4 := by nlinarith [sinh_pos_iff.mpr (mul_pos hσ hY)]
  nlinarith [one_le_cosh (σ*R),mul_lt_mul_of_pos_right hv (sq_pos_of_pos (cosh_pos (σ*R)))]

end


open Real in
private theorem trapHalfRatio (a b : ℝ) (hb : 0 < b) :
    (tanh (a + b) - tanh (a - b)) / (2 * tanh b) =
      cosh b ^ 2 / (sinh a ^ 2 + cosh b ^ 2) := by
  have hc := cosh_pos b
  have hs := sinh_pos_iff.mpr hb
  have hp := cosh_pos (a + b)
  have hm := cosh_pos (a - b)
  have hprod : cosh (a + b) * cosh (a - b) = sinh a ^ 2 + cosh b ^ 2 := by
    rw [cosh_add, cosh_sub, ← sq_sub_sq, mul_pow, mul_pow, cosh_sq a, cosh_sq b]
    ring
  rw [tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh, tanh_eq_sinh_div_cosh,
    div_sub_div _ _ hp.ne' hm.ne', ← sinh_sub,
    show a + b - (a - b) = 2*b by ring, sinh_two_mul, ← hprod]
  field_simp

section
variable {σ R : ℝ}

open Real in
theorem half_radius (hσ : 0 < σ) (hR : 0 < R) :
    ∃ r : ℝ, 0 < r ∧ Plane.alcShape 1 σ R (r^2) = 1/2 ∧
      ContDiffAt ℝ ∞ (Plane.alcShape 1 σ R) (r^2) ∧
      2*r * deriv (Plane.alcShape 1 σ R) (r^2) ≤ -(σ/2) := by
  have hc := cosh_pos (σ * R)
  let r := arsinh (cosh (σ * R)) / σ
  have hr : 0 < r := div_pos (arsinh_pos_iff.mpr hc) hσ
  have hs : sinh (σ * r) = cosh (σ * R) := by
    rw [show σ * r = arsinh (cosh (σ * R)) from mul_div_cancel₀ _ hσ.ne', sinh_arsinh]
  have he : Plane.alcShape 1 σ R = fun x => cosh (σ * R)^2 /
      (sinh (σ * √x)^2 + cosh (σ * R)^2) := by
    funext x
    rw [Plane.alcShape, one_mul, mul_add, mul_sub, trapHalfRatio _ _ (mul_pos hσ hR)]
  rw [he]
  refine ⟨r, hr, ?_, ?_, ?_⟩
  · simp only [sqrt_sq hr.le, hs]
    field_simp
    ring
  · exact contDiffAt_const.div ((((contDiffAt_const.mul
      (contDiffAt_id.sqrt (show r^2 ≠ 0 by positivity))).sinh.pow 2).add contDiffAt_const)) (by dsimp; positivity)
  · have hd := (((hasDerivAt_sqrt (show r^2 ≠ 0 by positivity)).const_mul σ).sinh.pow 2).add_const
      (cosh (σ * R)^2)
    simp only [Pi.pow_apply] at hd
    have hd' := ((hasDerivAt_const (r^2) (cosh (σ * R)^2)).div hd (by dsimp; positivity)).deriv
    change 2*r * deriv ((fun _ : ℝ => cosh (σ * R)^2) / _) (r^2) ≤ -(σ/2)
    rw [hd']
    simp only [zero_mul, zero_sub, Nat.cast_ofNat, show 2 - 1 = (1 : ℕ) by decide,
      pow_one, sqrt_sq hr.le, hs]
    have hl : cosh (σ * R) ≤ cosh (σ * r) := by
      rw [← hs, sinh_eq, cosh_eq]
      linarith [exp_pos (-(σ*r))]
    rw [← two_mul (cosh (σ * R)^2)]
    field_simp
    simpa only [mul_comm r σ] using neg_le_neg hl
end


section
variable {V X : ℝ → ℝ} {σ R ratio δ D Y a f v s u T ε τ A L μ r : ℝ}
  {U P b w : Scalar} {H : E → Form} {p : E}

theorem jet_at (h : Run V X σ R ratio δ D Y a f v s u) (hc : Cruise V X D a v u)
    (hr : 0 < r) (hhalf : Plane.alcShape 1 σ R (r^2) = 1/2)
    (hd : ContDiffAt ℝ ∞ (Plane.alcShape 1 σ R) (r^2))
    (hq : 2*r * deriv (Plane.alcShape 1 σ R) (r^2) ≤ -(σ/2)) :
    WallJet (shift V X σ R) (point X u r) v (σ/2) := by
  let p := point X u r
  let Z := fun q : E => q 1 - X (q 0)
  let Q := fun q : E => Z q ^ 2 + q 2 ^ 2 + q 3 ^ 2
  let S := Plane.alcShape 1 σ R
  have zp : Z p = 0 := sub_self _
  have qp : Q p = r^2 := by simp [Q, p, point, Z]
  have dx (q : E) := (hasFDerivAt_apply (𝕜 := ℝ) 1 q).fun_sub
    ((h.motion (q 0)).comp_hasFDerivAt q (hasFDerivAt_apply (𝕜 := ℝ) 0 q))
  have dq (q : E) := (((dx q).pow 2).fun_add
    ((hasFDerivAt_apply (𝕜 := ℝ) 2 q).pow 2)).fun_add
    ((hasFDerivAt_apply (𝕜 := ℝ) 3 q).pow 2)
  have dv (q : E) := ((h.smoothV.differentiable (by simp) (q 0)).hasDerivAt.comp_hasFDerivAt q
    (hasFDerivAt_apply (𝕜 := ℝ) 0 q))
  have first (q : E) (hs : DifferentiableAt ℝ S (Q q)) (i : I) :
      d i (shift V X σ R) q = V (q 0) * deriv S (Q q) *
        (2 * Z q * (e i 1 - V (q 0) * e i 0) + 2 * q 2 * e i 2 + 2 * q 3 * e i 3) +
        S (Q q) * deriv V (q 0) * e i 0 := by
    have hb := (dv q).fun_mul (hs.hasDerivAt.comp_hasFDerivAt q (dq q))
    refine (congrArg (fun D : E →L[ℝ] ℝ => D (e i)) hb.fderiv).trans ?_
    simp only [add_apply, sub_apply, smul_apply, ContinuousLinearMap.proj_apply,
      smul_eq_mul, Function.comp_apply, nsmul_eq_mul, Nat.cast_ofNat, Nat.reduceSub,
      pow_one, Q, Z]
    ring
  have hp : ContDiffAt ℝ ∞ S (Q p) := qp.symm ▸ hd
  have vp : V (p 0) = v := hc.value
  have fp : deriv V (p 0) = 0 := hc.flat.deriv
  have db (i : I) : d i (shift V X σ R) p = v * deriv S (r^2) * (2 * r * e i 2) := by
    rw [first p (hp.differentiableAt (by simp)), fp, vp, qp, zp]
    simp [show p 2 = r from rfl, show p 3 = 0 from rfl]
  have hv : 0 < v := by linarith [hc.speed]
  change WallJet _ p _ _
  constructor
  · change V (p 0) * Plane.alcShape 1 σ R (Q p) = _
    rw [vp, qp, hhalf]; ring
  · rw [db]; norm_num [e, Pi.single_apply]
  · rw [db]; norm_num [e, Pi.single_apply]
  · rw [db]; simp [e]; unfold S; nlinarith [mul_le_mul_of_nonneg_left hq hv.le]
  · rw [db]; norm_num [e, Pi.single_apply]
  · let C := fun q : E => V (q 0) * deriv S (Q q) * 2
    have he : d 1 (shift V X σ R) =ᶠ[𝓝 p] fun q => C q * Z q := by
      have ht : ContinuousAt Q p := (dq p).continuousAt
      filter_upwards [ht.eventually ((hp.of_le (m := 1) (by simp)).eventually (by simp))] with q hq'
      rw [first q (hq'.differentiableAt (by simp))]
      norm_num [e, Pi.single_apply, C]
      ring
    have ds := (hp.derivWithin (m := ∞) (by simp)).differentiableAt (by simp)
    have dc : DifferentiableAt ℝ C p :=
      ((dv p).differentiableAt.mul (ds.comp p (dq p).differentiableAt)).mul_const 2
    have dd (i : I) : d i (d 1 (shift V X σ R)) p =
        C p * (e i 1 - v * e i 0) := by
      unfold d at *
      rw [he.fderiv_eq, fderiv_fun_mul dc (show DifferentiableAt ℝ Z p from (dx p).differentiableAt),
        zp, zero_smul, add_zero]
      change C p * fderiv ℝ (fun q : E => q 1 - (X ∘ fun y : E => y 0) q) p (e i) = _
      rw [(dx p).fderiv]
      simp [vp]
    rw [dd, dd, dd]
    norm_num [e, Pi.single_apply]
    have hn : deriv S (r^2) ≤ 0 := by
      by_contra! hpos
      have hneg : -(σ/2) < 0 := by linarith [h.width]
      exact (not_lt_of_ge (hq.trans hneg.le)) (by change 0 < 2*r*deriv S (r^2); positivity)
    have hn' : C p ≤ 0 := by
      unfold C
      rw [vp, qp]
      exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos hv.le hn) (by norm_num)
    nlinarith [mul_nonpos_of_nonpos_of_nonneg hn' hv.le]
end


section
variable {b : Scalar} {p : E} {v μ : ℝ}

private theorem raw_dg (hb : ContDiff ℝ ∞ b) (p : E) (i j k : I) :
    d i (g 1 b j k) p = -d i b p *
      (e j 0 * (e k 1 - b p * e k 0) + e k 0 * (e j 1 - b p * e j 0)) := by
  have hd := hb.differentiable (by simp) p
  have h (j : I) := (differentiableAt_const (𝕜 := ℝ) (x := p) (e j 1)).fun_sub
    (hd.fun_mul (differentiableAt_const (e j 0)))
  have hm := (h j).fun_mul (h k)
  have c (r : ℝ) := differentiableAt_const (𝕜 := ℝ) (x := p) r
  unfold g d
  simp only [Pi.one_apply, one_pow, div_one]
  rw [fderiv_fun_add (((c _).fun_add hm).fun_add (c _)) (c _),
    fderiv_fun_add ((c _).fun_add hm) (c _), fderiv_fun_add (c _) hm,
    fderiv_fun_mul (h j) (h k), fderiv_fun_sub (c _) (hd.fun_mul (c _)),
    fderiv_fun_sub (c _) (hd.fun_mul (c _)), fderiv_fun_mul hd (c _), fderiv_fun_mul hd (c _)]
  simp
  ring

-- Normal direction, shifted spatial covector and raised gradient of b.
private def rawN (b : Scalar) (p : E) (k : I) := e k 0 + b p * e k 1
private def rawX (b : Scalar) (p : E) (i : I) := e i 1 - b p * e i 0
private def rawG (b : Scalar) (p : E) (k : I) :=
  -rawN b p k * (d 0 b p + b p * d 1 b p) +
    e k 1 * d 1 b p + e k 2 * d 2 b p + e k 3 * d 3 b p

private theorem raw_e (i j : I) : e i j = if i = j then 1 else 0 := by
  simp [e, Pi.single_apply, eq_comm]

private theorem raw_gamma (hb : ContDiff ℝ ∞ b) (p : E) (k i j : I) :
    gamma 1 b k i j p =
      (d i b p * (rawX b p j * rawN b p k - e j 0 * e k 1) +
       d j b p * (rawX b p i * rawN b p k - e i 0 * e k 1) +
       (e i 0 * rawX b p j + e j 0 * rawX b p i) * rawG b p k) / 2 := by
  simp (config := { decide := true }) only [gamma, Fin.sum_univ_four, raw_dg hb, gi, rawX, rawN, rawG, raw_e, ite_true, ite_false, Pi.one_apply]
  ring

private theorem raw_trace (hb : ContDiff ℝ ∞ b) (i : I) (p : E) :
    ∑ k, gamma 1 b k i k p = 0 := by
  simp (config := { decide := true }) only [Fin.sum_univ_four, raw_gamma hb, rawX, rawN, rawG, raw_e, ite_true, ite_false]
  ring

private theorem raw_pair (hb : ContDiff ℝ ∞ b) (v : ℝ) (k : I) (p : E) :
    pair (fun i j => gamma 1 b k i j p) (ray v) (ray v) =
    (d 0 b p + (v/2)*d 1 b p + d 3 b p) * ((v/2 - b p) * rawN b p k - e k 1) +
    (v/2 - b p) * rawG b p k := by
  norm_num [pair, Fin.sum_univ_four, raw_gamma hb, ray, rawX, e, Pi.single_apply]
  ring

private theorem raw_dd (hb : ContDiff ℝ ∞ b) (i : I) : Differentiable ℝ (d i b) :=
  ((hb.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const).differentiable (by simp)

private theorem raw_diff (hb : ContDiff ℝ ∞ b) (k i j : I) :
    Differentiable ℝ (gamma 1 b k i j) := by
  change E → ℝ at b
  have h := hb.differentiable (by simp)
  have hd := raw_dd hb
  simp_rw [show gamma 1 b k i j = _ from funext (fun p => raw_gamma hb p k i j)]
  unfold rawG rawX rawN
  fun_prop

private theorem raw_ds (f : I → Scalar) (h : ∀ i, Differentiable ℝ (f i)) (k : I) (p : E) :
    d k (fun q => ∑ i, f i q) p = ∑ i, d k (f i) p := by
  unfold d
  rw [fderiv_fun_sum (A := f) (fun i _ => h i p), sum_apply]

private theorem raw_dpair (hb : ContDiff ℝ ∞ b) (p : E) (k : I) (w : E) :
    pair (fun i j => d k (gamma 1 b k i j) p) w w =
      d k (fun q => pair (fun i j => gamma 1 b k i j q) w w) p := by
  have hd (i j : I) : Differentiable ℝ (fun q => gamma 1 b k i j q * w i * w j) :=
    ((raw_diff hb k i j).mul_const _).mul_const _
  have hs (i : I) : Differentiable ℝ (fun q => ∑ j, gamma 1 b k i j q * w i * w j) :=
    Differentiable.fun_sum (fun j _ => hd i j)
  unfold pair
  rw [raw_ds _ hs]
  apply Finset.sum_congr rfl; intro i _
  rw [raw_ds _ (hd i)]
  apply Finset.sum_congr rfl; intro j _
  unfold d
  rw [fderiv_fun_mul ((raw_diff hb k i j p).mul_const _) (differentiableAt_const _),
    fderiv_fun_mul (raw_diff hb k i j p) (differentiableAt_const _)]
  simp [mul_comm, mul_left_comm]

-- Differentiate the contraction with ray v held fixed; only then use the wall jet.
private theorem raw_dvalue (hb : ContDiff ℝ ∞ b) (hj : WallJet b p v μ) (k : I) :
    pair (fun i j => d k (gamma 1 b k i j) p) (ray v) (ray v) =
      -(d k (d 0 b) p + (v/2)*d k (d 1 b) p + d k (d 3 b) p) * e k 1 -
      d k b p * (e k 2 * d 2 b p) := by
  rw [raw_dpair hb]
  simp_rw [raw_pair hb]
  have h := hb.differentiable (by simp) p
  have hd (i : I) := raw_dd hb i p
  have c (r : ℝ) := differentiableAt_const (𝕜 := ℝ) (x := p) r
  have hn : DifferentiableAt ℝ (fun q => rawN b q k) p := (c _).fun_add (h.fun_mul (c _))
  have hg : DifferentiableAt ℝ (fun q => rawG b q k) p :=
    (((hn.neg.fun_mul ((hd 0).fun_add (h.fun_mul (hd 1)))).fun_add
      ((c _).fun_mul (hd 1))).fun_add ((c _).fun_mul (hd 2))).fun_add ((c _).fun_mul (hd 3))
  have hK := ((hd 0).fun_add ((c (v/2)).fun_mul (hd 1))).fun_add (hd 3)
  have hx := (c (v/2)).fun_sub h
  have hM := (hx.fun_mul hn).fun_sub (c (e k 1))
  rw [d, fderiv_fun_add (hK.fun_mul hM) (hx.fun_mul hg), fderiv_fun_mul hK hM,
    fderiv_fun_mul hx hg, fderiv_fun_sub (c _) h,
    fderiv_fun_add ((hd 0).fun_add ((c _).fun_mul (hd 1))) (hd 3),
    fderiv_fun_add (hd 0) ((c _).fun_mul (hd 1)), fderiv_fun_mul (c _) (hd 1)]
  simp [ hj.time, hj.axial, hj.lateral, hj.value, rawG]
  unfold d
  ring

private theorem raw_ric (hb : ContDiff ℝ ∞ b) (p : E) (i j : I) :
    ric 1 b i j p = (∑ k, d k (gamma 1 b k i j) p) -
      ∑ k, ∑ l, gamma 1 b k j l p * gamma 1 b l i k p := by
  have zero : (fun q => ∑ k, gamma 1 b k i k q) = fun _ => 0 := funext (raw_trace hb i)
  have hd : ∑ k, d j (gamma 1 b k i k) p = 0 := by
    rw [← raw_ds (fun k => gamma 1 b k i k) (fun k => raw_diff hb k i k), zero]
    simp [d]
  have hs (k l : I) : gamma 1 b k k l p = gamma 1 b k l k p := by
    rw [raw_gamma hb, raw_gamma hb]; ring
  have hq : ∑ k, ∑ l, gamma 1 b k k l p * gamma 1 b l i j p = 0 := by
    rw [Finset.sum_comm]
    simp_rw [hs, ← Finset.sum_mul, raw_trace hb]
    simp
  simp only [ric, Finset.sum_add_distrib, Finset.sum_sub_distrib, hq, hd]
  ring

private theorem raw_split (hb : ContDiff ℝ ∞ b) (p w : E) :
    pair (fun i j => ric 1 b i j p) w w =
      (∑ k, pair (fun i j => d k (gamma 1 b k i j) p) w w) -
        ∑ k, ∑ l, (∑ j, gamma 1 b k j l p * w j) * (∑ i, gamma 1 b l i k p * w i) := by
  have pp (M : I → Form) : pair (fun i j => ∑ k, M k i j) w w = ∑ k, pair (M k) w w := by
    simp only [pair, Finset.sum_mul]
    rw [Finset.sum_comm (f := fun k i => ∑ j, M k i j * w i * w j)]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm
  have ps (M N : Form) : pair (fun i j => M i j - N i j) w w = pair M w w - pair N w w := by
    simp only [pair, sub_mul, Finset.sum_sub_distrib]
  simp_rw [raw_ric hb, ps]
  rw [pp (fun k i j => d k (gamma 1 b k i j) p),
      pp (fun k i j => ∑ l, gamma 1 b k j l p * gamma 1 b l i k p)]
  congr 1
  apply Finset.sum_congr rfl; intro k _
  rw [pp (fun l i j => gamma 1 b k j l p * gamma 1 b l i k p)]
  apply Finset.sum_congr rfl; intro l _
  rw [Finset.mul_sum]
  unfold pair
  apply Finset.sum_congr rfl; intro i _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl; intro j _
  ring

-- Trace of the square of the connection matrix contracted once with ray v.
private theorem raw_quad (hb : ContDiff ℝ ∞ b) (hj : WallJet b p v μ) :
    ∑ k, ∑ l, (∑ j, gamma 1 b k j l p * ray v j) * (∑ i, gamma 1 b l i k p * ray v i) =
      -(d 2 b p)^2 / 2 := by
  have Q (k l : I) : ∑ j, gamma 1 b k j l p * ray v j =
      (e k 2 * rawX b p l - e k 1 * e l 2) * d 2 b p / 2 := by
    have hm : d l b p = e l 2 * d 2 b p := by
      fin_cases l <;> norm_num [e, Pi.single_apply, hj.time, hj.axial, hj.lateral]
    simp (config := { decide := true }) only [Fin.sum_univ_four, raw_gamma hb, rawX, rawG,
      hj.value, hj.axial, hj.lateral, hj.time, hm, show ray v 0 = 1 from rfl,
      show ray v 1 = v/2 from rfl, show ray v 2 = 0 from rfl, show ray v 3 = 1 from rfl,
      raw_e, ite_true, ite_false]
    ring
  simp_rw [Q]
  norm_num [Fin.sum_univ_four, rawX, e, Pi.single_apply]
  ring

theorem raw_ray (hb : ContDiff ℝ ∞ b) (hv : 0 < v) (hμ : 0 < μ) (hj : WallJet b p v μ) :
    pair (fun i j => ric 1 b i j p) (ray v) (ray v) ≤ -(v*μ)^2 / 2 ∧
    ∀ l, pair (fun i j => gamma 1 b l i j p) (ray v) (ray v) = 0 := by
  constructor
  · have comm (i j : I) : d i (d j b) p = d j (d i b) p := by
      have hd := (hb.fderiv_right (m := ∞) (by simp)).differentiable (by simp) p
      have h (i j : I) : d i (d j b) p = fderiv ℝ (fderiv ℝ b) p (e i) (e j) := by
        unfold d
        rw [fderiv_clm_apply hd (differentiableAt_const (e j))]
        simp
      rw [h, h]; exact hb.contDiffAt.isSymmSndFDerivAt (by simp) _ _
    rw [raw_split hb, raw_quad hb hj]
    simp_rw [raw_dvalue hb hj]
    norm_num [Fin.sum_univ_four, e, Pi.single_apply]
    rw [comm 1 0, comm 1 3]
    have hs := pow_le_pow_left₀ (mul_pos hv hμ).le (le_neg.mpr hj.slope) 2
    linarith only [hs, hj.bend]
  · intro l
    rw [raw_pair hb]
    simp [hj.time, hj.axial, hj.lateral, hj.value]

end


section
variable {σ v T ε τ A L : ℝ} {U P b : Scalar} {H : E → Form} {p : E}

private theorem ray_hess (w : Scalar) (k : E)
    (hg : ∀ l, pair (fun i j => gamma 1 b l i j p) k k = 0) :
    pair (hess b w p) k k = D2 w p k := by
  have h : pair (fun i j => ∑ l, gamma 1 b l i j p * d l w p) k k =
      ∑ l, pair (fun i j => gamma 1 b l i j p) k k * d l w p := by
    unfold pair
    simp only [Finset.sum_mul]
    rw [Finset.sum_comm (f := fun l i => ∑ j, gamma 1 b l i j p * k i * k j * d l w p)]
    apply Finset.sum_congr rfl; intro i _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro l _; apply Finset.sum_congr rfl; intro j _; ring
  simp_rw [hg, zero_mul, Finset.sum_const_zero] at h
  unfold pair at h
  simp only [pair, hess, D2, sub_mul, Finset.sum_sub_distrib, h, sub_zero]

theorem ray_lower (hb : ContDiff ℝ ∞ b) (hv : 0 < v) (hσ : 0 < σ)
    (hj : WallJet b p v (σ/2)) (he : Exact T ε σ τ A L b U P H) (hp : p ∈ slab (T+1/2)) :
    (v*(σ/2))^2 / 4 * scale T ε (σ/2) τ A L p < D2 (scale T ε (σ/2) τ A L) p (ray v) := by
  obtain ⟨_, _, hr, hall⟩ := he
  have hx := hall p hp
  let w := U ∘ fields T ε
  have hw : 0 < w p := lt_of_lt_of_le zero_lt_one (hr.positive _)
  have hd : ContDiffAt ℝ ∞ w p := hr.smoothU.contDiffAt.comp p hx.smooth
  have heq : w =ᶠ[𝓝 p] scale T ε (σ/2) τ A L := by
    have ho : IsOpen (slab (T+1/2)) := isOpen_lt (by fun_prop) continuous_const
    filter_upwards [ho.mem_nhds hp] with q hq using (hall q hq).coupling
  have h2 : D2 w p (ray v) = D2 (scale T ε (σ/2) τ A L) p (ray v) := by
    have hf (j : I) : d j w =ᶠ[𝓝 p] d j (scale T ε (σ/2) τ A L) :=
      heq.fderiv.fun_comp (fun L : E →L[ℝ] ℝ => L (e j))
    unfold D2; congr 1; funext i j
    exact congrArg (fun L : E →L[ℝ] ℝ => L (e i)) (hf j).fderiv_eq
  rw [← heq.eq_of_nhds, ← h2]
  obtain ⟨hraw, hg⟩ := raw_ray hb hv (by positivity) hj
  have hn : pair (fun i j => g w b i j p) (ray v) (ray v) = 0 := by
    norm_num [pair, Fin.sum_univ_four, g, e, Pi.single_apply, hj.value, ray]; ring
  let M := pull (H (fields T ε p)) (fderiv ℝ (fields T ε) p)
  have hm : 0 < pair M (ray v) (ray v) := by
    unfold M; rw [pull_pair]; apply hx.kinetic
    intro h; have he := congrFun h 0; norm_num [ray] at he
  let c := potential b w 0 p - P (fields T ε p)
  have hM (i j : I) : M i j = ric 1 b i j p + (2 / w p) * hess b w p i j + c * g w b i j p := by
    have hh : ric w b i j p = M i j + P (fields T ε p) * g w b i j p := hx.einstein i j
    rw [conformal_ric hb 0 p hd hw] at hh
    simp only [kineticForm, curv, Pi.zero_apply, zero_mul, add_zero] at hh
    unfold c; linear_combination -hh
  have hc : pair M (ray v) (ray v) = pair (fun i j => ric 1 b i j p) (ray v) (ray v) +
      (2 / w p) * pair (hess b w p) (ray v) (ray v) + c * pair (fun i j => g w b i j p) (ray v) (ray v) := by
    simp only [pair, hM, add_mul, mul_assoc, Finset.sum_add_distrib, Finset.mul_sum]
  rw [hc, ray_hess w _ hg, hn, mul_zero, add_zero] at hm
  have hpos := mul_pos hw hm
  rw [mul_add, ← mul_assoc (w p) (2 / w p), mul_div_cancel₀ _ hw.ne'] at hpos
  linarith only [hpos, mul_le_mul_of_nonneg_left hraw hw.le]

end



section
variable {p : E} {w b : Scalar}

theorem normals (hp : 0 < Real.sqrt (radiusSq p)) (hw : 0 < w p) (hb : b p = 0) :
    0 < observer w b p 0 ∧ metric w b p (observer w b p) (observer w b p) = -1 ∧
    metric w b p (normal w b 1 p) (normal w b (-1) p) = -2 ∧
    ∀ η : ℝ, η = 1 ∨ η = -1 → let k := normal w b η p
      metric w b p k k = 0 ∧ metric w b p k (observer w b p) = -1 ∧
      (∀ x, tangent p x → metric w b p k x = 0) := by
  have hr : dot (radial p) (radial p) = 1 := by
    have hs : Real.sqrt (radiusSq p) ^ 2 = p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2 :=
      Real.sq_sqrt (by unfold radiusSq; positivity)
    simp [dot, radial, Fin.sum_univ_four]
    field_simp
    nlinarith only [hs]
  have hform (η : ℝ) (x : E) : metric w b p (normal w b η p) x =
      (-x 0 + η * dot (radial p) x) / w p := by
    simp [metric, pair, g, normal, observer, hb, dot, e, Pi.single_apply,
      Fin.sum_univ_four, show radial p 0 = 0 by simp [radial]]
    field_simp
    ring
  have hpair (η θ : ℝ) : metric w b p (normal w b η p) (normal w b θ p) = -1 + η * θ := by
    have hd : dot (radial p) (normal w b θ p) = θ * w p * dot (radial p) (radial p) := by
      simp [dot, normal, observer, hb, Fin.sum_univ_four, show radial p 0 = 0 by simp [radial]]
      ring
    rw [hform, hd, hr]
    simp [normal, observer, radial]
    field_simp
  have ho : observer w b p = normal w b 0 p := by simp [normal]
  refine ⟨by simpa [observer] using hw, ?_, ?_, ?_⟩
  · rw [ho, hpair]; norm_num
  · rw [hpair]; norm_num
  · intro η hη
    dsimp only
    refine ⟨?_, ?_, ?_⟩
    · rw [hpair]
      rcases hη with rfl | rfl <;> norm_num
    · rw [ho, hpair]; ring
    · intro x hx
      rw [hform, hx.1, hx.2]
      simp

end


section ScreenTrace
variable {p : E} {b w : Scalar}

private theorem scrDb (hb : ContDiff ℝ ∞ b) (hoff : ∀ q : E, q 0 = p 0 → b q = 0)
    {i : I} (hi : i ≠ 0) : d i b p = 0 := by
  have hc : HasDerivAt (fun t : ℝ => p + t • e i) (e i) 0 := by
    simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const (e i)).const_add p
  have h := (((hb.differentiable (by simp)) (p + (0 : ℝ) • e i)).hasFDerivAt.comp_hasDerivAt 0 hc)
  have h0 : b ∘ (fun t : ℝ => p + t • e i) = fun _ => 0 := by
    funext t
    apply hoff
    simp [e, Ne.symm hi]
  simpa [d, h0] using h.deriv.symm

private theorem scrDg (hw : ContDiffAt ℝ ∞ w p) (hw0 : 0 < w p) (hb : ContDiff ℝ ∞ b)
    (hoff : ∀ q : E, q 0 = p 0 → b q = 0) {i j l : I} (hj : j ≠ 0) (h : i ≠ 0 ∨ l ≠ 0) :
    d i (g w b j l) p = -2 * e j l * d i w p / w p ^ 3 := by
  have hg : g w b j l = fun q => (e j l - b q * (e j 1 * e l 0)) * (w q ^ 2)⁻¹ := by
    funext q
    fin_cases j
    · exact (hj rfl).elim
    all_goals fin_cases l <;> simp [g, e, div_eq_mul_inv]
  have hd : d i b p * e l 0 = 0 := by
    rcases h with hi | hl
    · rw [scrDb hb hoff hi, zero_mul]
    · simp [e, Ne.symm hl]
  have hn := (hasFDerivAt_const (𝕜 := ℝ) (e j l) p).fun_sub
    ((hb.differentiable (by simp) p).hasFDerivAt.mul_const (e j 1 * e l 0))
  have ht := (hasDerivAt_inv (pow_ne_zero 2 hw0.ne')).comp_hasFDerivAt p
    ((hw.differentiableAt (by simp)).hasFDerivAt.pow 2)
  rw [hg, d]
  erw [(hn.fun_mul ht).fderiv]
  unfold d at hd ⊢
  simp [hoff p rfl]
  field_simp
  ring_nf
  grind

private def scrA (w : Scalar) (η : ℝ) (q : E) := η / (Real.sqrt (radiusSq q) * w q)

private theorem scrCo (w b : Scalar) (η : ℝ) {j : I} (hj : j ≠ 0) :
    conormal w b η j = fun q => scrA w η q * q j := by
  funext q
  by_cases h : w q = 0
  · simp [conormal, metric, pair, g, scrA, h]
  fin_cases j
  · exact (hj rfl).elim
  all_goals
    simp [conormal, metric, pair, g, normal, observer, e, Pi.single_apply, Fin.sum_univ_four,
      radial, scrA, div_eq_mul_inv]
    field_simp
    all_goals ring

private theorem scrDco (hp : 0 < Real.sqrt (radiusSq p)) (hw : ContDiffAt ℝ ∞ w p)
    (hw0 : 0 < w p) (b : Scalar) (η : ℝ) (i : I) {j : I} (hj : j ≠ 0) :
    d i (conormal w b η j) p = scrA w η p * e i j +
      d i (scrA w η) p * Real.sqrt (radiusSq p) * radial p j := by
  have hr : DifferentiableAt ℝ radiusSq p := by unfold radiusSq; fun_prop
  have ha : DifferentiableAt ℝ (scrA w η) p :=
by
      unfold scrA
      simp only [div_eq_mul_inv]
      have hn := (hr.sqrt (Real.sqrt_pos.mp hp).ne').fun_mul (hw.differentiableAt (by simp))
      exact (differentiableAt_const η).fun_mul (hn.inv (mul_ne_zero hp.ne' hw0.ne'))
  rw [scrCo w b η hj, d, (ha.hasFDerivAt.fun_mul (hasFDerivAt_apply j p)).fderiv]
  simp [d, radial, hj]
  field_simp

private theorem scrRaise (hw0 : 0 < w p) (hb0 : b p = 0) (η : ℝ) (l : I) :
    (∑ k, gi w b k l p * conormal w b η k p) = normal w b η p l := by
  fin_cases l <;> simp [gi, conormal, metric, g, pair, Fin.sum_univ_four, e, hb0, hw0.ne']
  field_simp

private theorem scrGamma (hw : ContDiffAt ℝ ∞ w p) (hw0 : 0 < w p) (hb : ContDiff ℝ ∞ b)
    (hoff : ∀ q : E, q 0 = p 0 → b q = 0) (η : ℝ) {i j : I} (hi : i ≠ 0) (hj : j ≠ 0) :
    (∑ k, gamma w b k i j p * conormal w b η k p) =
    (-η * radial p j * d i w p - η * radial p i * d j w p +
      e i j * (d 0 w p + η * Dr w p)) / w p ^ 2 := by
  have hn (l : I) (hl : l ≠ 0) : normal w b η p l = η * w p * radial p l := by
    fin_cases l
    · exact (hl rfl).elim
    all_goals simp [normal, observer, hoff p rfl]
  have ht : (∑ l, normal w b η p l * d l w p) = w p * (d 0 w p + η * Dr w p) := by
    have he : radial p = ∑ l, radial p l • e l := by
      ext a
      simp [e, Pi.single_apply, Finset.sum_apply]
    unfold Dr
    rw [he, map_sum]
    simp only [Fin.sum_univ_four, map_smul, smul_eq_mul, d, hn 1 (by decide), hn 2 (by decide),
      hn 3 (by decide)]
    have hn0 : normal w b η p 0 = w p := by simp [normal, observer, radial]
    rw [hn0, show radial p 0 = 0 by simp [radial]]
    ring
  unfold gamma
  simp only [div_mul_eq_mul_div, ← Finset.sum_div, Finset.sum_mul]
  rw [Finset.sum_comm]
  simp only [mul_right_comm (gi w b _ _ p) _ (conormal w b η _ p), ← Finset.sum_mul,
    scrRaise hw0 (hoff p rfl) η, scrDg hw hw0 hb hoff hj (Or.inl hi),
    scrDg hw hw0 hb hoff hi (Or.inl hj), scrDg hw hw0 hb hoff hi (Or.inr hj)]
  simp only [mul_sub, mul_add, mul_div_assoc', ← Finset.sum_div,
    Finset.sum_sub_distrib, Finset.sum_add_distrib]

  have hs (x : I) (a : ℝ) : (∑ l, normal w b η p l * (-2 * e x l * a)) =
      -2 * normal w b η p x * a := by
    rw [Finset.sum_eq_single_of_mem x (Finset.mem_univ _)]
    · simp [e]; ring
    · intro l _ hl
      simp [e, hl]
  have hs' : (∑ l, normal w b η p l * (-2 * e i j * d l w p)) =
      -2 * e i j * (w p * (d 0 w p + η * Dr w p)) := by
    rw [← ht, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro l _
    ring
  rw [hs, hs, hs', hn j hj, hn i hi]
  field_simp
  ring

private def scrP (p : E) (i j : I) := e i j - e i 0 * e j 0 - radial p i * radial p j

private theorem scrScreen (hb0 : b p = 0) (w : Scalar) (i j : I) :
    screen w b p i j = w p ^ 2 * scrP p i j := by
  fin_cases i <;> fin_cases j <;>
    simp [screen, gi, normal, observer, hb0, e, scrP, radial] <;> ring

private theorem scrUnit (hp : 0 < Real.sqrt (radiusSq p)) :
    radial p 1 ^ 2 + radial p 2 ^ 2 + radial p 3 ^ 2 = 1 := by
  simp [radial, div_pow, ← add_div, Real.sq_sqrt (Real.sqrt_pos.mp hp).le]
  exact div_self (Real.sqrt_pos.mp hp).ne'

private theorem scrRad (hp : 0 < Real.sqrt (radiusSq p)) (i : I) :
    (∑ j, scrP p i j * radial p j) = 0 := by
  have h := scrUnit hp
  have h0 : radial p 0 = 0 := by simp [radial]
  fin_cases i <;> simp [scrP, e, Fin.sum_univ_four, h0]
  · linear_combination -radial p 1 * h
  · linear_combination -radial p 2 * h
  · linear_combination -radial p 3 * h

private theorem scrRank (hp : 0 < Real.sqrt (radiusSq p)) :
    (∑ i, ∑ j, scrP p i j * e i j) = 2 := by
  have h0 : radial p 0 = 0 := by simp [radial]
  simp [scrP, e, Fin.sum_univ_four, h0]
  linear_combination -scrUnit hp

private theorem scrContract (hp : 0 < Real.sqrt (radiusSq p)) (C : ℝ) (X Y : E) :
    (∑ i, ∑ j, scrP p i j * (C * e i j + X i * radial p j + Y j * radial p i)) = 2 * C := by
  have hz (Z : E) : (∑ i, ∑ j, scrP p i j * (Z i * radial p j)) = 0 := by
    apply Finset.sum_eq_zero
    intro i _
    simp only [mul_left_comm (scrP p i _) (Z i), ← Finset.mul_sum, scrRad hp, mul_zero]
  have ht : (∑ i, ∑ j, scrP p i j * (Y j * radial p i)) = 0 := by
    have hs (i j : I) : scrP p i j = scrP p j i := by
      simp only [scrP, e, Pi.single_apply, eq_comm, mul_comm]
    rw [Finset.sum_comm]
    convert hz Y using 1
    exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by rw [hs i j]
  simp only [mul_add, Finset.sum_add_distrib, hz, ht, add_zero,
    mul_left_comm (scrP p _ _) C, ← Finset.mul_sum, scrRank hp]
  rw [mul_comm C]

theorem screen_trace (hp : 0 < Real.sqrt (radiusSq p)) (hw : ContDiffAt ℝ ∞ w p)
    (hw0 : 0 < w p) (hb : ContDiff ℝ ∞ b) (hoff : ∀ q : E, q 0 = p 0 → b q = 0)
    (η : ℝ) (hη : η = 1 ∨ η = -1) :
    expansion w b η p = 2 * (η * w p / Real.sqrt (radiusSq p) - d 0 w p - η * Dr w p) := by
  clear hη -- The trace formula holds for every radial coefficient.
  let C := η * w p / Real.sqrt (radiusSq p) - d 0 w p - η * Dr w p
  let X : E := fun i => w p ^ 2 * d i (scrA w η) p * Real.sqrt (radiusSq p) + η * d i w p
  let Y : E := fun j => η * d j w p
  rw [← scrContract hp C X Y]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [scrScreen (hoff p rfl)]
  by_cases hi : i = 0
  · subst i; simp [scrP, radial, e, Pi.single_apply, eq_comm]
  by_cases hj : j = 0
  · subst j; simp [scrP, radial, e, Pi.single_apply]
  rw [scrDco hp hw hw0 b η i hj, scrGamma hw hw0 hb hoff η hi hj]
  unfold C X Y scrA
  field_simp
  ring

end ScreenTrace


section BoostJetProof
variable {μ τ A L : ℝ} {p : E}

namespace BoostJets

def R (p : E) := Real.sqrt (1 + radiusSq p)
def sp (p k : E) := p 1 * k 1 + p 2 * k 2 + p 3 * k 3
def exponent (μ τ L : ℝ) (p : E) := L * (p 0 - τ) - (p 0 - τ)⁻¹ - μ * R p
def logRate (μ τ L : ℝ) (k p : E) := rate τ L (p 0) * k 0 - μ * sp p k * (R p)⁻¹

theorem rq (p : E) : 0 < 1 + radiusSq p := by unfold radiusSq; positivity

theorem rp (p : E) : 0 < R p := Real.sqrt_pos.mpr (rq p)

theorem pos (μ L : ℝ) (hA : 0 < A) (ht : τ < p 0) : 0 < F μ τ A L p := by
  simp only [F, boost, expNegInvGlue, ite_eq_right (not_le.mpr (sub_pos.mpr ht)), weight]
  positivity

theorem near (μ A L : ℝ) (ht : τ < p 0) :
    F μ τ A L =ᶠ[𝓝 p] fun q => A * Real.exp (exponent μ τ L q) := by
  filter_upwards [(continuous_apply (0 : I)).continuousAt.eventually (lt_mem_nhds ht)] with q hq
  simp only [F, boost, expNegInvGlue, ite_eq_right (not_le.mpr (sub_pos.mpr hq)), weight]
  simp only [exponent, R, sub_eq_add_neg, Real.exp_add, neg_mul, mul_assoc]

theorem smooth (μ A L : ℝ) (ht : τ < p 0) : ContDiffAt ℝ ∞ (F μ τ A L) p := by
  apply ContDiffAt.congr_of_eventuallyEq _ (near μ A L ht)
  have hR : ContDiffAt ℝ ∞ R p := by
    apply ContDiffAt.sqrt (f := fun q => 1 + radiusSq q) _ (rq p).ne'
    unfold radiusSq
    fun_prop
  have h := (sub_pos.mpr ht).ne'
  unfold exponent
  fun_prop (disch := assumption)

theorem d2 {w : Scalar} (hw : ContDiffAt ℝ ∞ w p) (k : E) :
    D2 w p k = fderiv ℝ (fun q => fderiv ℝ w q k) p k := by
  have h : DifferentiableAt ℝ (fderiv ℝ w) p :=
    (hw.fderiv_right (m := ∞) (by simp)).differentiableAt (by simp)
  have h' (l m : E) : fderiv ℝ (fun q => fderiv ℝ w q l) p m =
      fderiv ℝ (fderiv ℝ w) p m l := by
    rw [fderiv_clm_apply h (differentiableAt_const l)]
    simp
  have hk : k = ∑ i, k i • e i := by
    ext j
    simp [Finset.sum_apply, e, Pi.single_apply]
  unfold D2 pair d
  simp only [h']
  rw [Finset.sum_comm]
  conv_rhs => rw [hk]
  simp only [map_sum, map_smul, sum_apply, smul_apply, smul_eq_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem dR (p k : E) : fderiv ℝ R p k = sp p k * (R p)⁻¹ := by
  have h (j : I) := (hasFDerivAt_apply (𝕜 := ℝ) j p).pow 2
  have hd : fderiv ℝ R p = _ := (((hasFDerivAt_const (𝕜 := ℝ) (1 : ℝ) p).fun_add
    (((h 1).fun_add (h 2)).fun_add (h 3))).sqrt (rq p).ne').fderiv
  rw [hd]
  simp only [smul_apply, add_apply, ContinuousLinearMap.proj_apply, smul_eq_mul,
    nsmul_eq_mul, Nat.cast_ofNat, Nat.reduceSub, pow_one, zero_add, radiusSq, R, sp]
  ring

theorem diffR (p : E) : DifferentiableAt ℝ R p := by
  apply DifferentiableAt.sqrt (f := fun q => 1 + radiusSq q) _ (rq p).ne'
  unfold radiusSq
  fun_prop

theorem dF (μ A L : ℝ) (ht : τ < p 0) (k : E) :
    fderiv ℝ (F μ τ A L) p k = F μ τ A L p * logRate μ τ L k p := by
  have hx := (hasFDerivAt_apply (𝕜 := ℝ) (0 : I) p).sub_const τ
  have hi := (hasDerivAt_inv (sub_pos.mpr ht).ne').comp_hasFDerivAt p hx
  have hg : fderiv ℝ (F μ τ A L) p = _ :=
    (((((hx.const_mul L).fun_sub hi).fun_sub ((diffR p).hasFDerivAt.const_mul μ)).exp.const_mul A).congr_of_eventuallyEq
      (near μ A L ht)).fderiv
  rw [hg, (near μ A L ht).eq_of_nhds]
  simp only [smul_apply, sub_apply, ContinuousLinearMap.proj_apply, smul_eq_mul,
    Function.comp_apply, logRate, rate, exponent, dR, inv_pow]
  ring

theorem dlogRate (μ L : ℝ) (ht : τ < p 0) (k : E) :
    DifferentiableAt ℝ (logRate μ τ L k) p ∧
    fderiv ℝ (logRate μ τ L k) p k = -2 * ((p 0 - τ)⁻¹)^3 * (k 0)^2 -
      μ * (sp k k * R p ^ 2 - sp p k ^ 2) / R p ^ 3 := by
  have hx := (hasFDerivAt_apply (𝕜 := ℝ) (0 : I) p).sub_const τ
  have hi := (hasDerivAt_inv (sub_pos.mpr ht).ne').comp_hasFDerivAt p hx
  have hk := ((hasFDerivAt_const (𝕜 := ℝ) L p).fun_add (hi.pow 2)).mul_const (k 0)
  have hj (j : I) := (hasFDerivAt_apply (𝕜 := ℝ) j p).mul_const (k j)
  have hsp := (((hj 1).fun_add (hj 2)).fun_add (hj 3)).const_mul μ
  have hr := (hasDerivAt_inv (rp p).ne').comp_hasFDerivAt p (diffR p).hasFDerivAt
  have hd := hk.fun_sub (hsp.fun_mul hr)
  refine ⟨hd.differentiableAt, ?_⟩
  have hh : fderiv ℝ (logRate μ τ L k) p = _ := hd.fderiv
  rw [hh]
  simp only [smul_apply, sub_apply, add_apply, ContinuousLinearMap.proj_apply, smul_eq_mul,
    nsmul_eq_mul, Nat.cast_ofNat, Nat.reduceSub, pow_one, zero_add, Function.comp_apply, dR, sp]
  have hp := rp p
  field_simp
  ring

theorem concave (hμ : 0 < μ) (ht : τ < p 0) (L : ℝ) (k : E) :
    fderiv ℝ (logRate μ τ L k) p k ≤ 0 := by
  have hsp : 0 ≤ sp k k * R p ^ 2 - sp p k ^ 2 := by
    rw [show R p ^ 2 = 1 + radiusSq p from Real.sq_sqrt (rq p).le]
    calc
      0 ≤ k 1 ^ 2 + k 2 ^ 2 + k 3 ^ 2 + (p 1 * k 2 - p 2 * k 1)^2 +
          (p 1 * k 3 - p 3 * k 1)^2 + (p 2 * k 3 - p 3 * k 2)^2 := by positivity
      _ = _ := by unfold sp radiusSq; ring
  rw [(dlogRate μ L ht k).2]
  have ht' := sub_pos.mpr ht
  have hr := rp p
  exact sub_nonpos.mpr (le_trans (mul_nonpos_of_nonpos_of_nonneg
    (mul_nonpos_of_nonpos_of_nonneg (by norm_num) (by positivity)) (sq_nonneg _)) (by positivity))

end BoostJets

open BoostJets

theorem F_ray (hμ : 0 < μ) (hA : 0 < A) (ht : τ < p 0) (hp3 : p 3 = 0) (L v : ℝ) :
    D2 (F μ τ A L) p (ray v) ≤ F μ τ A L p * (rate τ L (p 0) - drift μ v p)^2 := by
  have h := smooth μ A L ht
  have he : (fun q => fderiv ℝ (F μ τ A L) q (ray v)) =ᶠ[𝓝 p]
      fun q => F μ τ A L q * logRate μ τ L (ray v) q := by
    filter_upwards [(continuous_apply (0 : I)).continuousAt.eventually (lt_mem_nhds ht)] with q hq
    exact dF μ A L hq (ray v)
  have hk : logRate μ τ L (ray v) p = rate τ L (p 0) - drift μ v p := by
    simp [logRate, drift, sp, R, ray, hp3, div_eq_mul_inv]
    ring
  rw [d2 h, he.fderiv_eq, fderiv_fun_mul (h.differentiableAt (by simp)) (dlogRate μ L ht (ray v)).1,
    add_apply, smul_apply, smul_apply, smul_eq_mul, smul_eq_mul, dF μ A L ht, hk]
  apply le_trans (add_le_of_nonpos_left (mul_nonpos_of_nonneg_of_nonpos
    (pos μ L hA ht).le (concave hμ ht L (ray v))))
  exact le_of_eq (by ring)

theorem F_slice (hμ : 0 < μ) (hA : 0 < A) (ht : τ < p 0) (L : ℝ)
    (hp : 0 < Real.sqrt (radiusSq p)) :
    L * F μ τ A L p ≤ d 0 (F μ τ A L) p ∧ |Dr (F μ τ A L) p| ≤ μ * F μ τ A L p := by
  have hf := pos μ L hA ht
  constructor
  · unfold d
    rw [dF μ A L ht, mul_comm L]
    apply mul_le_mul_of_nonneg_left _ hf.le
    simpa [logRate, sp, e, Pi.single_apply, rate] using sq_nonneg ((p 0 - τ)⁻¹)
  · have hsp : sp p (radial p) = Real.sqrt (radiusSq p) := by
      have hsq := Real.sq_sqrt (show 0 ≤ radiusSq p by unfold radiusSq; positivity)
      simp [sp, radial]
      field_simp
      unfold radiusSq at *
      linear_combination -hsq
    have h0 : radial p 0 = 0 := by simp [radial]
    have hr := rp p
    unfold Dr
    rw [dF μ A L ht, logRate, hsp, h0, mul_zero, zero_sub, abs_mul, abs_neg,
      abs_of_pos hf, abs_of_pos (by positivity : 0 < μ * Real.sqrt (radiusSq p) * (R p)⁻¹)]
    rw [mul_comm μ (F μ τ A L p)]
    apply mul_le_mul_of_nonneg_left _ hf.le
    rw [← div_eq_mul_inv, div_le_iff₀ hr]
    exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (by linarith)) hμ.le

end BoostJetProof


namespace SeedTrap
variable {T D ε v : ℝ} {p : E}

theorem bounds (hD : 8 < D) (ht : 0 ≤ p 0) (hcap : p 0 + 4*D ≤ T) (a i : I) :
    16 ≤ den T p a ∧ |SeedCalc.D T a i p| * D ≤ den T p a := by
  have h : 16 * D ^ 2 + 4 * D * (p 0 + (T+2)) ≤ c T - (p 0 + (T+2)) ^ 2 := by
    have hc : (p 0 + (T+2) + 4*D)^2 ≤ (2*T+3)^2 := by
      apply pow_le_pow_left₀ <;> linarith
    unfold c; nlinarith
  have hD' : 0 ≤ D := by linarith
  have hs : 0 ≤ D * (p 0 + (T+2)) := mul_nonneg hD' (by linarith)
  have hD2 : 64 ≤ D^2 := by nlinarith
  let x := fun j : I => p j - e j a
  have hd : den T p a = c T - (p 0 + (T+2))^2 + (x 1)^2 + (x 2)^2 + (x 3)^2 := by
    fin_cases a <;> norm_num [den,radiusSq,x,e,Pi.single_apply] <;> ring
  rw [hd]
  have ha := sq_nonneg (x 1)
  have hb := sq_nonneg (x 2)
  have hc := sq_nonneg (x 3)
  constructor
  · linarith
  rw [← abs_of_nonneg hD', ← abs_mul, abs_le]
  have hdd : SeedCalc.D T a i p = if i = 0 then -2 * (p 0 + (T+2)) else 2 * x i := by
    fin_cases a <;> fin_cases i <;> norm_num [SeedCalc.D,x,e,Pi.single_apply] <;> ring
  rw [hdd]
  fin_cases i <;> norm_num <;> constructor <;>
    linarith only [h,hs,hD2,ha,hb,hc,sq_nonneg (D + x 1),sq_nonneg (D + x 2),sq_nonneg (D + x 3),
      sq_nonneg (D - x 1),sq_nonneg (D - x 2),sq_nonneg (D - x 3)]

theorem abs_dot {x y : E} (hx : ∀ a, |x a| ≤ 1 / 16) (hy : ∀ a, |y a| ≤ 1 / 16) :
    |dot x y| ≤ 1 / 64 := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  calc
    _ ≤ ∑ _ : I, (1:ℝ)/16 * (1/16) := Finset.sum_le_sum fun a _ => by
      rw [abs_mul]; exact mul_le_mul (hx a) (hy a) (abs_nonneg _) (by norm_num)
    _ = _ := by norm_num [I]

theorem control (hc : ChartFacts T ε) (hp : p ∈ J T) (hε : ε ∈ Ioc (0 : ℝ) 1)
    (hD : 8 < D) (ht : 0 ≤ p 0) (hcap : p 0 + 4*D ≤ T) :
    seedU T ε p ≤ 2 ∧ (∀ i, |SeedCalc.Q T ε i p * D| ≤ 1 / 64) ∧
    ∀ i j, |dot (SeedCalc.Y T ε p i) (SeedCalc.Y T ε p j) * D^2| ≤ 1 / 64 := by
  have hn (a : I) : 0 < den T p a := by linarith [hc.denom p hp a]
  have hy (a : I) : |fields T ε p a| ≤ 1 / 16 := by
    rw [fields,abs_of_pos (div_pos hε.1 (hn a)),div_le_iff₀ (hn a)]
    linarith [hε.2,(bounds hD ht hcap a 0).1]
  let z := fun (i a : I) => SeedCalc.Y T ε p i a * D
  have hz (i a : I) : |z i a| ≤ 1/16 := by
    apply le_trans _ (hy a)
    have hd := hn a
    rw [show z i a = -fields T ε p a * (SeedCalc.D T a i p * D / den T p a) by
      unfold z SeedCalc.Y; rw [SeedCalc.dfield hc p hp]; simp only [fields,div_eq_mul_inv]; ring]
    rw [abs_mul,abs_neg,abs_div,abs_mul,abs_of_pos hd,abs_of_pos (show 0 < D by linarith)]
    exact mul_le_of_le_one_right (abs_nonneg _) ((div_le_one hd).2 (bounds hD ht hcap a i).2)
  refine ⟨?_,fun i => ?_,fun i j => ?_⟩
  · have hb := hc.localB p hp
    have hl : 1/2 ≤ Real.sqrt (B (fields T ε p)) :=
      Real.le_sqrt_of_sq_le (by linarith)
    change (Real.sqrt (B (fields T ε p)))⁻¹ ≤ 2
    rw [inv_le_iff_one_le_mul₀ (by linarith : 0 < Real.sqrt (B (fields T ε p)))]
    linarith
  · have eq : SeedCalc.Q T ε i p * D = dot (fields T ε p) (z i) := by
      unfold SeedCalc.Q dot; rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun _ _ => mul_assoc _ _ _
    rw [eq]; exact abs_dot hy (hz i)
  · have eq : dot (SeedCalc.Y T ε p i) (SeedCalc.Y T ε p j) * D^2 = dot (z i) (z j) := by
      unfold dot; rw [Finset.sum_mul]; apply Finset.sum_congr rfl
      intro a _; unfold z; ring
    rw [eq]; exact abs_dot (hz i) (hz j)

theorem hess_bound {u x y z : ℝ} (hu : 1 ≤ u) (hu' : u ≤ 2) (hx : |x| ≤ 1/64)
    (hy : |y| ≤ 1/64) (hz : |z| ≤ 1/64) :
    u^5 / 12 * x * y + u^3 / 2 * z ≤ 1 := by
  have h0 : 0 ≤ u := by linarith
  have h5 : u^5 ≤ 2^5 := pow_le_pow_left₀ h0 hu' _
  have h3 : u^3 ≤ 2^3 := pow_le_pow_left₀ h0 hu' _
  have hxy : x * y ≤ 1/64 * (1/64) := by
    refine le_trans (le_abs_self _) ?_
    rw [abs_mul]; exact mul_le_mul hx hy (abs_nonneg _) (by norm_num)
  linarith only [mul_le_mul_of_nonneg_left hxy (pow_nonneg h0 5),
    mul_le_mul_of_nonneg_left ((le_abs_self z).trans hz) (pow_nonneg h0 3), h5,h3]

theorem pair_bound (M : Form) (h : ∀ i j, M i j ≤ 1) (hv : 8 < v) :
    pair M (ray v) (ray v) ≤ v^2 := by
  have hr (i : I) : 0 ≤ ray v i := by fin_cases i <;> norm_num [ray]; linarith
  calc
    _ ≤ ∑ i, ∑ j, ray v i * ray v j := by
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_left (hr i) (h i j)) (hr j)
    _ = (∑ i, ray v i)^2 := by rw [sq,Finset.sum_mul]; simp only [Finset.mul_sum]
    _ ≤ _ := by apply pow_le_pow_left₀ (Finset.sum_nonneg fun i _ => hr i); norm_num [Fin.sum_univ_four,ray]; linarith

end SeedTrap

section SeedEstimates
variable {T D ε v : ℝ} {p : E}

theorem seed_ray (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hD : 8 < D)
    (ht : 0 ≤ p 0) (hcap : p 0 + 4*D ≤ T) (hv : 8 < v) :
    D2 (seed T ε) p (ray v) ≤ (v/D)^2 * seed T ε p := by
  have hc := chart_facts hT hε
  have hp : p ∈ J T := by change |p 0| < T+1; rw [abs_of_nonneg ht]; linarith
  have hu := hc.lower p hp
  obtain ⟨hu',hQ,hY⟩ := SeedTrap.control hc hp hε hD ht hcap
  let H : Form := fun i j => d i (d j (seedU T ε)) p
  let C := seedU T ε p ^ 3 / 3 * SeedCalc.W T ε p
  have hC : 0 ≤ C := by
    have hd (a : I) : 0 < den T p a := by linarith [hc.denom p hp a]
    have hw : 0 ≤ ∑ a, (den T p a)⁻¹ ^ 3 := Finset.sum_nonneg fun a _ => by
      have := hd a; positivity
    have h0 : 0 < seedU T ε p := by linarith
    unfold C SeedCalc.W; positivity
  have h (i j : I) : (H i j + C * met 0 p i j) * D^2 ≤ 1 := by
    refine le_trans (le_of_eq ?_) (SeedTrap.hess_bound hu hu' (hQ i) (hQ j) (hY i j))
    unfold H C; rw [SeedCalc.second hc p hp]; ring
  have hm : pair (met 0 p) (ray v) (ray v) = v^2/4 := by
    norm_num [pair,Fin.sum_univ_four,met,g,e,Pi.single_apply,ray]; ring
  have hpair : (pair H (ray v) (ray v) + C * pair (met 0 p) (ray v) (ray v)) * D ^ 2 ≤ v^2 := by
    refine le_trans (le_of_eq ?_) (SeedTrap.pair_bound _ h hv)
    simp only [pair, Finset.mul_sum, ← Finset.sum_add_distrib, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _; apply Finset.sum_congr rfl; intro j _; ring
  rw [hm] at hpair
  change pair H (ray v) (ray v) ≤ (v/D)^2 * seedU T ε p
  have hD0 : 0 < D := by linarith
  rw [div_pow,div_mul_eq_mul_div,le_div_iff₀ (by positivity : 0 < D^2)]
  linarith only [hpair,mul_nonneg (mul_nonneg hC (sq_nonneg v)) (sq_nonneg D),
    mul_le_mul_of_nonneg_left hu (sq_nonneg v)]

theorem seed_slice (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hD : 8 < D)
    (ht : 0 ≤ p 0) (hcap : p 0 + 4*D ≤ T) (hr : Real.sqrt (radiusSq p) = D/4) :
    seed T ε p ≤ 2 ∧ 0 ≤ d 0 (seed T ε) p ∧ |Dr (seed T ε) p| ≤ 1/D := by
  have hc := chart_facts hT hε
  have hp : p ∈ J T := by change |p 0| < T+1; rw [abs_of_nonneg ht]; linarith
  have hu := hc.lower p hp
  have h0 : 0 < seedU T ε p := by linarith
  obtain ⟨hu',hQ,_⟩ := SeedTrap.control hc hp hε hD ht hcap
  change seedU T ε p ≤ 2 ∧ 0 ≤ d 0 (seedU T ε) p ∧ |Dr (seedU T ε) p| ≤ 1/D
  refine ⟨hu',?_,?_⟩
  · rw [SeedCalc.du hc p hp]
    refine mul_nonneg (by positivity) (Finset.sum_nonneg fun a _ => ?_)
    refine mul_nonneg ((hc.source p hp).1 a).le ?_
    have hda : SeedCalc.D T a 0 p = -2 * (p 0 + (T+2)) := by
      fin_cases a <;> norm_num [SeedCalc.D,e,Pi.single_apply] <;> ring
    rw [SeedCalc.dfield hc p hp,hda]
    exact mul_nonneg_of_nonpos_of_nonpos
      (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hε.1.le) (sq_nonneg _)) (by linarith)
  have hD0 : 0 < D := by linarith
  have hrad (i : I) : |radial p i| ≤ 1 := by
    have hs : 0 < Real.sqrt (radiusSq p) := by linarith
    unfold radial
    split
    · norm_num
    · rename_i hi
      rw [abs_div,abs_of_pos hs,div_le_one hs]
      apply Real.le_sqrt_of_sq_le
      rw [sq_abs]
      unfold radiusSq
      fin_cases i
      · exact (hi rfl).elim
      all_goals norm_num; linarith only [sq_nonneg (p 1),sq_nonneg (p 2),sq_nonneg (p 3)]
  have hdir (i : I) : |d i (seedU T ε) p * D| ≤ 1/4 := by
    rw [(SeedCalc.derU hc p hp i).eq,mul_assoc,abs_mul,abs_of_pos (by positivity : 0 < seedU T ε p^3/6)]
    have h3 : seedU T ε p ^ 3 ≤ 2 ^ 3 := pow_le_pow_left₀ h0.le hu' _
    refine le_trans (mul_le_mul_of_nonneg_left (hQ i) (by positivity)) ?_
    linarith
  have he : Dr (seedU T ε) p = ∑ i, radial p i * d i (seedU T ε) p := by
    have hvec : radial p = ∑ i, radial p i • e i := by
      ext i; simp [Finset.sum_apply,e,Pi.single_apply]
    unfold Dr d
    conv_lhs => rw [hvec]
    simp only [map_sum,map_smul,smul_eq_mul]
  rw [he,le_div_iff₀ hD0,← abs_of_pos hD0,← abs_mul,Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  calc
    _ ≤ ∑ _ : I, (1:ℝ)/4 := Finset.sum_le_sum fun i _ => by
      rw [mul_assoc,abs_mul]; exact (mul_le_of_le_one_left (abs_nonneg _) (hrad i)).trans (hdir i)
    _ = _ := by norm_num [I]

end SeedEstimates


section
variable {V X : ℝ → ℝ} {σ R ratio δ D Y a f v s u T ε τ A L μ r : ℝ}
  {U P b w : Scalar} {H : E → Form} {p : E}

theorem squeeze_ray {y z h k : ℝ} (hD : 8 < D) (hv : 8 < v) (hμ : 0 < μ)
    (hG : 16 < μ*D) (hy : 1 ≤ y) (hz : 0 < z) (hk : 0 < k)
    (hh0 : 0 ≤ h) (hh1 : h ≤ μ*v/2)
    (hraw : (v*μ)^2 / 4 * (y+z) < (v/D)^2 * y + z * (k-h)^2) :
    μ*v/2 < k ∧ μ^2*v^2/8 < z*k^2 := by
  have hD0 : 0 < D := by linarith only [hD]
  have hv0 : 0 < v := by linarith only [hv]
  have hy0 : 0 ≤ y := zero_le_one.trans hy
  have hratio : v / D ≤ μ*v/4 := by
    apply (div_le_iff₀ hD0).2
    linarith only [mul_le_mul_of_nonneg_left (show 4 ≤ μ*D by linarith only [hG]) hv0.le]
  have hsq := pow_le_pow_left₀ (div_nonneg hv0.le hD0.le) hratio 2
  have hpos : 0 ≤ μ^2*v^2 := by positivity
  have hgap : z*(μ*v/2)^2 + μ^2*v^2/8 < z*(k-h)^2 := by
    linarith only [hraw, mul_le_mul_of_nonneg_right hsq hy0,
      mul_le_mul_of_nonneg_left hy hpos, hpos]
  have hrate : μ*v/2 < k := by
    by_contra! hle
    have hbound : (k-h)^2 ≤ (μ*v/2)^2 :=
      sq_le_sq' (by linarith only [hh1, hk]) (by linarith only [hle, hh0])
    linarith only [hgap, mul_le_mul_of_nonneg_left hbound hz.le, hpos]
  refine ⟨hrate, ?_⟩
  have hk2 : (k-h)^2 ≤ k^2 := sq_le_sq' (by linarith only [hrate, hh1, hk])
    (by linarith only [hh0])
  linarith only [hgap, mul_le_mul_of_nonneg_left hk2 hz.le,
    mul_nonneg hz.le (sq_nonneg (μ*v/2))]

theorem force_at (h : Run V X σ R ratio δ D Y a f v s u) (hc : Cruise V X D a v u)
    (hG : 16 < (σ/2)*D) (hT : f+2*Y+4*D ≤ T)
    (hε : ε ∈ Ioc (0 : ℝ) 1) (hτ : τ ∈ Ioo (-T) 0)
    (he : Exact T ε σ τ A L (shift V X σ R) U P H)
    (hj : WallJet (shift V X σ R) (point X u r) v (σ/2)) :
    let μ := σ/2
    let k := rate τ L (star u)
    μ*v/2 < k ∧ μ^2*v^2/8 < F μ τ A L (point X u r) * k^2 := by
  let q := point X u r
  have hv : 0 < v := by linarith only [hc.speed]
  have hμ : 0 < σ/2 := half_pos h.width
  have hD : 8 < D := by
    rw [hc.length]
    exact hc.speed.trans (lt_mul_of_one_lt_right hv hc.span)
  have ht : 0 ≤ q 0 := zero_le_one.trans hc.time
  have hcap : q 0 + 4*D ≤ T := by
    change star u + 4*D ≤ T
    linarith only [hc.upper, h.finish, h.height, h.turnaround, hT]
  have hT0 : 0 < T := by linarith only [ht, hcap, hD]
  have hp : q ∈ slab (T+1/2) := by
    change |q 0| < T+1/2
    rw [abs_of_nonneg ht]
    linarith only [hcap, hD]
  have hJ : q ∈ J T := by
    change |q 0| < T+1
    rw [abs_of_nonneg ht]
    linarith only [hcap, hD]
  have hseed : 1 ≤ seed T ε q := (chart_facts hT0 hε).lower q hJ
  have hτq := hτ.2.trans_le ht
  have hF : 0 < F (σ/2) τ A L q :=
    mul_pos (mul_pos he.1 (mul_pos (Real.exp_pos _) (expNegInvGlue.pos_of_pos (sub_pos.mpr hτq))))
      (Real.exp_pos _)
  have hk : 0 < rate τ L (q 0) := add_pos_of_pos_of_nonneg he.2.1 (sq_nonneg _)
  have hx : 0 ≤ q 1 := (show 0 ≤ D/4 by linarith only [hD]).trans hc.xpos
  have hρ : 0 < 1 + radiusSq q := by unfold radiusSq; positivity
  have hxρ : q 1 ≤ Real.sqrt (1 + radiusSq q) := by
    apply (Real.le_sqrt hx hρ.le).mpr
    unfold radiusSq
    linarith only [sq_nonneg (q 2), sq_nonneg (q 3)]
  have hd0 : 0 ≤ drift (σ/2) v q := by unfold drift; positivity
  have hd1 : drift (σ/2) v q ≤ (σ/2)*v/2 := by
    apply (div_le_iff₀ (mul_pos (by norm_num : (0:ℝ) < 2) (Real.sqrt_pos.mpr hρ))).mpr
    linarith only [mul_le_mul_of_nonneg_left hxρ (mul_pos hμ hv).le]
  have hb : ContDiff ℝ ∞ (shift V X σ R) := contDiff_pi.mp h.smoothB 0
  have hraw := ray_lower hb hv h.width hj he hp
  rw [(scale_jets hT0 hε hp (σ/2) τ A L).1 (ray v)] at hraw
  exact squeeze_ray hD hc.speed hμ hG hseed hF hk hd0 hd1 (hraw.trans_le
    (add_le_add (seed_ray hT0 hε hD ht hcap hc.speed) (F_ray hμ he.1 hτq rfl L v)))

end


section
variable {V X : ℝ → ℝ} {D a v u τ A L μ r : ℝ}

theorem propagate (hc : Cruise V X D a v u) (hμ : 0 < μ) (hG : 16 < μ*D)
    (hτ : τ < 0) (hA : 0 < A) (hL : 0 < L)
    (hk : μ*v/2 < rate τ L (star u))
    (hz : μ^2*v^2/8 < F μ τ A L (point X u r) * rate τ L (star u)^2) :
    μ*D + 9 < L*D ∧ ∀ q ∈ sphere a D, 2 < F μ τ A L q := by
  have hu : 0 < u := by linarith only [hc.span]
  have hv : 0 < v := by linarith only [hc.speed]
  have ht : 1 ≤ star u - τ := by linarith only [hc.time, hτ]
  have hgap := hc.gap
  have hrate : u * rate τ L (star u) ≤ L*u + 2 := by
    have hs : u ≤ 2 * (star u - τ)^2 := by
      have hstar : u/2 ≤ star u := le_max_right _ _
      nlinarith only [hstar, hτ, ht, sq_nonneg (star u - τ - 1)]
    rw [rate, mul_add, inv_pow, ← div_eq_mul_inv]
    exact add_le_add (mul_comm _ _).le ((div_le_iff₀ (by nlinarith only [ht])).mpr hs)
  constructor
  · have hlow : μ*D / 2 - 2 < L*u := by
      rw [hc.length]
      linarith only [mul_lt_mul_of_pos_left hk hu, hrate]
    have hpos : 0 < μ*D / 2 - 2 := by linarith only [hG]
    have hprod := mul_lt_mul_of_pos_left hlow hv
    have hs := mul_lt_mul_of_pos_right hc.speed hpos
    rw [hc.length] at hprod hs hG ⊢
    linarith only [hprod, hs, hG]
  let p := point X u r
  have hF : 0 ≤ F μ τ A L p :=
    mul_nonneg (mul_nonneg hA.le (mul_nonneg (Real.exp_pos _).le (expNegInvGlue.nonneg _)))
      (Real.exp_pos _).le
  have hk0 : 0 < rate τ L (star u) := by unfold rate; positivity
  have hexp : (u * rate τ L (star u))^2 ≤ 16 * Real.exp (L*u/2) := by
    have hle : u * rate τ L (star u) ≤ 4 * Real.exp (L*u/4) := by
      linarith only [hrate, Real.add_one_le_exp (L*u/4)]
    apply ((sq_le_sq₀ (by positivity) (by positivity)).mpr hle).trans_eq
    rw [show L*u/2 = L*u/4 + L*u/4 by ring, Real.exp_add]
    ring
  have hamp : 2 < F μ τ A L p * Real.exp (L*u/2) := by
    have hsq : 16^2 < (μ * D)^2 := by gcongr
    rw [hc.length] at hsq
    linarith only [hsq, mul_lt_mul_of_pos_right hz (sq_pos_of_pos hu),
      mul_le_mul_of_nonneg_left hexp hF]
  intro q hq
  have hrad : radiusSq q ≤ radiusSq p := by
    have hsq := Real.sq_sqrt (show 0 ≤ radiusSq q by unfold radiusSq; positivity)
    rw [hq.2] at hsq
    have hD : 0 < D := hc.length.symm ▸ mul_pos hv hu
    have hx := (sq_le_sq₀ (by positivity) (by linarith only [hc.xpos, hD])).mpr hc.xpos
    change radiusSq q ≤ X (star u)^2 + r^2 + 0^2
    linarith only [hsq, hx, sq_nonneg r]
  have hw : weight μ p ≤ weight μ q := Real.exp_le_exp.mpr
    (mul_le_mul_of_nonpos_left (Real.sqrt_le_sqrt (add_le_add_right hrad _)) (neg_nonpos.mpr hμ.le))
  have hb : boost τ L (p 0) * Real.exp (L*u/2) ≤ boost τ L (q 0) := by
    change boost τ L (star u) * Real.exp (L*u/2) ≤ _
    rw [hq.1, boost, boost, mul_right_comm, ← Real.exp_add]
    exact mul_le_mul (Real.exp_le_exp.mpr (by linarith only [mul_le_mul_of_nonneg_left hgap hL.le]))
      (expNegInvGlue.monotone (by linarith only [hgap, hu])) (expNegInvGlue.nonneg _) (Real.exp_pos _).le
  apply hamp.trans_le
  unfold F
  rw [mul_right_comm, mul_assoc A]
  exact mul_le_mul (mul_le_mul_of_nonneg_left hb hA.le) hw (Real.exp_pos _).le
    (mul_nonneg hA.le (mul_nonneg (Real.exp_pos _).le (expNegInvGlue.nonneg _)))

end


section
variable {V X : ℝ → ℝ} {σ R ratio δ D Y a f v s u T ε τ A L μ r : ℝ}
  {U P b w : Scalar} {H : E → Form} {p : E}

theorem signs (h : Run V X σ R ratio δ D Y a f v s u) (hc : Cruise V X D a v u)
    (hT : f+2*Y+4*D ≤ T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hτ : τ ∈ Ioo (-T) 0)
    (he : Exact T ε σ τ A L (shift V X σ R) U P H)
    (hl : (σ/2)*D + 9 < L*D) (hp : p ∈ sphere a D) (hF : 2 < F (σ/2) τ A L p) :
    let w := U ∘ fields T ε
    ∀ η : ℝ, η = 1 ∨ η = -1 →
      η * w p / Real.sqrt (radiusSq p) - d 0 w p - η * Dr w p < 0 := by
  have hD : 8 < D := by
    rw [hc.length]
    nlinarith [hc.speed, hc.span]
  have ht : 0 < p 0 := hp.1.symm ▸ h.arrival
  have hcap : p 0 + 4*D ≤ T := by linarith only [hT, hp.1, h.turnaround, h.height]
  have hT0 : 0 < T := by linarith
  have hs : p ∈ slab (T+1/2) := by
    change |p 0| < T+1/2
    rw [abs_of_pos ht]
    linarith
  have hD0 := h.separation
  have hr : 0 < Real.sqrt (radiusSq p) := hp.2.symm ▸ (by positivity : 0 < D/4)
  obtain ⟨hsu, hst, hsr⟩ := seed_slice hT0 hε hD ht.le hcap hp.2
  obtain ⟨hft, hfr⟩ := F_slice (half_pos h.width) he.1 (lt_trans hτ.2 ht) L hr
  obtain ⟨_, htime, hrad⟩ := scale_jets hT0 hε hs (σ/2) τ A L
  intro w η hη
  have hw : w =ᶠ[𝓝 p] scale T ε (σ/2) τ A L := by
    have ho : IsOpen (slab (T+1/2)) := isOpen_lt (continuous_apply (0 : I)).abs continuous_const
    filter_upwards [ho.mem_nhds hs] with q hq using (he.2.2.2 q hq).coupling
  have hwp : w p = seed T ε p + F (σ/2) τ A L p := hw.eq_of_nhds
  have hpos : 1 ≤ w p := he.2.2.1.positive _
  have hu : η * w p ≤ 2 + F (σ/2) τ A L p := by
    rcases hη with rfl | rfl <;> linarith only [hwp, hpos, hsu, hF]
  have hdt : L * F (σ/2) τ A L p ≤ d 0 w p := by
    have heq : d 0 w p = d 0 (scale T ε (σ/2) τ A L) p := by
      unfold d
      rw [hw.fderiv_eq (𝕜 := ℝ)]
    rw [heq, htime]
    exact le_add_of_nonneg_of_le hst hft
  have hdr : -(η * Dr w p) ≤ 1/D + (σ/2) * F (σ/2) τ A L p := by
    have heq : Dr w p = Dr (scale T ε (σ/2) τ A L) p := by
      unfold Dr
      rw [hw.fderiv_eq (𝕜 := ℝ)]
    rw [heq, hrad]
    rcases hη with rfl | rfl <;>
      linarith only [(abs_le.mp hsr).1, (abs_le.mp hsr).2, (abs_le.mp hfr).1, (abs_le.mp hfr).2]
  have hstrict : (2 + F (σ/2) τ A L p) / (D/4) + 1/D + (σ/2) * F (σ/2) τ A L p <
      L * F (σ/2) τ A L p := by
    have hmul := mul_lt_mul_of_pos_right hl (show 0 < F (σ/2) τ A L p by linarith only [hF])
    field_simp
    linarith only [hmul, hF]
  rw [hp.2]
  have hu' := div_le_div_of_nonneg_right hu (by positivity : 0 ≤ D/4)
  linarith only [hu', hstrict, hdt, hdr]

end

-- ASSEMBLY (integration owner).
theorem trap_forced : Forced := by
  intro V X σ R ratio δ D Y a f v s u h T ε τ A L U P H hT hε hτ he
  have hc := cruise_facts h
  have hG := guard_bound h
  obtain ⟨r,hr,hhalf,hd,hq⟩ := half_radius h.width h.radius
  have hj := jet_at h hc hr hhalf hd hq
  obtain ⟨hk,hz⟩ := force_at h hc hG hT hε hτ he hj
  obtain ⟨hl,hF⟩ := propagate hc (half_pos h.width) hG hτ.2 he.1 he.2.1 hk hz
  let w := U ∘ fields T ε
  let b := shift V X σ R
  have hb : ContDiff ℝ ∞ b := (contDiff_apply (𝕜 := ℝ) (fun _ : Fin 2 => ℝ) 0).comp h.smoothB
  have hD := h.separation
  refine ⟨⟨![a,D/4,0,0], rfl, ?_⟩, ?_⟩
  · simpa [radiusSq] using Real.sqrt_sq (show 0 ≤ D/4 by positivity)
  intro p hp
  have ht : p 0 = a := hp.1
  have hrp : 0 < Real.sqrt (radiusSq p) := hp.2.symm ▸ (by positivity : 0 < D/4)
  have ht0 : p ∈ slab (T+1/2) := by
    change |p 0| < T+1/2
    rw [ht, abs_of_pos h.arrival]
    linarith only [h.turnaround,h.height,hT,hD]
  have hv : V a = 0 := (h.stop a ⟨le_rfl, by linarith [h.height]⟩).2
  have hoff (q : E) (heq : q 0 = p 0) : b q = 0 := by
    simp [b, shift, Plane.flight, heq, ht, hv]
  have hu : ContDiffAt ℝ ∞ w p :=
    he.2.2.1.smoothU.contDiffAt.comp p (he.2.2.2 p ht0).smooth
  have hpos : 0 < w p := zero_lt_one.trans_le (he.2.2.1.positive _)
  obtain ⟨hfuture,hunit,hcross,hn⟩ := normals hrp hpos (hoff p rfl)
  refine ⟨ht0,hfuture,hunit,hcross,?_⟩
  intro η hη
  obtain ⟨hn1,hn2,hn3⟩ := hn η hη
  refine ⟨hn1,hn2,hn3,?_⟩
  rw [screen_trace hrp hu hpos hb hoff η hη]
  exact mul_neg_of_pos_of_neg (by norm_num) (signs h hc hT hε hτ he hl hp (hF p hp) η hη)

theorem attained_of_forced (force : Forced) (hm : CoupledMission) : Attained := by
  intro σ R ratio δ hσ hR hratio hδ D
  obtain ⟨V,X,d,Y,a,f,v,s,u,hV,_,_,hX,_,hx,hd,hD,hY,ha,hf,hsmall,hinit,hstop,hend,
    hv,hs,hsu,hdur,hu,hplateau,hplan,hb,_,hclock,_,_,_,_,_,_,_,_,hcap,hout⟩ :=
    hm σ R ratio δ hσ hR hratio.1 hδ D
  have hrun : Run V X σ R ratio δ d Y a f v s u :=
    ⟨hσ,hR,hratio,hδ,hV,hX,hb,hx,hd,hY,ha,hf,hsmall,hinit,hstop,hend,hv,hs,hsu,hu,hplateau,hplan,hclock⟩
  refine ⟨V,X,d,Y,a,f,v,s,u,hD,hdur,hrun,hcap,?_⟩
  intro T hT ε hε τ hτ
  obtain ⟨A,L,U,P,H,hA,hL,hr,_,he⟩ := (hout T hT).2 ε hε τ hτ
  have hex : Exact T ε σ τ A L (shift V X σ R) U P H :=
    ⟨hA,hL,hr,fun p hp => (he p hp).1⟩
  exact ⟨A,L,U,P,H,hex,force hrun hT hε hτ hex⟩

theorem forced_trapping : Forced ∧ (CoupledMission → Attained) := by
  exact ⟨trap_forced, attained_of_forced trap_forced⟩

end Trap
end InverseWall
end
