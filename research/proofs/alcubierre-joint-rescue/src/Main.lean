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


-- COMMON START
abbrev Fn := E → ℝ
abbrev Ten := E → Form
abbrev J (T : ℝ) := slab (T+1)
abbrev core (T : ℝ) := slab (T+1/2)
def Smooth (T : ℝ) (f : Fn) := ∀ p ∈ J T, ContDiffAt ℝ ∞ f p
def Bound (T : ℝ) (ρ f : Fn) := ∃ C : ℝ, 0 ≤ C ∧ ∀ p ∈ J T, |f p| ≤ C * ρ p
abbrev Uniform (T : ℝ) (f : Fn) := Bound T (fun _ => 1) f
abbrev Sharp (T μ : ℝ) (f : Fn) := Bound T (weight μ) f
def Growth (T : ℝ) (ρ f : Fn) := Smooth T f ∧ ∀ w : List I,
  ∃ (n : ℕ) (C : ℝ), 0 ≤ C ∧ ∀ p ∈ J T, |jet w f p| ≤ C * (1 + radiusSq p)^n * |ρ p|
abbrev Poly (T : ℝ) (f : Fn) := Growth T (fun _ => 1) f
abbrev Rapid (T μ : ℝ) (f : Fn) := Growth T (weight μ) f

def radicand (T ε : ℝ) (y : E) :=
  c T + radiusSq (fun i => (1 + ε / y 0 - ε / y i) / 2) - ε / y 0
def chart (T ε : ℝ) : Set E := {y | (∀ i, 0 < y i) ∧ radicand T ε y ∈ Ioo 1 ((2*T+3)^2)}
def K (T ε : ℝ) (p : E) := fderiv ℝ (decode T ε) (fields T ε p)
def pull (M : Form) (D : E →L[ℝ] E) : Form := fun i j => pair M (D (e i)) (D (e j))
def seedU (T ε : ℝ) : Fn := U₀ ∘ fields T ε
def seedL (T ε : ℝ) (p : E) := (2/3) * seedU T ε p ^ 3 * ε^2 * ∑ i, (den T p i)⁻¹ ^ 3
def seedS (T ε : ℝ) (p : E) : Form :=
  pull (H₀ (fields T ε p)) (fderiv ℝ (fields T ε) p)

def met (b : Fn) (p : E) : Form := fun i j => g 1 b i j p
def curv (b : Fn) (p : E) : Form := fun i j => ric 1 b i j p
def hess (b u : Fn) (p : E) : Form := fun i j =>
  d i (d j u) p - ∑ k, gamma 1 b k i j p * d k u p
def box (b u : Fn) (p : E) := ∑ i, ∑ j, gi 1 b i j p * hess b u p i j
def gradSq (b u : Fn) (p : E) := ∑ i, ∑ j, gi 1 b i j p * d i u p * d j u p
def kineticForm (b u ℓ : Fn) (p : E) : Form := fun i j =>
  curv b p i j + (2 * hess b u p i j + ℓ p * met b p i j) / u p
def potential (b u ℓ : Fn) (p : E) := u p * box b u p - 3 * gradSq b u p - u p * ℓ p

def auxL (T ε μ τ A L : ℝ) (p : E) :=
  seedL T ε p + A * deriv (deriv (boost τ L)) (p 0) * weight μ p
def Sym (M : Form) := ∀ i j, M i j = M j i
def Strict (M : Form) := ∀ v : E, v ≠ 0 → 0 < pair M v v
-- COMMON END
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

structure WallBounds (T μ : ℝ) (b : Fn) : Prop where
  shift : Sharp T μ b
  metric : ∀ i j, Sharp T μ (fun p => met b p i j - met 0 p i j)
  inverse : ∀ i j, Sharp T μ (fun p => gi 1 b i j p - gi 1 0 i j p)
  conn : ∀ k i j, Sharp T μ (gamma 1 b k i j)
  ricci : ∀ i j, Sharp T μ (ric 1 b i j)
  off : ∀ p : E, p 0 < 0 → ∀ i j, met b p i j = met 0 p i j ∧
    ric 1 b i j p = 0 ∧ ∀ k, gamma 1 b k i j p = 0

structure WallRapid (T μ : ℝ) (b : Fn) : Prop where
  shift : Rapid T μ b
  metric : ∀ i j, Rapid T μ (fun p => met b p i j - met 0 p i j)
  inverse : ∀ i j, Rapid T μ (fun p => gi 1 b i j p - gi 1 0 i j p)
  conn : ∀ k i j, Rapid T μ (gamma 1 b k i j)
  ricci : ∀ i j, Rapid T μ (ric 1 b i j)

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

-- SEED-ALGEBRA: integration owner.
theorem seed_pair (y v w : E) :
    pair (H₀ y) v w = dot v w / B y + dot y v * dot y w / (6 * B y ^ 2) := by
  simp [pair, H₀, unitForm, e, dot, Fin.sum_univ_four, Pi.single_apply]
  ring

theorem seed_strict {T ε : ℝ} (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) :
    Strict (seedS T ε p) := by
  intro v hv
  let D := fderiv ℝ (fields T ε) p
  have hv' : D v ≠ 0 := fun h => hv (by
    rw [← hc.inv p hp v]
    change K T ε p (D v) = 0
    rw [h, map_zero])
  have hd : 0 < dot (D v) (D v) := by
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hv'
    exact Finset.sum_pos' (fun i _ => mul_self_nonneg (D v i))
      ⟨i, Finset.mem_univ _, mul_self_pos.mpr hi⟩
  have hB : 0 < B (fields T ε p) := lt_trans (by norm_num) (hc.localB p hp)
  change 0 < pair (pull (H₀ (fields T ε p)) D) v v
  rw [pull_pair, seed_pair]
  exact add_pos_of_pos_of_nonneg (div_pos hd hB)
    (div_nonneg (mul_self_nonneg _) (by positivity))

structure SeedId (T ε : ℝ) : Prop where
  spatial : ∀ p ∈ J T, ∀ i j, 2 * hess 0 (seedU T ε) p i j + seedL T ε p * met 0 p i j =
    seedU T ε p * seedS T ε p i j
  scalar : ∀ p ∈ J T, potential 0 (seedU T ε) (seedL T ε) p = P₀ T ε (fields T ε p)
  strict : ∀ p ∈ J T, Strict (seedS T ε p)

structure SeedBounds (T ε : ℝ) : Prop where
  u : Uniform T (seedU T ε)
  du : ∀ i, Uniform T (d i (seedU T ε))
  ell : Uniform T (seedL T ε)

structure ChartGrowth (T ε : ℝ) : Prop where
  u : Poly T (seedU T ε)
  ell : Poly T (seedL T ε)
  field : ∀ a, Poly T (fun p => fields T ε p a)
  jac : ∀ a i, Poly T (fun p => K T ε p (e i) a)

-- BOOST COMMON START
def Nform (b : Fn) (p : E) : Form := fun i j => 2 * e i 0 * e j 0 + met b p i j
def err (T ε : ℝ) (b : Fn) (p : E) : Form := fun i j =>
  seedU T ε p * curv b p i j +
  2 * (hess b (seedU T ε) p i j - hess 0 (seedU T ε) p i j) +
  seedL T ε p * (met b p i j - met 0 p i j)
def rem0 (μ : ℝ) (b : Fn) (p : E) : Form := fun i j =>
  weight μ p * curv b p i j + 2 * hess b (weight μ) p i j
def rem1 (μ : ℝ) (b : Fn) (p : E) : Form := fun i j =>
  2 * (-weight μ p * gamma 1 b 0 i j p + e i 0 * d j (weight μ) p + d i (weight μ) p * e j 0)
def QBound (T μ C : ℝ) (F : Ten) :=
  ∀ p ∈ J T, ∀ v, |pair (F p) v v| ≤ C * weight μ p * dot v v
-- BOOST COMMON END
structure Fits (T ε μ τ A L : ℝ) (b : Fn) : Prop where
  amplitude : 0 < A
  rate : 2 ≤ L
  lower : ∀ p ∈ J T, 1 ≤ scale T ε μ τ A L p
  strict : ∀ p ∈ J T, Strict (kineticForm b (scale T ε μ τ A L) (auxL T ε μ τ A L) p)

-- TARGET COMMON START
def timeCut (T t : ℝ) :=
  Real.smoothTransition (4 * (T + 3/4 + t)) * Real.smoothTransition (4 * (T + 3/4 - t))
def targetCut (y : E) := Real.smoothTransition (2 - dot y y)
def transport (T ε : ℝ) (f : Fn) : Fn :=
  (chart T ε).indicator (fun y => timeCut T (decode T ε y 0) * f (decode T ε y))
def extend (T ε a : ℝ) (s f : Fn) (y : E) :=
  a + targetCut y * (s y - a) + transport T ε f y

def diffU (T ε : ℝ) (u : Fn) (p : E) := u p - seedU T ε p
def diffP (T ε : ℝ) (V : Fn) (p : E) := V p - P₀ T ε (fields T ε p)
def diffH (T ε : ℝ) (M : Ten) (i j : I) (p : E) :=
  pull (M p) (K T ε p) i j - H₀ (fields T ε p) i j
def modelU (T ε : ℝ) (u : Fn) := extend T ε 1 U₀ (diffU T ε u)
def modelP (T ε : ℝ) (V : Fn) := extend T ε 0 (P₀ T ε) (diffP T ε V)
def modelH (T ε : ℝ) (M : Ten) (y : E) : Form := fun i j =>
  extend T ε (unitForm i j) (fun z => H₀ z i j) (diffH T ε M i j) y

structure Fast (T ε μ : ℝ) (u V : Fn) (M : Ten) : Prop where
  smooth : Smooth T u
  uDelta : Rapid T μ (diffU T ε u)
  pDelta : Rapid T μ (diffP T ε V)
  hDelta : ∀ i j, Rapid T μ (diffH T ε M i j)
-- TARGET COMMON END
structure AnalyticPart (T ε : ℝ) (U P : Fn) (H : Ten) : Prop where
  smoothU : ContDiff ℝ ∞ U
  smoothP : ContDiff ℝ ∞ P
  smoothH : ContDiff ℝ ∞ H
  exterior : ∃ R : ℝ, ∀ y : E, R ≤ ‖y‖ → U y = 1 ∧ P y = 0 ∧ H y = unitForm
  vacuum : ∀ᶠ y in 𝓝[≠] (0 : E), P y < 0
  jets : ∀ w, jet w U 0 = jet w U₀ 0 ∧ jet w P 0 = jet w (P₀ T ε) 0 ∧
    ∀ i j, jet w (fun y => H y i j) 0 = jet w (fun y => H₀ y i j) 0


section RemovableProof
open Set Filter Topology Asymptotics
open scoped ContDiff

-- The only possibly pinched end is zero. No derivative is assumed there.
theorem removable {Ω : Set E} (ho : IsOpen Ω) (hz : (0 : E) ∉ Ω) (f : E → ℝ)
    (hr : ∀ w y, y ∈ Ω → DifferentiableAt ℝ (jet w f) y)
    (hb : ∀ w, ∃ C : ℝ, 0 ≤ C ∧ ∀ y ∈ Ω, |jet w f y| ≤ C * ‖y‖ ^ 2)
    (hface : ∀ y, y ∉ Ω → y ≠ 0 → ∀ᶠ x in 𝓝 y, Ω.indicator f x = 0) :
    ContDiff ℝ ∞ (Ω.indicator f) ∧ ∀ w, jet w (Ω.indicator f) = Ω.indicator (jet w f) := by
  have hloc : ∀ (w : List I) (y : E), y ∈ Ω →
      jet w (Ω.indicator f) =ᶠ[𝓝 y] jet w f := by
    intro w y hy
    induction w with
    | nil =>
      filter_upwards [ho.mem_nhds hy] with x hx using indicator_of_mem hx f
    | cons i w ih =>
      filter_upwards [eventually_eventually_nhds.mpr ih] with x hx
      exact congrArg (fun a : E →L[ℝ] ℝ => a (e i)) (EventuallyEq.fderiv_eq (𝕜 := ℝ) hx)
  have hout : ∀ (w : List I) (y : E), y ∉ Ω → y ≠ 0 →
      jet w (Ω.indicator f) =ᶠ[𝓝 y] (fun _ => (0 : ℝ)) := by
    intro w y hy hy0
    induction w with
    | nil => exact hface y hy hy0
    | cons i w ih =>
      filter_upwards [eventually_eventually_nhds.mpr ih] with x hx
      have he : fderiv ℝ (jet w (Ω.indicator f)) x = 0 :=
        ((hasFDerivAt_const (0 : ℝ) x).congr_of_eventuallyEq hx).fderiv
      simp [jet, d, he]
  have hzero : ∀ w, HasFDerivAt (Ω.indicator (jet w f)) (0 : E →L[ℝ] ℝ) 0 := by
      intro w
      rw [hasFDerivAt_iff_isLittleO_nhds_zero]
      simp only [indicator_of_notMem hz, zero_add, sub_zero, zero_apply]
      obtain ⟨C, hC, h⟩ := hb w
      have ho' : (fun y => Ω.indicator (jet w f) y) =O[𝓝 (0 : E)] fun y => ‖y‖ ^ 2 := by
        refine isBigO_iff.mpr ⟨C, Eventually.of_forall fun y => ?_⟩
        rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (sq_nonneg ‖y‖)]
        by_cases hy : y ∈ Ω
        · rw [indicator_of_mem hy]; exact h y hy
        rw [indicator_of_notMem hy, abs_zero]; positivity
      exact ho'.trans_isLittleO ((isLittleO_norm_right).mp
        ((isLittleO_pow_id (𝕜 := ℝ) (by decide : 1 < (2 : ℕ))).comp_tendsto
          (show Tendsto (fun x : E => ‖x‖) (𝓝 0) (𝓝 0) by simpa using (continuous_norm.tendsto (0 : E)))))
  have hj : ∀ w, jet w (Ω.indicator f) = Ω.indicator (jet w f) := by
    intro w
    induction w with
    | nil => rfl
    | cons i w ih =>
      funext y
      by_cases hy : y ∈ Ω
      · rw [indicator_of_mem hy]
        exact (hloc (i :: w) y hy).eq_of_nhds
      rw [indicator_of_notMem hy]
      by_cases hy0 : y = 0
      · subst y
        simp [jet, d, ih, (hzero w).fderiv]
      exact (hout (i :: w) y hy hy0).eq_of_nhds
  have hd : ∀ w, Differentiable ℝ (jet w (Ω.indicator f)) := by
    intro w y
    by_cases hy : y ∈ Ω
    · exact (hr w y hy).congr_of_eventuallyEq (hloc w y hy)
    by_cases hy0 : y = 0
    · subst y; rw [hj w]; exact (hzero w).differentiableAt
    exact ((hasFDerivAt_const (0 : ℝ) y).congr_of_eventuallyEq (hout w y hy hy0)).differentiableAt
  refine ⟨?_, hj⟩
  suffices ∀ n : ℕ, ∀ w, ContDiff ℝ (n : ℕ∞ω) (jet w (Ω.indicator f)) from
    contDiff_infty.mpr fun n => this n []
  intro n
  induction n with
  | zero => intro w; simpa using (hd w).continuous
  | succ n ih =>
    intro w
    rw [Nat.cast_succ, contDiff_succ_iff_fderiv]
    refine ⟨hd w, by simp, ?_⟩
    let j : (E →L[ℝ] ℝ) ≃L[ℝ] E := ContinuousLinearEquiv.piRing I
    have hh : ContDiff ℝ (n : ℕ∞ω) (j ∘ fderiv ℝ (jet w (Ω.indicator f))) := by
      apply contDiff_pi.mpr
      intro i
      exact ih (i :: w)
    simpa [Function.comp_def] using j.symm.contDiff.comp hh


end RemovableProof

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



section GrowthLemmas
variable {T μ : ℝ} {ρ f h : Fn}

namespace GrowthBase
private theorem smooth_d (hf : Smooth T f) (i : I) : Smooth T (d i f) :=
  fun p hp => ((hf p hp).fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const

private theorem smooth_jet (hf : Smooth T f) (w : List I) : Smooth T (jet w f) := by
  induction w with
  | nil => exact hf
  | cons i w ih => exact smooth_d ih i

private theorem append_one (w : List I) (i : I) : jet (w ++ [i]) f = jet w (d i f) := by
  induction w with
  | nil => rfl
  | cons j w ih => simp only [List.cons_append, jet, ih]

private theorem near (he : ∀ q ∈ J T, f q = h q) {p : E} (hp : p ∈ J T) :
    f =ᶠ[𝓝 p] h := by
  have hJ : IsOpen (J T) := isOpen_lt (continuous_apply (0 : I)).abs continuous_const
  exact (hJ.eventually_mem hp).mono he

private theorem time_jet {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) (w : List I) :
    ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ jet w (fun p => a (p 0)) = fun p => b (p 0) := by
  induction w with
  | nil => exact ⟨a, ha, rfl⟩
  | cons i w ih =>
    obtain ⟨b, hb, he⟩ := ih
    obtain ⟨hd, hs⟩ := contDiff_infty_iff_deriv.mp hb
    refine ⟨fun t => deriv b t * e i 0, hs.mul contDiff_const, ?_⟩
    rw [jet, he]
    funext p
    change fderiv ℝ (b ∘ fun q : E => q 0) p (e i) = _
    rw [((hd (p 0)).hasDerivAt.comp_hasFDerivAt p (hasFDerivAt_apply 0 p)).fderiv]
    rfl
end GrowthBase
open GrowthBase

theorem poly_time (T : ℝ) {a : ℝ → ℝ} (ha : ContDiff ℝ ∞ a) : Poly T (fun p => a (p 0)) := by
  refine ⟨fun _ _ => (ha.comp (contDiff_apply ℝ (fun _ : I => ℝ) 0)).contDiffAt, fun w => ?_⟩
  obtain ⟨b, hb, he⟩ := time_jet ha w
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := -(T+1)) (b := T+1)).exists_bound_of_continuousOn
    hb.continuous.continuousOn
  refine ⟨0, max C 0, le_max_right _ _, fun p hp => ?_⟩
  have ht : |p 0| < T+1 := hp
  simpa [he, Real.norm_eq_abs] using (hC (p 0) (abs_le.mp ht.le)).trans (le_max_left C 0)

theorem poly_const (T a : ℝ) : Poly T (fun _ => a) :=
  poly_time T (a := fun _ => a) contDiff_const

theorem poly_coord (T : ℝ) (i : I) : Poly T (fun p => p i) := by
  by_cases hi : i = 0
  · subst i
    exact poly_time T (a := id) contDiff_id
  refine ⟨fun _ _ => (contDiff_apply ℝ (fun _ : I => ℝ) i).contDiffAt, fun w => ?_⟩
  induction w using List.reverseRecOn with
  | nil =>
    refine ⟨1, 1, zero_le_one, fun p _ => ?_⟩
    simp only [jet, pow_one, one_mul, abs_one, mul_one]
    have h : |p i| ≤ 1 + p i ^ 2 := by nlinarith [sq_abs (p i), sq_nonneg (|p i| - 1)]
    apply h.trans
    unfold radiusSq
    have hi' : i = 1 ∨ i = 2 ∨ i = 3 := by fin_cases i <;> first | contradiction | decide
    rcases hi' with rfl | rfl | rfl <;>
      linarith [sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3)]
  | append_singleton w j _ =>
    have he : d j (fun p => p i) = fun _ => e j i := by
      funext p
      unfold d
      rw [(hasFDerivAt_apply i p).fderiv]
      rfl
    rw [append_one, he]
    exact (poly_const T (e j i)).2 w

theorem Growth.zero (T : ℝ) (ρ : Fn) : Growth T ρ (fun _ => 0) := by
  refine ⟨fun _ _ => contDiffAt_const, fun w => ?_⟩
  have he : jet w (fun _ => 0) = fun _ => 0 := by
    induction w with
    | nil => rfl
    | cons i w ih => funext p; simp [jet, ih, d, fderiv_fun_const]
  exact ⟨0, 0, le_rfl, fun p _ => by simp [he]⟩

theorem Growth.congr (hf : Growth T ρ f) (he : ∀ p ∈ J T, f p = h p) : Growth T ρ h := by
  refine ⟨fun p hp => (hf.1 p hp).congr_of_eventuallyEq (near he hp).symm, fun w => ?_⟩
  obtain ⟨n, C, hC, hB⟩ := hf.2 w
  refine ⟨n, C, hC, fun p hp => ?_⟩
  have hj : jet w f =ᶠ[𝓝 p] jet w h := by
    clear hB
    induction w with
    | nil => exact near he hp
    | cons i w ih =>
      filter_upwards [ih.fderiv (𝕜 := ℝ)] with q hq
      simp only [jet, d, hq]
  rw [← hj.eq_of_nhds]
  exact hB p hp

theorem Growth.add (hf : Growth T ρ f) (hh : Growth T ρ h) : Growth T ρ (fun p => f p + h p) := by
  refine ⟨fun p hp => (hf.1 p hp).add (hh.1 p hp), fun w => ?_⟩
  have he : ∀ p ∈ J T, jet w (fun q => f q + h q) p = jet w f p + jet w h p := by
    induction w with
    | nil => exact fun _ _ => rfl
    | cons i w ih =>
      intro p hp
      have hj : jet w (fun q => f q + h q) =ᶠ[𝓝 p] fun q => jet w f q + jet w h q := near ih hp
      simp only [jet, d, hj.fderiv_eq (𝕜 := ℝ), fderiv_fun_add
        ((smooth_jet hf.1 w p hp).differentiableAt (by simp))
        ((smooth_jet hh.1 w p hp).differentiableAt (by simp)), add_apply]
  obtain ⟨n, C, hC, hB⟩ := hf.2 w
  obtain ⟨m, D, hD, hA⟩ := hh.2 w
  refine ⟨max n m, C+D, add_nonneg hC hD, fun p hp => ?_⟩
  have hr : 1 ≤ 1 + radiusSq p := le_add_of_nonneg_right (by unfold radiusSq; positivity)
  rw [he p hp, add_mul, add_mul]
  apply (abs_add_le _ _).trans
  exact add_le_add ((hB p hp).trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hr (le_max_left n m)) hC) (abs_nonneg _)))
    ((hA p hp).trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hr (le_max_right n m)) hD) (abs_nonneg _)))

theorem Growth.sub (hf : Growth T ρ f) (hh : Growth T ρ h) : Growth T ρ (fun p => f p - h p) := by
  simp only [sub_eq_add_neg]
  apply hf.add
  refine ⟨fun p hp => (hh.1 p hp).neg, fun w => ?_⟩
  have he : jet w (fun q => -h q) = fun q => -jet w h q := by
    induction w with
    | nil => rfl
    | cons i w ih => funext p; simp [jet, d, ih, fderiv_fun_neg]
  simpa only [he, abs_neg] using hh.2 w

theorem Growth.d (hf : Growth T ρ f) (i : I) : Growth T ρ (InverseWall.d i f) := by
  refine ⟨smooth_d hf.1 i, fun w => ?_⟩
  rw [← append_one]
  exact hf.2 (w ++ [i])

theorem Growth.sum {α : Type} [Fintype α] {a : α → Fn} (ha : ∀ i, Growth T ρ (a i)) :
    Growth T ρ (fun p => ∑ i, a i p) := by
  classical
  suffices h : ∀ s : Finset α, Growth T ρ (fun p => ∑ i ∈ s, a i p) from h Finset.univ
  intro s
  induction s using Finset.induction_on with
  | empty => simpa using Growth.zero T ρ
  | @insert i s hi ih => simpa only [Finset.sum_insert hi] using (ha i).add ih

theorem Growth.poly (hf : Rapid T μ f) (hμ : 0 < μ) : Poly T f := by
  refine ⟨hf.1, fun w => ?_⟩
  obtain ⟨n, C, hC, hB⟩ := hf.2 w
  refine ⟨n, C, hC, fun p hp => ?_⟩
  apply (hB p hp).trans
  apply mul_le_mul_of_nonneg_left _ (by unfold radiusSq; positivity)
  rw [weight, abs_of_pos (Real.exp_pos _), abs_one, Real.exp_le_one_iff]
  exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hμ.le) (Real.sqrt_nonneg _)
end GrowthLemmas


namespace GrowthJet

variable {T : ℝ} {ρ f h : Fn} {n : ℕ}

private def Val (T : ℝ) (ρ f : Fn) :=
  ∃ (m : ℕ) (C : ℝ), 0 ≤ C ∧ ∀ p ∈ J T, |f p| ≤ C * (1 + radiusSq p)^m * |ρ p|

private def Tr (T : ℝ) (ρ : Fn) (n : ℕ) (f : Fn) :=
  Smooth T f ∧ ∀ w : List I, w.length ≤ n → Val T ρ (jet w f)

private theorem trunc (hf : Growth T ρ f) (n : ℕ) : Tr T ρ n f :=
  ⟨hf.1, fun w _ => hf.2 w⟩

private theorem full (hf : ∀ n, Tr T ρ n f) : Growth T ρ f :=
  ⟨(hf 0).1, fun w => (hf w.length).2 w le_rfl⟩

private theorem lastD (w : List I) (i : I) : jet (w ++ [i]) f = jet w (d i f) := by
  induction w with
  | nil => rfl
  | cons j w ih => simp only [List.cons_append, jet, ih]

private theorem Tr.prev (hf : Tr T ρ (n+1) f) : Tr T ρ n f :=
  ⟨hf.1, fun w hw => hf.2 w (Nat.le_succ_of_le hw)⟩

private theorem Tr.diff (hf : Tr T ρ (n+1) f) (i : I) : Tr T ρ n (d i f) := by
  refine ⟨fun p hp => ((hf.1 p hp).fderiv_right (m := ∞) (by simp)).clm_apply
    contDiffAt_const, fun w hw => ?_⟩
  rw [← lastD]
  exact hf.2 _ (by simpa using hw)

private theorem Tr.val (hf : Tr T ρ n f) : Val T ρ f := hf.2 [] (Nat.zero_le _)

private theorem Tr.congr (hf : Tr T ρ n f) (he : ∀ p ∈ J T, f p = h p) : Tr T ρ n h := by
  have ho : IsOpen (J T) := isOpen_lt (continuous_apply 0).abs continuous_const
  have hj (w : List I) (p : E) (hp : p ∈ J T) : jet w h =ᶠ[𝓝 p] jet w f := by
    induction w with
    | nil => filter_upwards [ho.mem_nhds hp] with q hq using (he q hq).symm
    | cons i w ih =>
      filter_upwards [ih.fderiv (𝕜 := ℝ)] with q hq
      exact congrArg (fun L : E →L[ℝ] ℝ => L (e i)) hq
  refine ⟨fun p hp => (hf.1 p hp).congr_of_eventuallyEq (hj [] p hp), fun w hw => ?_⟩
  obtain ⟨k, C, hC, hbound⟩ := hf.2 w hw
  exact ⟨k, C, hC, fun p hp => (hj w p hp).eq_of_nhds.symm ▸ hbound p hp⟩

private theorem zero (hf : Smooth T f) (hv : Val T ρ f) : Tr T ρ 0 f := by
  refine ⟨hf, fun w hw => ?_⟩
  have : w = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hw)
  subst w
  exact hv

private theorem succ (hf : Tr T ρ n f) (hd : ∀ i, Tr T ρ n (d i f)) : Tr T ρ (n+1) f := by
  refine ⟨hf.1, fun w => ?_⟩
  induction w using List.reverseRecOn with
  | nil => exact fun _ => hf.val
  | append_singleton w i _ =>
    rw [lastD]
    exact fun hw => (hd i).2 w (by simpa using hw)

private theorem Val.add (hf : Val T ρ f) (hh : Val T ρ h) : Val T ρ (fun p => f p + h p) := by
  obtain ⟨m, C, hC, hf⟩ := hf
  obtain ⟨k, D, hD, hh⟩ := hh
  refine ⟨m+k, C+D, add_nonneg hC hD, fun p hp => ?_⟩
  have hr : 1 ≤ 1 + radiusSq p := le_add_of_nonneg_right (by unfold radiusSq; positivity)
  rw [add_mul, add_mul]
  refine (abs_add_le _ _).trans (add_le_add ((hf p hp).trans ?_) ((hh p hp).trans ?_))
  · gcongr; exact Nat.le_add_right _ _
  · gcongr; exact Nat.le_add_left _ _

private theorem Tr.add (hf : Tr T ρ n f) (hh : Tr T ρ n h) : Tr T ρ n (fun p => f p + h p) := by
  induction n generalizing f h with
  | zero => exact zero (fun p hp => (hf.1 p hp).add (hh.1 p hp)) (hf.val.add hh.val)
  | succ n ih =>
    refine succ (ih hf.prev hh.prev) fun i => (ih (hf.diff i) (hh.diff i)).congr ?_
    intro p hp
    rw [d, d, d, fderiv_fun_add ((hf.1 p hp).differentiableAt (by simp))
      ((hh.1 p hp).differentiableAt (by simp))]
    rfl

private theorem Tr.mul (hf : Tr T ρ n f) (hh : Tr T (fun _ => 1) n h) :
    Tr T ρ n (fun p => f p * h p) := by
  induction n generalizing f h with
  | zero =>
    refine zero (fun p hp => (hf.1 p hp).mul (hh.1 p hp)) ?_
    obtain ⟨m, C, hC, bf⟩ := hf.val
    obtain ⟨k, D, hD, bh⟩ := hh.val
    refine ⟨m+k, C*D, mul_nonneg hC hD, fun p hp => ?_⟩
    rw [abs_mul, pow_add]
    refine (mul_le_mul (bf p hp) (bh p hp) (abs_nonneg _) ((abs_nonneg _).trans (bf p hp))).trans ?_
    rw [abs_one]
    exact le_of_eq (by ring)
  | succ n ih =>
    refine succ (ih hf.prev hh.prev) fun i =>
      ((ih hf.prev (hh.diff i)).add (ih (hf.diff i) hh.prev)).congr ?_
    intro p hp
    rw [d, d, d, fderiv_fun_mul ((hf.1 p hp).differentiableAt (by simp))
      ((hh.1 p hp).differentiableAt (by simp))]
    simp only [add_apply, smul_apply, smul_eq_mul]
    ring

end GrowthJet

section GrowthLemmas
variable {T μ : ℝ} {ρ f h : Fn}
open GrowthJet

theorem Growth.mul (hf : Growth T ρ f) (hh : Poly T h) : Growth T ρ (fun p => f p * h p) := by
  exact full fun n => (trunc hf n).mul (trunc hh n)

theorem Growth.inv (hf : Poly T f) {a : ℝ} (ha : 0 < a) (hl : ∀ p ∈ J T, a ≤ f p) :
    Poly T (fun p => (f p)⁻¹) := by
  have pos : ∀ p ∈ J T, 0 < f p := fun p hp => ha.trans_le (hl p hp)
  apply full
  intro n
  induction n with
  | zero =>
    refine GrowthJet.zero (fun p hp => (hf.1 p hp).inv (pos p hp).ne')
      ⟨0, a⁻¹, by positivity, fun p hp => ?_⟩
    simpa only [pow_zero, abs_one, mul_one, abs_of_pos (inv_pos.mpr (pos p hp))] using
      inv_anti₀ ha (hl p hp)
  | succ n ih =>
    refine GrowthJet.succ ih fun i => ?_
    have hpoly := (poly_const T (-1)).mul (hf.d i)
    refine ((trunc hpoly n).mul (ih.mul ih)).congr ?_
    intro p hp
    have hd := (hasDerivAt_inv (pos p hp).ne').comp_hasFDerivAt p
      ((hf.1 p hp).differentiableAt (by simp)).hasFDerivAt
    change -1 * InverseWall.d i f p * ((f p)⁻¹ * (f p)⁻¹) =
      fderiv ℝ ((fun y : ℝ => y⁻¹) ∘ f) p (e i)
    rw [hd.fderiv, smul_apply, smul_eq_mul, ← inv_pow]
    unfold InverseWall.d
    ring

theorem Growth.sqrt (hf : Poly T f) {a : ℝ} (ha : 0 < a) (hl : ∀ p ∈ J T, a ≤ f p) :
    Poly T (fun p => Real.sqrt (f p)) := by
  have pos : ∀ p ∈ J T, 0 < f p := fun p hp => ha.trans_le (hl p hp)
  apply full
  intro n
  induction n with
  | zero =>
    refine GrowthJet.zero (fun p hp => (hf.1 p hp).sqrt (pos p hp).ne') ?_
    obtain ⟨k, C, hC, hb⟩ := (hf.add (poly_const T 1)).2 []
    refine ⟨k, C, hC, fun p hp => le_trans ?_ (hb p hp)⟩
    change |Real.sqrt (f p)| ≤ |f p + 1|
    have hx := pos p hp
    rw [abs_of_nonneg (Real.sqrt_nonneg _), abs_of_pos (by positivity : 0 < f p + 1)]
    exact Real.sqrt_le_iff.mpr ⟨by positivity, by nlinarith [sq_nonneg (f p)]⟩
  | succ n ih =>
    refine GrowthJet.succ ih fun i => ?_
    have hpoly := ((poly_const T (1/2)).mul (hf.d i)).mul (hf.inv ha hl)
    refine ((trunc hpoly n).mul ih).congr ?_
    intro p hp
    have hd := ((hf.1 p hp).differentiableAt (by simp)).hasFDerivAt.sqrt (pos p hp).ne'
    unfold InverseWall.d
    rw [hd.fderiv, smul_apply, smul_eq_mul]
    have hx := pos p hp
    have hs := Real.sqrt_pos.mpr hx
    field_simp
    rw [Real.sq_sqrt hx.le]

end GrowthLemmas


namespace KineticSym

private theorem mixed {u : Fn} {p : E} (hu : ContDiffAt ℝ ∞ u p) (i j : I) :
    d i (d j u) p = d j (d i u) p := by
  have h := ((hu.fderiv_right (m := 1) (by simp)).differentiableAt one_ne_zero).hasFDerivAt
  have hd (k l : I) : d k (d l u) p = fderiv ℝ (fderiv ℝ u) p (e k) (e l) := by
    unfold d
    rw [(h.clm_apply (hasFDerivAt_const (e l) p)).fderiv]
    simp
  rw [hd, hd]
  exact (hu.isSymmSndFDerivAt (by simp)).eq _ _

private theorem symG (b : Fn) (i j : I) : g 1 b i j = g 1 b j i := by
  funext p
  unfold g
  ring

private theorem symGi (b : Fn) (p : E) (i j : I) : gi 1 b i j p = gi 1 b j i p := by
  unfold gi
  ring

private theorem symGa (b : Fn) (k i j : I) : gamma 1 b k i j = gamma 1 b k j i := by
  funext p
  unfold gamma
  simp only [symG b i j, add_comm (d i (g 1 b j _) p)]

private theorem metricDeriv {b : Fn} (hb : ContDiff ℝ ∞ b) (p : E) (i k l : I) :
    d i (g 1 b k l) p = -(d i b p * e k 0) * (e l 1 - b p * e l 0) +
      (e k 1 - b p * e k 0) * -(d i b p * e l 0) := by
  have h (a : I) := (hasFDerivAt_const (𝕜 := ℝ) (e a 1) p).fun_sub
    (((hb.differentiable (by simp) p).hasFDerivAt).fun_mul (hasFDerivAt_const (e a 0) p))
  have H := (((hasFDerivAt_const (-e k 0 * e l 0) p).fun_add ((h k).fun_mul (h l))).fun_add
    (hasFDerivAt_const (e k 2 * e l 2) p)).fun_add (hasFDerivAt_const (e k 3 * e l 3) p)
  unfold d g
  simp only [ Pi.one_apply, one_pow, div_one, H.fderiv]
  simp
  ring

private theorem gaTrace {b : Fn} (hb : ContDiff ℝ ∞ b) (p : E) (i : I) :
    (∑ k, gamma 1 b k i k p) = 0 := by
  have h₁ : (∑ k, ∑ l, gi 1 b k l p * d i (g 1 b k l) p) = 0 := by
    simp [metricDeriv hb, gi, Fin.sum_univ_four, e, Pi.single_apply]
    ring
  have h₂ : (∑ k, ∑ l, gi 1 b k l p * d k (g 1 b i l) p) =
      ∑ k, ∑ l, gi 1 b k l p * d l (g 1 b i k) p := by
    rw [Finset.sum_comm]
    simp only [symGi b p]
  simp only [gamma, ← Finset.sum_div, mul_sub, mul_add, Finset.sum_sub_distrib,
    Finset.sum_add_distrib, h₁, h₂, zero_add, sub_self, zero_div]

private theorem smoothGa {b : E → ℝ} (hb : ContDiff ℝ ∞ b) (k i j : I) :
    ContDiff ℝ ∞ (gamma 1 b k i j) := by
  have hg (a c : I) : ContDiff ℝ ∞ (g 1 b a c) := by
    unfold g
    simp only [Pi.one_apply, one_pow, div_one]
    fun_prop
  have hgi (a c : I) : ContDiff ℝ ∞ (gi 1 b a c) := by
    unfold gi
    simp only [Pi.one_apply]
    fun_prop
  have hdg (a c f : I) : ContDiff ℝ ∞ (d a (g 1 b c f)) :=
    ((hg c f).fderiv_right (by simp)).clm_apply contDiff_const
  unfold gamma
  fun_prop

private theorem dTrace {b : Fn} (hb : ContDiff ℝ ∞ b) (p : E) (i j : I) :
    (∑ k, d j (gamma 1 b k i k) p) = 0 := by
  have h : (fun q => ∑ k, gamma 1 b k i k q) = fun _ => (0 : ℝ) :=
    funext fun q => gaTrace hb q i
  have hh := congrArg (fun f : Fn => d j f p) h
  have hd (k : I) (_ : k ∈ Finset.univ) := (smoothGa hb k i k).differentiable (by simp) p
  simpa only [d, fderiv_fun_sum hd, sum_apply,
    (hasFDerivAt_const (𝕜 := ℝ) (0 : ℝ) p).fderiv, zero_apply] using hh

private theorem symRic {b : Fn} (hb : ContDiff ℝ ∞ b) (p : E) (i j : I) :
    ric 1 b i j p = ric 1 b j i p := by
  have h : (∑ k, ∑ l, gamma 1 b k j l p * gamma 1 b l i k p) =
      ∑ k, ∑ l, gamma 1 b k i l p * gamma 1 b l j k p := by
    rw [Finset.sum_comm]
    simp only [mul_comm]
  simp only [ric, Finset.sum_add_distrib, Finset.sum_sub_distrib, dTrace hb,
    symGa b _ i j, h]

end KineticSym

theorem kinetic_sym {b u : Fn} (hb : ContDiff ℝ ∞ b) (ℓ : Fn) (p : E)
    (hu : ContDiffAt ℝ ∞ u p) : Sym (kineticForm b u ℓ p) := by
  intro i j
  simp only [kineticForm, curv, met, hess, KineticSym.symRic hb p i j,
    KineticSym.mixed hu i j, KineticSym.symGa b _ i j, KineticSym.symG b i j]


theorem boost_smooth (τ L : ℝ) : ContDiff ℝ ∞ (boost τ L) := by
  have h : ContDiff ℝ ∞ (fun t : ℝ => t - τ) := contDiff_id.sub contDiff_const
  exact (contDiff_const.mul h).exp.mul (expNegInvGlue.contDiff.comp h)

namespace Trigger

private theorem deriv_off {f : ℝ → ℝ} {τ : ℝ} (hf : ∀ t ≤ τ, f t = 0) :
    ∀ t ≤ τ, deriv f t = 0 := by
  intro t ht
  by_cases hd : DifferentiableAt ℝ f t
  · rw [← hd.derivWithin (uniqueDiffWithinAt_Iic t)]
    exact ((hasDerivAt_const t (0 : ℝ)).hasDerivWithinAt.congr
      (fun s hs => hf s (le_trans hs ht)) (hf t ht)).derivWithin (uniqueDiffWithinAt_Iic t)
  · exact deriv_zero_of_not_differentiableAt hd

private theorem first {τ L t : ℝ} (ht : τ < t) :
    HasDerivAt (boost τ L) (boost τ L t * (L + (t-τ)⁻¹ ^ 2)) t := by
  have h := (hasDerivAt_id' t).sub_const τ
  have hexp : boost τ L =ᶠ[𝓝 t] fun s => Real.exp (L * (s-τ) - (s-τ)⁻¹) := by
    filter_upwards [lt_mem_nhds ht] with s hs
    rw [boost, expNegInvGlue, ite_eq_right (not_le.mpr (sub_pos.mpr hs)), sub_eq_add_neg (L * _), Real.exp_add]
  have hd := ((h.const_mul L).sub (h.fun_inv (sub_pos.mpr ht).ne')).exp.congr_of_eventuallyEq hexp
  simpa only [Pi.sub_apply, ← hexp.eq_of_nhds, mul_one, neg_div, one_div, ← inv_pow, sub_neg_eq_add] using hd

private theorem second {τ L t : ℝ} (ht : τ < t) :
    deriv (deriv (boost τ L)) t = boost τ L t * ((L + (t-τ)⁻¹ ^ 2)^2 - 2 * (t-τ)⁻¹ ^ 3) := by
  have h := ((hasDerivAt_id' t).sub_const τ).fun_inv (sub_pos.mpr ht).ne'
  have heq : deriv (boost τ L) =ᶠ[𝓝 t] fun s => boost τ L s * (L + (s-τ)⁻¹ ^ 2) := by
    filter_upwards [lt_mem_nhds ht] with s hs using (first hs).deriv
  rw [heq.deriv_eq, ((first ht).fun_mul ((h.fun_pow 2).const_add L)).deriv]
  simp only [neg_div, one_div, ← inv_pow]
  ring

end Trigger

theorem boost_est {τ L : ℝ} (hτ : τ < 0) (hL : 2 ≤ L) (t : ℝ) :
    let f := boost τ L
    0 ≤ f t ∧ 0 ≤ deriv f t ∧ L / 2 * (f t + deriv f t) ≤ deriv (deriv f) t ∧
      (0 ≤ t → Real.exp (1/τ) ≤ f t) := by
  dsimp only
  rcases le_or_gt t τ with ht | ht
  · have h : ∀ s ≤ τ, boost τ L s = 0 := by
      intro s hs
      rw [boost, expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr hs), mul_zero]
    have hd := Trigger.deriv_off h
    simp [h t ht, hd t ht, Trigger.deriv_off hd t ht, not_le.mpr (ht.trans_lt hτ)]
  have hL0 : 0 ≤ L := by linarith
  have hp := sub_pos.mpr ht
  have hb : 0 ≤ boost τ L t :=
    (mul_pos (Real.exp_pos _) (expNegInvGlue.pos_of_pos hp)).le
  rw [Trigger.second ht, (Trigger.first ht).deriv]
  refine ⟨hb, mul_nonneg hb (add_nonneg hL0 (sq_nonneg _)), ?_, ?_⟩
  · let q := (t-τ)⁻¹
    have hi : L / 2 * (1 + (L + q^2)) ≤ (L + q^2)^2 - 2*q^3 := by
      nlinarith only [sq_nonneg (q^2 - q), mul_nonneg hL0 (show 0 ≤ L - 1 by linarith),
        mul_nonneg (show 0 ≤ 3*L - 2 by linarith) (sq_nonneg q)]
    convert mul_le_mul_of_nonneg_left hi hb using 1
    ring
  · intro ht0
    have he : Real.exp (1/τ) = expNegInvGlue (-τ) := by
      rw [expNegInvGlue, ite_eq_right (by linarith : ¬ -τ ≤ 0), inv_neg, neg_neg, one_div]
    rw [he, boost]
    exact (expNegInvGlue.monotone (by linarith : -τ ≤ t-τ)).trans
      (le_mul_of_one_le_left (expNegInvGlue.pos_of_pos hp).le
        (Real.one_le_exp (mul_nonneg hL0 hp.le)))


namespace ChartJet

def baseRate (T : ℝ) (p v : E) : ℝ :=
  2 * p 1 * v 1 + 2 * p 2 * v 2 + 2 * p 3 * v 3 - 2 * (p 0 + (T+2)) * v 0

theorem denRate {T ε : ℝ} (hε : 0 < ε) (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T)
    (i j : I) :
    let v := K T ε p (e i)
    baseRate T p v + (if j = 0 then 0 else -(2 * v j)) =
      (-e i j) * den T p j ^ 2 / ε := by
  intro v
  let q : ℝ → E := fun t k => p k + t * v k
  have hq : q 0 = p := by ext k; simp [q]
  have ht (k : I) : HasDerivAt (fun t => q t k) (v k) 0 := by
    simpa [q] using (((hasDerivAt_id' (0 : ℝ)).mul_const (v k)).const_add (p k))
  have hq' : HasDerivAt q v 0 := hasDerivAt_pi.mpr ht
  have hY : HasFDerivAt (fields T ε) (fderiv ℝ (fields T ε) p) (q 0) := by
    rw [hq]
    exact ((hc.smooth p hp).differentiableAt (by simp)).hasFDerivAt
  have hv : fderiv ℝ (fields T ε) p v = e i := hc.rev p hp (e i)
  have hj := hY.comp_hasDerivAt (0 : ℝ) hq'
  rw [hv] at hj
  have hb : HasDerivAt (fun t => c T + radiusSq (q t) - (q t 0 + (T+2))^2)
      (baseRate T p v) 0 := by
    simpa [baseRate, radiusSq, hq] using!
      (((((ht 1).pow 2).add ((ht 2).pow 2)).add ((ht 3).pow 2)).const_add (c T)).sub
        (((ht 0).add_const (T+2)).pow 2)
  have hoff : HasDerivAt (fun t => if j = 0 then (0 : ℝ) else 1 - 2 * q t j)
      (if j = 0 then 0 else -(2 * v j)) 0 := by
    by_cases h : j = 0
    · simp only [h, ↓reduceIte]; exact hasDerivAt_const _ _
    · simp only [h, ↓reduceIte]; exact ((ht j).const_mul 2).const_sub 1
  have hD : HasDerivAt (fun t => den T (q t) j)
      (baseRate T p v + (if j = 0 then 0 else -(2 * v j))) 0 := hb.add hoff
  have hn : den T (q 0) j ≠ 0 := by rw [hq]; linarith [hc.denom p hp j]
  have heq := (hasDerivAt_pi.mp hj j).unique ((hasDerivAt_const (0 : ℝ) ε).div hD hn)
  rw [hq, zero_mul, zero_sub] at heq
  rw [eq_div_iff (by rw [hq] at hn; exact pow_ne_zero 2 hn)] at heq
  rw [eq_div_iff hε.ne']
  linear_combination heq

theorem jacPoly {T ε : ℝ} (hε : 0 < ε) (hc : ChartFacts T ε)
    (hD : ∀ j, Poly T (fun p => den T p j)) (i : I) :
    ∀ a, Poly T (fun p => K T ε p (e i) a) := by
  let V : E → E := fun p => K T ε p (e i)
  have hRate (j : I) : Poly T (fun p => baseRate T p (V p) +
      (if j = 0 then 0 else -(2 * V p j))) := by
    apply Growth.congr (((poly_const T (-e i j)).mul ((hD j).mul (hD j))).mul (poly_const T ε⁻¹))
    intro p hp
    simpa only [pow_two, div_eq_mul_inv] using (denRate hε hc p hp i j).symm
  have hbase : Poly T (fun p => baseRate T p (V p)) := by simpa using hRate 0
  have hspace (j : I) (hj : j ≠ 0) : Poly T (fun p => V p j) := by
    apply Growth.congr ((hbase.sub (hRate j)).mul (poly_const T (1/2)))
    intro p _
    simp only [hj, ↓reduceIte]
    ring
  have hterm (j : I) (hj : j ≠ 0) := ((poly_const T 2).mul (poly_coord T j)).mul (hspace j hj)
  have htime : Poly T (fun p => (2 * (p 0 + (T+2)))⁻¹) := by
    apply Growth.inv ((poly_const T 2).mul ((poly_coord T 0).add (poly_const T (T+2))))
      (show (0 : ℝ) < 2 by norm_num)
    intro p hp
    change |p 0| < T+1 at hp
    linarith [(abs_lt.mp hp).1]
  intro a
  by_cases ha : a = 0
  · subst a
    apply Growth.congr (((((hterm 1 (by decide)).add (hterm 2 (by decide))).add
        (hterm 3 (by decide))).sub hbase).mul htime)
    intro p hp
    change |p 0| < T+1 at hp
    have hne : 0 < p 0 + (T+2) := by linarith [(abs_lt.mp hp).1]
    change _ = V p 0
    unfold baseRate
    rw [sub_sub_cancel, mul_right_comm, mul_inv_cancel₀ (by positivity), one_mul]
  · exact hspace a ha

end ChartJet

theorem chart_growth {T ε : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hc : ChartFacts T ε) :
    ChartGrowth T ε := by
  have hsq {f : Fn} (hf : Poly T f) : Poly T (fun p => f p ^ 2) := by
    simpa only [pow_two] using hf.mul hf
  have hcube {f : Fn} (hf : Poly T f) : Poly T (fun p => f p ^ 3) := by
    simpa only [pow_succ, pow_zero, one_mul] using (hsq hf).mul hf
  have hr : Poly T radiusSq :=
    ((hsq (poly_coord T 1)).add (hsq (poly_coord T 2))).add (hsq (poly_coord T 3))
  have hD (i : I) : Poly T (fun p => den T p i) := by
    have hoff : Poly T (fun p => if i = 0 then 0 else 1 - 2 * p i) := by
      by_cases hi : i = 0
      · simpa only [hi, ↓reduceIte] using poly_const T 0
      · simpa only [hi, ↓reduceIte] using (poly_const T 1).sub ((poly_const T 2).mul (poly_coord T i))
    exact (((poly_const T (c T)).add hr).sub (hsq ((poly_coord T 0).add (poly_const T (T+2))))).add hoff
  have hInv (i : I) : Poly T (fun p => (den T p i)⁻¹) :=
    (hD i).inv (show (0 : ℝ) < 2 by norm_num) (fun p hp => (hc.denom p hp i).le)
  have hY (i : I) : Poly T (fun p => fields T ε p i) := by
    simpa only [fields, div_eq_mul_inv] using (poly_const T ε).mul (hInv i)
  have hdot : Poly T (fun p => dot (fields T ε p) (fields T ε p)) :=
    Growth.sum (a := fun i p => fields T ε p i * fields T ε p i) (fun i => (hY i).mul (hY i))
  have hB : Poly T (fun p => B (fields T ε p)) := by
    simpa only [B, div_eq_mul_inv] using (poly_const T 1).sub (hdot.mul (poly_const T (6⁻¹)))
  have hu : Poly T (seedU T ε) := by
    have hs := hB.sqrt (show (0 : ℝ) < 5/6 by norm_num) (fun p hp => (hc.localB p hp).le)
    apply hs.inv (show (0 : ℝ) < 1/2 by norm_num)
    intro p hp
    have hb := hc.localB p hp
    exact (Real.le_sqrt (by norm_num) (by linarith)).mpr (by linarith)
  refine ⟨hu, ?_, hY, fun a i => ChartJet.jacPoly hε.1 hc hD i a⟩
  exact (((poly_const T (2/3)).mul (hcube hu)).mul (poly_const T (ε^2))).mul
    (Growth.sum (a := fun i p => (den T p i)⁻¹ ^ 3) (fun i => hcube (hInv i)))


theorem uniform_elliptic {H : Ten} (hs : ContDiff ℝ ∞ H)
    (he : ∃ R : ℝ, ∀ y : E, R ≤ ‖y‖ → H y = unitForm)
    (hp : ∀ y, Strict (H y)) :
    ∃ m M : ℝ, 0 < m ∧ ∀ y v, m * dot v v ≤ pair (H y) v v ∧ pair (H y) v v ≤ M * dot v v := by
  obtain ⟨R, hR⟩ := he
  obtain ⟨z, hz⟩ := NormedSpace.sphere_nonempty (x := (0 : E)) |>.mpr (abs_nonneg R)
  rw [Metric.mem_sphere, dist_zero_right] at hz
  have rep (y : E) : ∃ x ∈ Metric.closedBall (0 : E) |R|, H x = H y := by
    rcases le_or_gt ‖y‖ |R| with hy | hy
    · exact ⟨y, by simpa [Metric.mem_closedBall] using hy, rfl⟩
    · exact ⟨z, by simp [Metric.mem_closedBall, hz],
        (hR z (hz.symm ▸ le_abs_self R)).trans (hR y ((le_abs_self R).trans hy.le)).symm⟩
  have hd (v : E) (hv : v ≠ 0) : 0 < dot v v := by
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
    exact Finset.sum_pos' (fun j _ => mul_self_nonneg (v j))
      ⟨i, Finset.mem_univ _, mul_self_pos.mpr hi⟩
  let S := Metric.closedBall (0 : E) |R| ×ˢ Metric.sphere (0 : E) 1
  have hS : IsCompact S := (isCompact_closedBall _ _).prod (isCompact_sphere _ _)
  have hne : S.Nonempty := (Metric.nonempty_closedBall.mpr (abs_nonneg R)).prod
    (NormedSpace.sphere_nonempty.mpr zero_le_one)
  have hn (p : E × E) (h : p ∈ S) : p.2 ≠ 0 := by
    have hv := h.2
    intro hz'
    simp [hz'] at hv
  let F := fun p : E × E => pair (H p.1) p.2 p.2 / dot p.2 p.2
  have hc : ContinuousOn F S := by
    have hH := hs.continuous
    have hpair : Continuous (fun p : E × E => pair (H p.1) p.2 p.2) := by
      unfold pair
      refine continuous_finsetSum _ fun i _ => continuous_finsetSum _ fun j _ => ?_
      exact ((((continuous_apply j).comp ((continuous_apply i).comp (hH.comp continuous_fst))).mul
        ((continuous_apply i).comp continuous_snd))).mul ((continuous_apply j).comp continuous_snd)
    exact hpair.continuousOn.div
      (show Continuous (fun p : E × E => dot p.2 p.2) by unfold dot; fun_prop).continuousOn
      (fun p h => (hd p.2 (hn p h)).ne')
  obtain ⟨a, ha, hmin⟩ := hS.exists_isMinOn hne hc
  obtain ⟨b, _, hmax⟩ := hS.exists_isMaxOn hne hc
  refine ⟨F a, F b, div_pos (hp a.1 a.2 (hn a ha)) (hd a.2 (hn a ha)), ?_⟩
  intro y v
  by_cases hv : v = 0
  · simp [hv, dot, pair]
  obtain ⟨x, hx, hxy⟩ := rep y
  let c := ‖v‖⁻¹
  have hc0 : c ≠ 0 := inv_ne_zero (norm_ne_zero_iff.mpr hv)
  have hm : (x, c • v) ∈ S := by
    refine ⟨hx, ?_⟩
    rw [Metric.mem_sphere, dist_zero_right]
    exact norm_smul_inv_norm (𝕜 := ℝ) hv
  have heq : F (x, c • v) = pair (H y) v v / dot v v := by
    have hq : pair (H y) (c • v) (c • v) = c ^ 2 * pair (H y) v v := by
      simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      apply Finset.sum_congr rfl; intro i _
      apply Finset.sum_congr rfl; intro j _
      ring
    have hd' : dot (c • v) (c • v) = c ^ 2 * dot v v := by
      simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      apply Finset.sum_congr rfl; intro i _
      ring
    dsimp only [F]
    rw [hxy, hq, hd', mul_div_mul_left _ _ (pow_ne_zero 2 hc0)]
  exact ⟨(le_div_iff₀ (hd v hv)).mp ((hmin hm).trans_eq heq),
    (div_le_iff₀ (hd v hv)).mp (heq.symm.trans_le (hmax hm))⟩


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

theorem flat (u : Fn) (p : E) (i j : I) : hess 0 u p i j = d i (d j u) p := by
  have z (a b k : I) : d k (g 1 0 a b) p = 0 := by
    exact (con (g 1 0 a b p)).eq
  simp [hess,gamma,z]

theorem usq (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) :
    (B (fields T ε p))⁻¹ = seedU T ε p ^ 2 := by
  have hb : 0 < B (fields T ε p) := by linarith [hc.localB p hp]
  simp only [seedU, Function.comp_apply, U₀, inv_pow, Real.sq_sqrt hb.le]

theorem spatial (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i j : I) :
    2 * hess 0 (seedU T ε) p i j + seedL T ε p * met 0 p i j =
    seedU T ε p * seedS T ε p i j := by
  rw [flat,second hc p hp,seedS,pull,seed_pair]
  simp only [Q,Y,seedL,W,div_eq_mul_inv,mul_inv_rev,← inv_pow,usq hc p hp]
  ring

theorem energy (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i j : I) :
    seedU T ε p * hess 0 (seedU T ε) p i j - 3 * d i (seedU T ε) p * d j (seedU T ε) p =
    seedU T ε p ^ 4 / 2 * dot (Y T ε p i) (Y T ε p j) -
    seedU T ε p ^ 4 / 3 * W T ε p * met 0 p i j := by
  rw [flat,second hc p hp,(derU hc p hp i).eq,(derU hc p hp j).eq]
  ring

theorem tr (p : E) (M : Form) : (∑ i, ∑ j, gi 1 0 i j p * M i j) =
    -M 0 0 + M 1 1 + M 2 2 + M 3 3 := by
  norm_num [I,Fin.sum_univ_succ,gi,e,Pi.single_apply,add_assoc]

theorem normD (T : ℝ) (p : E) (a : I) :
    -(D T a 0 p)^2 + (D T a 1 p)^2 + (D T a 2 p)^2 + (D T a 3 p)^2 =
    4 * (den T p a - c T) := by
  fin_cases a <;> norm_num [D,e,Pi.single_apply,den,radiusSq] <;> ring

theorem traceY (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (hε : ε ≠ 0) :
    -dot (Y T ε p 0) (Y T ε p 0) + dot (Y T ε p 1) (Y T ε p 1) +
    dot (Y T ε p 2) (Y T ε p 2) + dot (Y T ε p 3) (Y T ε p 3) =
    4 * W T ε p - 4 * c T / ε^2 * ∑ a, fields T ε p a ^ 4 := by
  simp only [dot,W,← Finset.sum_neg_distrib,← Finset.sum_add_distrib,Finset.mul_sum,
    ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro a _
  have hn : den T p a ≠ 0 := by linarith [hc.denom p hp a]
  simp only [Y,dfield hc p hp,fields]
  field_simp
  linear_combination normD T p a

theorem scalar (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (hε : ε ≠ 0) :
    potential 0 (seedU T ε) (seedL T ε) p = P₀ T ε (fields T ε p) := by
  let u := seedU T ε
  let M : Form := fun i j => u p * hess 0 u p i j - 3 * d i u p * d j u p
  have identity : potential 0 u (seedL T ε) p =
      (∑ i, ∑ j, gi 1 0 i j p * M i j) - u p * seedL T ε p := by
    unfold potential box gradSq
    simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    unfold M; ring
  rw [identity,tr]
  simp only [M,u,energy hc p hp]
  have h0 : met 0 p 0 0 = -1 := by norm_num [met,g,e,Pi.single_apply]
  have h1 : met 0 p 1 1 = 1 := by norm_num [met,g,e,Pi.single_apply]
  have h2 : met 0 p 2 2 = 1 := by norm_num [met,g,e,Pi.single_apply]
  have h3 : met 0 p 3 3 = 1 := by norm_num [met,g,e,Pi.single_apply]
  rw [h0,h1,h2,h3,P₀]
  simp only [seedL,div_eq_mul_inv,mul_inv_rev,← inv_pow,usq hc p hp]
  have t := traceY hc p hp hε
  unfold W at t ⊢
  linear_combination (seedU T ε p ^ 4 / 2) * t

end SeedCalc

theorem seed_id {T ε : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hc : ChartFacts T ε) :
    SeedId T ε := by
  exact ⟨SeedCalc.spatial hc, fun p hp => SeedCalc.scalar hc p hp hε.1.ne', seed_strict hc⟩



section BoundLemmas
variable {T μ : ℝ} {ρ f h : Fn}
theorem uniform_const (T a : ℝ) : Uniform T (fun _ => a) := by
  exact ⟨|a|, abs_nonneg _, fun _ _ => by simp⟩
theorem Bound.congr (hf : Bound T ρ f) (he : ∀ p ∈ J T, f p = h p) : Bound T ρ h := by
  obtain ⟨C, hC, hCf⟩ := hf
  exact ⟨C, hC, fun p hp => (he p hp) ▸ hCf p hp⟩
theorem Bound.add (hf : Bound T ρ f) (hh : Bound T ρ h) : Bound T ρ (fun p => f p + h p) := by
  obtain ⟨C, hC, hCf⟩ := hf
  obtain ⟨D, hD, hDh⟩ := hh
  refine ⟨C + D, add_nonneg hC hD, fun p hp => ?_⟩
  rw [add_mul]
  exact (abs_add_le _ _).trans (add_le_add (hCf p hp) (hDh p hp))
theorem Bound.sub (hf : Bound T ρ f) (hh : Bound T ρ h) : Bound T ρ (fun p => f p - h p) := by
  obtain ⟨C, hC, hCf⟩ := hf
  obtain ⟨D, hD, hDh⟩ := hh
  refine ⟨C + D, add_nonneg hC hD, fun p hp => ?_⟩
  rw [add_mul]
  exact (abs_sub _ _).trans (add_le_add (hCf p hp) (hDh p hp))
theorem Bound.mul (hf : Bound T ρ f) (hh : Uniform T h) : Bound T ρ (fun p => f p * h p) := by
  obtain ⟨C, hC, hCf⟩ := hf
  obtain ⟨D, hD, hDh⟩ := hh
  refine ⟨C * D, mul_nonneg hC hD, fun p hp => ?_⟩
  rw [abs_mul, mul_right_comm C D]
  exact mul_le_mul (hCf p hp) (by simpa using hDh p hp) (abs_nonneg _)
    ((abs_nonneg _).trans (hCf p hp))
theorem Bound.sum {α : Type} [Fintype α] {a : α → Fn} (ha : ∀ i, Bound T ρ (a i)) :
    Bound T ρ (fun p => ∑ i, a i p) := by
  unfold Bound at ha
  choose C hC hm using ha
  refine ⟨∑ i, C i, Finset.sum_nonneg (fun i _ => hC i), fun p hp => ?_⟩
  rw [Finset.sum_mul]
  exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => hm i p hp)
theorem Bound.uniform (hf : Sharp T μ f) (hμ : 0 < μ) : Uniform T f := by
  obtain ⟨C, hC, hCf⟩ := hf
  refine ⟨C, hC, fun p hp => (hCf p hp).trans (mul_le_mul_of_nonneg_left ?_ hC)⟩
  exact Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hμ.le)
    (Real.sqrt_nonneg _))
end BoundLemmas

namespace SeedControl
open SeedCalc

theorem den_linear {T ε : ℝ} (hT : 0 < T) (hc : ChartFacts T ε)
    (p : E) (hp : p ∈ J T) (a i : I) : |D T a i p| ≤ (4*T+6) * den T p a := by
  have hd := hc.denom p hp a
  have hC : 1 ≤ 4*T+6 := by linarith
  by_cases hi : i = 0
  · subst i
    have h0 : D T a 0 p = -2 * (p 0 + (T+2)) := by
      by_cases ha : a = 0 <;> simp [D, e, ha] <;> ring
    rw [h0]
    apply le_trans (b := 4*T+6)
    · change |p 0| < T + 1 at hp
      obtain ⟨hl, hr⟩ := abs_lt.mp hp
      exact abs_le.mpr ⟨by linarith, by linarith⟩
    · exact le_mul_of_one_le_right (by linarith) (by linarith)
  have h0 : e i 0 = 0 := by simp [e, Ne.symm hi]
  have hr : radiusSq (e i) = 1 := by
    fin_cases i <;> first | exact (hi rfl).elim | norm_num [radiusSq, e, Pi.single_apply]
  have ht (t : ℝ) (ht : t^2 = 1) : 2 < den T p a + t * D T a i p + 1 := by
    have hmem : p + t • e i ∈ J T := by
      change |(p + t • e i) 0| < T + 1
      simpa [h0] using (show |p 0| < T + 1 from hp)
    have h := hc.denom _ hmem a
    convert h using 1
    conv_lhs => rhs; rw [← ht, ← mul_one (t^2), ← hr]
    simp only [den, D, radiusSq, Pi.add_apply, Pi.smul_apply, smul_eq_mul, h0]
    split <;> ring
  apply le_trans (b := den T p a)
  · exact abs_le.mpr ⟨by linarith [ht 1 (by norm_num)], by linarith [ht (-1) (by norm_num)]⟩
  · exact le_mul_of_one_le_left (by linarith) hC

end SeedControl

theorem seed_bounds {T ε : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hc : ChartFacts T ε) :
    SeedBounds T ε := by
  have hden (a : I) : Uniform T (fun p => (den T p a)⁻¹) := by
    refine ⟨1, by norm_num, fun p hp => ?_⟩
    have hd : 1 ≤ den T p a := by linarith [hc.denom p hp a]
    rw [one_mul, abs_of_pos (inv_pos.mpr (by linarith : 0 < den T p a))]
    exact inv_le_one_of_one_le₀ hd
  have hu : Uniform T (seedU T ε) := by
    refine ⟨2, by norm_num, fun p hp => ?_⟩
    rw [mul_one, abs_of_nonneg (le_trans zero_le_one (hc.lower p hp))]
    have hs : 1/2 ≤ Real.sqrt (B (fields T ε p)) :=
      Real.le_sqrt_of_sq_le (by linarith [hc.localB p hp])
    exact (inv_le_iff_one_le_mul₀ (by linarith : 0 < Real.sqrt (B (fields T ε p)))).mpr
      (by linarith)
  have cube {f : Fn} (h : Uniform T f) : Uniform T (fun p => f p ^ 3) :=
    ((h.mul h).mul h).congr (fun p _ => by ring)
  refine ⟨hu, fun i => ?_, ?_⟩
  · have hy (a : I) : Uniform T (fun p => fields T ε p a) := by
      simpa only [fields, div_eq_mul_inv] using (uniform_const T ε).mul (hden a)
    have hdy (a : I) : Uniform T (fun p => fderiv ℝ (fields T ε) p (e i) a) := by
      refine ⟨4*T+6, by positivity, fun p hp => ?_⟩
      have hd : 1 ≤ den T p a := by linarith [hc.denom p hp a]
      have hd' : 0 < den T p a := by linarith
      dsimp only
      rw [SeedCalc.dfield hc p hp i a, mul_one, abs_mul, abs_mul, abs_neg,
        abs_of_pos hε.1, abs_of_nonneg (sq_nonneg _), inv_pow, ← div_eq_mul_inv,
        div_mul_eq_mul_div, div_le_iff₀ (sq_pos_of_pos hd')]
      calc
        ε * |SeedCalc.D T a i p| ≤ |SeedCalc.D T a i p| :=
          mul_le_of_le_one_left (abs_nonneg _) hε.2
        _ ≤ (4*T+6) * den T p a := SeedControl.den_linear hT hc p hp a i
        _ ≤ (4*T+6) * den T p a ^ 2 :=
          mul_le_mul_of_nonneg_left (by nlinarith) (by positivity)
    have hdot : Uniform T (fun p => dot (fields T ε p) (fderiv ℝ (fields T ε) p (e i))) :=
      Bound.sum (fun a => (hy a).mul (hdy a))
    exact (((cube hu).mul (uniform_const T (6:ℝ)⁻¹)).mul hdot).congr
      (fun p hp => by rw [SeedCalc.du hc p hp i, div_eq_mul_inv])
  · exact (((uniform_const T (2/3)).mul (cube hu)).mul (uniform_const T (ε^2))).mul
      (Bound.sum (fun a => cube (hden a)))



namespace WallJets

variable {T μ : ℝ} {b f h : Fn}

-- Polynomials in wall jets with no constant term.
inductive Term (b : Fn) : Fn → Prop
  | basic (w : List I) : Term b (jet w b)
  | add {f h : Fn} : Term b f → Term b h → Term b (fun p => f p + h p)
  | mul {f h : Fn} : Term b f → Term b h → Term b (fun p => f p * h p)
  | scale (a : ℝ) {f : Fn} : Term b f → Term b (fun p => a * f p)

theorem Term.sub (hf : Term b f) (hh : Term b h) : Term b (fun p => f p - h p) := by
  simpa only [neg_one_mul, sub_eq_add_neg] using hf.add (hh.scale (-1))

theorem Term.sum {a : I → Fn} (ha : ∀ i, Term b (a i)) : Term b (fun p => ∑ i, a i p) := by
  simpa only [Fin.sum_univ_four] using (((ha 0).add (ha 1)).add (ha 2)).add (ha 3)

theorem Term.smooth (hf : Term b f) (hb : ContDiff ℝ ∞ b) : ContDiff ℝ ∞ f := by
  induction hf with
  | basic w =>
    induction w with
    | nil => exact hb
    | cons i w ih => exact (ih.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const
  | add _ _ ih ik => exact ih.add ik
  | mul _ _ ih ik => exact ih.mul ik
  | scale a _ ih => exact contDiff_const.mul ih

theorem Term.dv (hf : Term b f) (hb : ContDiff ℝ ∞ b) (i : I) : Term b (d i f) := by
  induction hf with
  | basic w => exact Term.basic (i :: w)
  | @add f h hf hh ih ik =>
    convert ih.add ik using 1
    funext p
    change fderiv ℝ (f + h) p (e i) = _
    rw [fderiv_add ((hf.smooth hb).differentiable (by simp) p)
      ((hh.smooth hb).differentiable (by simp) p)]
    rfl
  | @mul f h hf hh ih ik =>
    convert (hf.mul ik).add (hh.mul ih) using 1
    funext p
    change fderiv ℝ (f * h) p (e i) = _
    rw [fderiv_mul ((hf.smooth hb).differentiable (by simp) p)
      ((hh.smooth hb).differentiable (by simp) p)]
    rfl
  | scale a hf ih =>
    convert ih.scale a using 1
    funext p
    unfold d
    rw [fderiv_const_mul ((hf.smooth hb).differentiable (by simp) p)]
    rfl

theorem Term.sharp (hf : Term b f) (hμ : 0 < μ) (hb : Wall T μ b) : Sharp T μ f := by
  induction hf with
  | basic w =>
    obtain ⟨C, hC⟩ := hb.decay w
    refine ⟨|C|, abs_nonneg _, fun p hp => (hC p hp).trans ?_⟩
    exact mul_le_mul_of_nonneg_right (le_abs_self _) (Real.exp_pos _).le
  | add _ _ ih ik => exact ih.add ik
  | mul _ _ ih ik => exact ih.mul (ik.uniform hμ)
  | scale a _ ih => simpa only [mul_comm _ a] using ih.mul (uniform_const T a)

theorem Term.rapid (hf : Term b f) (hμ : 0 < μ) (hb : Wall T μ b) : Rapid T μ f := by
  refine ⟨fun _ _ => (hf.smooth hb.smooth).contDiffAt, fun w => ?_⟩
  have hw : Term b (jet w f) := by
    induction w with
    | nil => exact hf
    | cons i w ih => exact ih.dv hb.smooth i
  obtain ⟨C, hC, h⟩ := hw.sharp hμ hb
  refine ⟨0, C, hC, fun p hp => ?_⟩
  simpa only [pow_zero, mul_one, abs_of_pos (show 0 < weight μ p from Real.exp_pos _)] using h p hp

theorem Term.off (hf : Term b f) (hb : Wall T μ b) : ∀ p : E, p 0 < 0 → f p = 0 := by
  induction hf with
  | basic w =>
    induction w with
    | nil => exact fun p hp => hb.off p hp.le
    | cons i w ih =>
      intro p hp
      have he : jet w b =ᶠ[𝓝 p] (fun _ => 0) := by
        filter_upwards [(isOpen_lt (continuous_apply (0 : I)) continuous_const).mem_nhds hp]
          with q hq using ih q hq
      rw [jet, d, he.fderiv_eq, fderiv_fun_const]
      rfl
  | add _ _ ih ik => intro p hp; simp [ih p hp, ik p hp]
  | mul _ _ ih ik => intro p hp; simp [ih p hp]
  | scale a _ ih => intro p hp; simp [ih p hp]

theorem shift (b : Fn) : Term b b := Term.basic []

theorem metric (b : Fn) (i j : I) : Term b (fun p => met b p i j - met 0 p i j) := by
  have hb := shift b
  convert (hb.scale (-(e i 1 * e j 0 + e i 0 * e j 1))).add
    ((hb.mul hb).scale (e i 0 * e j 0)) using 1
  funext p
  simp only [met, g, Pi.zero_apply, Pi.one_apply]
  ring

theorem inverse (b : Fn) (i j : I) : Term b (fun p => gi 1 b i j p - gi 1 0 i j p) := by
  have hb := shift b
  convert (hb.scale (-(e i 1 * e j 0 + e i 0 * e j 1))).sub
    ((hb.mul hb).scale (e i 1 * e j 1)) using 1
  funext p
  simp only [gi, Pi.zero_apply, Pi.one_apply]
  ring

theorem dg (hb : ContDiff ℝ ∞ b) (i j k : I) : Term b (d i (g 1 b j k)) := by
  convert (metric b j k).dv hb i using 1
  funext p
  unfold d met
  let a := g 1 0 j k p
  change _ = fderiv ℝ (fun y => g 1 b j k y - a) p (e i)
  rw [fderiv_sub_const]

theorem conn (hb : ContDiff ℝ ∞ b) (k i j : I) : Term b (gamma 1 b k i j) := by
  unfold gamma
  simp only [div_eq_inv_mul]
  apply Term.scale
  apply Term.sum
  intro l
  have hf := ((dg hb i j l).add (dg hb j i l)).sub (dg hb l i j)
  convert ((inverse b k l).mul hf).add (hf.scale (gi 1 0 k l 0)) using 1
  funext p
  change _ = (gi 1 b k l p - gi 1 0 k l p) * _ + gi 1 0 k l p * _
  ring

theorem ricci (hb : ContDiff ℝ ∞ b) (i j : I) : Term b (ric 1 b i j) := by
  unfold ric
  apply Term.sum
  intro k
  apply Term.add (((conn hb k i j).dv hb k).sub ((conn hb k i k).dv hb j))
  apply Term.sum
  intro l
  exact ((conn hb k k l).mul (conn hb l i j)).sub ((conn hb k j l).mul (conn hb l i k))

end WallJets

theorem wall_bounds {T μ : ℝ} {b : Fn} (hμ : 0 < μ) (hb : Wall T μ b) :
    WallBounds T μ b := by
  refine ⟨(WallJets.shift b).sharp hμ hb, fun i j => (WallJets.metric b i j).sharp hμ hb,
    fun i j => (WallJets.inverse b i j).sharp hμ hb,
    fun k i j => (WallJets.conn hb.smooth k i j).sharp hμ hb,
    fun i j => (WallJets.ricci hb.smooth i j).sharp hμ hb, ?_⟩
  exact fun p hp i j => ⟨sub_eq_zero.mp ((WallJets.metric b i j).off hb p hp),
    (WallJets.ricci hb.smooth i j).off hb p hp,
    fun k => (WallJets.conn hb.smooth k i j).off hb p hp⟩

theorem wall_rapid {T μ : ℝ} {b : Fn} (hμ : 0 < μ) (hb : Wall T μ b) :
    WallRapid T μ b := by
  exact ⟨(WallJets.shift b).rapid hμ hb, fun i j => (WallJets.metric b i j).rapid hμ hb,
    fun i j => (WallJets.inverse b i j).rapid hμ hb,
    fun k i j => (WallJets.conn hb.smooth k i j).rapid hμ hb,
    fun i j => (WallJets.ricci hb.smooth i j).rapid hμ hb⟩


namespace WeightCalc

def R (p : E) := Real.sqrt (1 + radiusSq p)

theorem radNN (p : E) : 0 ≤ radiusSq p := by
  unfold radiusSq
  positivity

theorem oneR (p : E) : 1 ≤ R p := Real.one_le_sqrt.mpr (le_add_of_nonneg_right (radNN p))

theorem posR (p : E) : 0 < R p := zero_lt_one.trans_le (oneR p)

theorem polyR (T : ℝ) : Poly T R := by
  have h (i : I) : Poly T (fun p => p i ^ 2) := by
    simpa only [pow_two] using (poly_coord T i).mul (poly_coord T i)
  exact ((poly_const T 1).add (((h 1).add (h 2)).add (h 3))).sqrt zero_lt_one
    (fun p _ => le_add_of_nonneg_right (radNN p))

theorem diffR (p : E) : DifferentiableAt ℝ R p := by
  have h : 0 < 1 + radiusSq p := zero_lt_one.trans_le (le_add_of_nonneg_right (radNN p))
  unfold R
  apply DifferentiableAt.sqrt (f := fun x => 1 + radiusSq x) _ h.ne'
  unfold radiusSq
  fun_prop

def M (μ : ℝ) (i : I) (p : E) := -μ * d i R p

theorem dW (μ : ℝ) (i : I) : d i (weight μ) = fun p => weight μ p * M μ i p := by
  funext p
  change fderiv ℝ (fun x => Real.exp (-μ * R x)) p (e i) = _
  rw [fderiv_exp ((diffR p).const_mul (-μ)), fderiv_const_mul (diffR p)]
  rfl

theorem smoothW (T μ : ℝ) : Smooth T (weight μ) := fun p hp =>
  (((poly_const T (-μ)).mul (polyR T)).1 p hp).exp

theorem polyM (T μ : ℝ) (i : I) : Poly T (M μ i) :=
  (poly_const T (-μ)).mul ((polyR T).d i)

theorem dprod {f g : Fn} {p : E} (hf : DifferentiableAt ℝ f p)
    (hg : DifferentiableAt ℝ g p) (i : I) :
    d i (fun x => f x * g x) p = f p * d i g p + g p * d i f p := by
  unfold d
  rw [fderiv_fun_mul hf hg]
  rfl

theorem factor (T μ : ℝ) (w : List I) :
    ∃ f, Poly T f ∧ ∀ p ∈ J T, jet w (weight μ) p = weight μ p * f p := by
  induction w with
  | nil => exact ⟨_, poly_const T 1, fun _ _ => (mul_one _).symm⟩
  | cons i w ih =>
    obtain ⟨f, hf, he⟩ := ih
    refine ⟨_, (hf.d i).add (hf.mul (polyM T μ i)), ?_⟩
    intro p hp
    have ho : IsOpen (J T) := isOpen_lt (continuous_apply (0 : I)).abs continuous_const
    have hl : jet w (weight μ) =ᶠ[𝓝 p] fun x => weight μ x * f x :=
      (ho.eventually_mem hp).mono he
    have hd : d i (jet w (weight μ)) p = d i (fun x => weight μ x * f x) p :=
      DFunLike.congr_fun (hl.fderiv_eq (𝕜 := ℝ)) (e i)
    rw [jet, hd, dprod ((smoothW T μ p hp).differentiableAt (by simp))
      ((hf.1 p hp).differentiableAt (by simp)), dW]
    ring

end WeightCalc

open WeightCalc in
theorem weight_rapid (T μ : ℝ) (hμ : 0 < μ) : Rapid T μ (weight μ) := by
  refine ⟨smoothW T μ, fun w => ?_⟩
  obtain ⟨f, hf, he⟩ := factor T μ w
  obtain ⟨n, C, hC, h⟩ := hf.2 []
  refine ⟨n, C, hC, fun p hp => ?_⟩
  rw [he p hp, abs_mul, mul_comm]
  exact mul_le_mul_of_nonneg_right (by simpa only [jet, abs_one, mul_one] using h p hp) (abs_nonneg _)

namespace WeightCalc

def radial (i : I) (p : E) := p 1 * e i 1 + p 2 * e i 2 + p 3 * e i 3

theorem dR_mul (i : I) : (fun p => R p * d i R p) = radial i := by
  funext p
  have h (j : I) := (hasFDerivAt_apply (𝕜 := ℝ) j p).pow 2
  have hpos : 0 < 1 + radiusSq p := zero_lt_one.trans_le (le_add_of_nonneg_right (radNN p))
  have hd := ((hasFDerivAt_const (𝕜 := ℝ) (1 : ℝ) p).add
    (((h 1).add (h 2)).add (h 3))).sqrt hpos.ne'
  have hp := posR p
  have he : fderiv ℝ R p = _ := hd.fderiv
  unfold d radial
  rw [he]
  unfold R at hp ⊢
  simp only [smul_apply, add_apply,
    ContinuousLinearMap.proj_apply, smul_eq_mul,
    nsmul_eq_mul, Nat.cast_ofNat, Nat.reduceSub, pow_one, zero_add, radiusSq, Pi.add_apply] at hp ⊢
  field_simp

theorem dR_uniform (T : ℝ) (i : I) : Uniform T (d i R) := by
  refine ⟨1, zero_le_one, fun p _ => ?_⟩
  have h : |radial i p| ≤ R p := by
    fin_cases i
    · simpa [radial, e, Pi.single_apply] using (posR p).le
    all_goals
      norm_num [radial, e, Pi.single_apply, R, radiusSq]
      apply Real.abs_le_sqrt
      nlinarith [sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3)]
  rw [← dR_mul, abs_mul, abs_of_pos (posR p)] at h
  exact (mul_le_mul_iff_right₀ (posR p)).mp (by simpa only [mul_one] using h)

theorem ddR_uniform (T : ℝ) (i j : I) : Uniform T (d i (d j R)) := by
  have hi : Uniform T (fun p => (R p)⁻¹) := by
    refine ⟨1, zero_le_one, fun p _ => ?_⟩
    rw [abs_of_pos (inv_pos.mpr (posR p)), mul_one]
    exact inv_le_one_of_one_le₀ (oneR p)
  apply (((uniform_const T (radial j (e i))).sub
    ((dR_uniform T j).mul (dR_uniform T i))).mul hi).congr
  intro p hp
  have h (k : I) := (hasFDerivAt_apply (𝕜 := ℝ) k p).mul_const (e j k)
  have hrad : d i (radial j) p = radial j (e i) := by
    have he : fderiv ℝ (radial j) p = _ := (((h 1).add (h 2)).add (h 3)).fderiv
    unfold d
    rw [he]
    unfold radial
    simp only [smul_apply, add_apply,
      ContinuousLinearMap.proj_apply, smul_eq_mul]
    ring
  nth_rw 1 [← dR_mul] at hrad
  rw [dprod (diffR p) ((((polyR T).d j).1 p hp).differentiableAt (by simp))] at hrad
  rw [← hrad, add_sub_cancel_right, mul_comm (R p), mul_assoc, mul_inv_cancel₀ (posR p).ne', mul_one]

end WeightCalc

open WeightCalc in
theorem weight_sharp (T μ : ℝ) (hμ : 0 < μ) (i j : I) :
    Sharp T μ (d i (weight μ)) ∧ Sharp T μ (d i (d j (weight μ))) := by
  have hw : Sharp T μ (weight μ) := by
    refine ⟨1, zero_le_one, fun p _ => ?_⟩
    rw [one_mul, weight, abs_of_pos (Real.exp_pos _)]
  have hm (k : I) : Uniform T (M μ k) := (uniform_const T (-μ)).mul (dR_uniform T k)
  have hd : Uniform T (d i (M μ j)) := by
    apply ((uniform_const T (-μ)).mul (ddR_uniform T i j)).congr
    intro p hp
    change _ = fderiv ℝ (fun x => -μ * d j R x) p (e i)
    rw [fderiv_const_mul ((((polyR T).d j).1 p hp).differentiableAt (by simp))]
    rfl
  have hdw : Sharp T μ (d i (weight μ)) := by rw [dW]; exact hw.mul (hm i)
  refine ⟨hdw, ((hw.mul hd).add (hdw.mul (hm j))).congr ?_⟩
  intro p hp
  rw [dW μ j, dprod ((smoothW T μ p hp).differentiableAt (by simp))
    (((polyM T μ j).1 p hp).differentiableAt (by simp)), mul_comm (M μ j p)]

namespace WeightCalc

theorem decay {μ : ℝ} (hμ : 0 < μ) (k : ℕ) :
    ∃ A : ℝ, 0 ≤ A ∧ ∀ p, (1 + radiusSq p)^k * weight μ p ≤ A := by
  refine ⟨((2*k).factorial : ℝ) / μ^(2*k), by positivity, fun p => ?_⟩
  have hq : 0 < 1 + radiusSq p := zero_lt_one.trans_le (le_add_of_nonneg_right (radNN p))
  have he := Real.pow_div_factorial_le_exp (μ * R p) (mul_pos hμ (posR p)).le (2*k)
  rw [mul_pow, pow_mul (R p), show R p ^ 2 = 1 + radiusSq p from Real.sq_sqrt hq.le,
    div_le_iff₀ (by positivity)] at he
  change _ * Real.exp (-μ * R p) ≤ _
  rw [neg_mul, Real.exp_neg, ← div_eq_mul_inv, div_le_div_iff₀ (Real.exp_pos _) (by positivity)]
  simpa only [mul_comm] using he

end WeightCalc

open WeightCalc in
theorem rapid_at_fields {T ε μ : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1)
    (hμ : 0 < μ) (hc : ChartFacts T ε) {f : Fn} (hf : Rapid T μ f) (n : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ p ∈ J T, |f p| ≤ C * ‖fields T ε p‖ ^ n := by
  obtain ⟨m, C, hC, hb⟩ := hf.2 []
  obtain ⟨A, hA, hdec⟩ := decay hμ (m+n)
  have hc1 : 1 ≤ c T := by unfold c; linarith [sq_nonneg (2*T + 3)]
  have hc0 := zero_lt_one.trans_le hc1
  have hε0 := hε.1
  refine ⟨C * A * (c T / ε)^n, by positivity, fun p hp => ?_⟩
  have hd : 0 < den T p 0 := lt_trans (by norm_num) (hc.denom p hp 0)
  have hu : den T p 0 ≤ c T * (1 + radiusSq p) := by
    simp only [den, ↓reduceIte, add_zero]
    nlinarith [sq_nonneg (p 0 + (T+2)), mul_nonneg (sub_nonneg.mpr hc1) (radNN p)]
  have h0 : fields T ε p 0 ≤ ‖fields T ε p‖ :=
    (le_abs_self _).trans (by simpa only [Real.norm_eq_abs] using norm_le_pi_norm (fields T ε p) 0)
  have h1 : 1 ≤ (c T / ε) * (1 + radiusSq p) * ‖fields T ε p‖ := by
    have h2 : ε ≤ ‖fields T ε p‖ * den T p 0 := (div_le_iff₀ hd).mp h0
    have h3 := h2.trans (mul_le_mul_of_nonneg_left hu (norm_nonneg _))
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ hε0, one_mul, mul_comm]
    exact h3
  have hw : 0 < weight μ p := Real.exp_pos _
  have hb' : |f p| ≤ C * (1 + radiusSq p)^m * weight μ p := by
    simpa only [jet, abs_of_pos hw] using hb p hp
  have hq : 0 ≤ 1 + radiusSq p := add_nonneg zero_le_one (radNN p)
  calc
    |f p| ≤ C * (1 + radiusSq p)^m * weight μ p *
        ((c T / ε) * (1 + radiusSq p) * ‖fields T ε p‖)^n :=
      hb'.trans (le_mul_of_one_le_right (by positivity) (one_le_pow₀ h1))
    _ = C * ((1 + radiusSq p)^(m+n) * weight μ p) * (c T / ε)^n * ‖fields T ε p‖^n := by
      rw [pow_add, mul_pow, mul_pow]
      ring
    _ ≤ _ := by gcongr; exact hdec p


namespace BoostEst

variable {T μ ε : ℝ} {b : Fn}

theorem dot_nonneg (v : E) : 0 ≤ dot v v :=
  Finset.sum_nonneg fun _ _ => mul_self_nonneg _

theorem quadratic {F : Ten} (hf : ∀ i j, Sharp T μ (fun p => F p i j)) :
    ∃ C : ℝ, 0 ≤ C ∧ QBound T μ C F := by
  unfold Sharp Bound at hf
  choose c hc he using hf
  refine ⟨∑ i, ∑ j, c i j, Finset.sum_nonneg fun i _ =>
    Finset.sum_nonneg fun j _ => hc i j, ?_⟩
  intro p hp v
  have hv (i : I) : |v i| ^ 2 ≤ dot v v := by
    rw [sq_abs, sq]
    exact Finset.single_le_sum (f := fun k => v k * v k)
      (fun _ _ => mul_self_nonneg _) (Finset.mem_univ i)
  have hprod (i j : I) : |v i| * |v j| ≤ dot v v := by
    linarith only [hv i, hv j, sq_nonneg (|v i| - |v j|)]
  have hw : 0 < weight μ p := Real.exp_pos _
  unfold pair
  simp only [Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [abs_mul, abs_mul, mul_assoc]
  exact mul_le_mul (he i j p hp) (hprod i j) (mul_nonneg (abs_nonneg _) (abs_nonneg _))
    (mul_nonneg (hc i j) hw.le)

theorem enlarge {F : Ten} {C D : ℝ} (hf : QBound T μ C F) (h : C ≤ D) :
    QBound T μ D F := by
  intro p hp v
  exact (hf p hp v).trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right h (Real.exp_pos _).le) (dot_nonneg v))

theorem lower (h : Uniform T b) :
    ∃ m : ℝ, 0 < m ∧ ∀ p ∈ J T, ∀ v, m * dot v v ≤ pair (Nform b p) v v := by
  obtain ⟨D, hD, hb⟩ := h
  have hpos : 0 < 2 + 2 * D ^ 2 := by positivity
  refine ⟨1 / (2 + 2 * D ^ 2), one_div_pos.mpr hpos, ?_⟩
  intro p hp v
  have hN : pair (Nform b p) v v =
      v 0 ^ 2 + (v 1 - b p * v 0) ^ 2 + v 2 ^ 2 + v 3 ^ 2 := by
    norm_num [pair, Nform, met, g, Fin.sum_univ_four, e, Pi.single_apply]
    ring
  have hbp : b p ^ 2 ≤ D ^ 2 := sq_le_sq.mpr (by simpa [abs_of_nonneg hD] using hb p hp)
  rw [hN, one_div_mul_eq_div, div_le_iff₀ hpos, dot, Fin.sum_univ_four]
  linarith only [mul_le_mul_of_nonneg_right hbp (sq_nonneg (v 0)),
    sq_nonneg (v 1 - 2 * b p * v 0), sq_nonneg (v 0), sq_nonneg (v 2), sq_nonneg (v 3),
    sq_nonneg (D * (v 1 - b p * v 0)), sq_nonneg (D * v 2), sq_nonneg (D * v 3)]

theorem hess_diff (u : Fn) (b : Fn) (p : E) (i j : I) :
    hess b u p i j - hess 0 u p i j = -(∑ k, gamma 1 b k i j p * d k u p) := by
  have flat (k : I) : gamma 1 0 k i j p = 0 := by
    unfold gamma d g
    simp
  simp [hess, flat]

theorem err_sharp (hw : WallBounds T μ b) (hs : SeedBounds T ε) (i j : I) :
    Sharp T μ (fun p => err T ε b p i j) := by
  have hΓ := Bound.sum (a := fun k p => gamma 1 b k i j p * d k (seedU T ε) p)
    (fun k => (hw.conn k i j).mul (hs.du k))
  refine ((((hw.ricci i j).mul hs.u).sub (hΓ.mul (uniform_const T 2))).add
    ((hw.metric i j).mul hs.ell)).congr ?_
  intro p _
  dsimp only [err, curv]
  rw [hess_diff]
  ring

theorem rem0_sharp (hμ : 0 < μ) (hw : WallBounds T μ b) (hW : Uniform T (weight μ))
    (i j : I) : Sharp T μ (fun p => rem0 μ b p i j) := by
  have hΓ := Bound.sum (a := fun k p => gamma 1 b k i j p * d k (weight μ) p)
    (fun k => (hw.conn k i j).mul ((weight_sharp T μ hμ k k).1.uniform hμ))
  have hH := (weight_sharp T μ hμ i j).2.sub hΓ
  refine (((hw.ricci i j).mul hW).add (hH.mul (uniform_const T 2))).congr ?_
  intro p _
  dsimp only [rem0, curv, hess]
  ring

theorem rem1_sharp (hμ : 0 < μ) (hw : WallBounds T μ b) (hW : Uniform T (weight μ))
    (i j : I) : Sharp T μ (fun p => rem1 μ b p i j) := by
  have hx := (weight_sharp T μ hμ j i).1.mul (uniform_const T (e i 0))
  have hy := (weight_sharp T μ hμ i j).1.mul (uniform_const T (e j 0))
  refine (((hx.add hy).sub ((hw.conn 0 i j).mul hW)).mul (uniform_const T 2)).congr ?_
  intro p _
  dsimp only [rem1]
  ring

end BoostEst

theorem boost_bounds {T ε μ : ℝ} {b : Fn} (hμ : 0 < μ) (hw : WallBounds T μ b)
    (hs : SeedBounds T ε) :
    ∃ C m : ℝ, 0 ≤ C ∧ 0 < m ∧
      (∀ p ∈ J T, ∀ v, m * dot v v ≤ pair (Nform b p) v v) ∧
      QBound T μ C (err T ε b) ∧ QBound T μ C (rem0 μ b) ∧ QBound T μ C (rem1 μ b) ∧
      (∀ p ∈ J T, p 0 < 0 → err T ε b p = 0) := by
  have hw' : Sharp T μ (weight μ) := by
    refine ⟨1, zero_le_one, fun p _ => ?_⟩
    rw [abs_of_pos (show 0 < weight μ p from Real.exp_pos _), one_mul]
  have hW := hw'.uniform hμ
  obtain ⟨m, hm, hN⟩ := BoostEst.lower (hw.shift.uniform hμ)
  obtain ⟨a, ha, hE⟩ := BoostEst.quadratic (F := err T ε b) (BoostEst.err_sharp hw hs)
  obtain ⟨c, hc, hR⟩ := BoostEst.quadratic (F := rem0 μ b) (BoostEst.rem0_sharp hμ hw hW)
  obtain ⟨d, hd, hS⟩ := BoostEst.quadratic (F := rem1 μ b) (BoostEst.rem1_sharp hμ hw hW)
  refine ⟨a + c + d, m, by positivity, hm, hN, BoostEst.enlarge hE (by linarith),
    BoostEst.enlarge hR (by linarith), BoostEst.enlarge hS (by linarith), ?_⟩
  intro p _ ht
  funext i j
  obtain ⟨hg, hr, hΓ⟩ := hw.off p ht i j
  simp [err, curv, BoostEst.hess_diff, hg, hr, hΓ]


namespace ExpandAux

private theorem addD {p : E} {u w : Fn} (i : I) (hu : ContDiffAt ℝ ∞ u p)
    (hw : ContDiffAt ℝ ∞ w p) : d i (fun q => u q + w q) p = d i u p + d i w p := by
  unfold d
  rw [fderiv_fun_add (hu.differentiableAt (by simp)) (hw.differentiableAt (by simp))]
  rfl

private theorem smoothD {p : E} {u : Fn} (i : I) (hu : ContDiffAt ℝ ∞ u p) :
    ContDiffAt ℝ ∞ (d i u) p :=
  (hu.fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const

private theorem smoothProd {f : ℝ → ℝ} {w : Fn} (A : ℝ) (hf : ContDiff ℝ ∞ f)
    (hw : ContDiff ℝ ∞ w) : ContDiff ℝ ∞ (fun q : E => A * f (q 0) * w q) := by
  exact (contDiff_const.mul (hf.comp (contDiff_apply ℝ (fun _ : I => ℝ) 0))).mul hw

private theorem prodD {f : ℝ → ℝ} {w : Fn} (A : ℝ) (hf : ContDiff ℝ ∞ f)
    (hw : ContDiff ℝ ∞ w) (i : I) (p : E) :
    d i (fun q : E => A * f (q 0) * w q) p =
      A * e i 0 * deriv f (p 0) * w p + A * f (p 0) * d i w p := by
  have ht := ((hf.differentiable (by simp) (p 0)).hasDerivAt.comp_hasFDerivAt p
    (hasFDerivAt_apply (𝕜 := ℝ) 0 p))
  have h := ((ht.const_mul A).mul (hw.differentiable (by simp) p).hasFDerivAt).fderiv
  unfold d
  have hh := congrArg (fun D : E →L[ℝ] ℝ => D (e i)) h
  simp only [add_apply, smul_apply,
    ContinuousLinearMap.proj_apply, smul_eq_mul, Function.comp_apply] at hh
  exact hh.trans (by ring)

private theorem hessProd {f : ℝ → ℝ} {w : Fn} (A : ℝ) (hf : ContDiff ℝ ∞ f)
    (hw : ContDiff ℝ ∞ w) (b : Fn) (i j : I) (p : E) :
    hess b (fun q : E => A * f (q 0) * w q) p i j = A *
      (deriv (deriv f) (p 0) * w p * e i 0 * e j 0 + deriv f (p 0) *
      (-w p * gamma 1 b 0 i j p + e i 0 * d j w p + d i w p * e j 0) +
      f (p 0) * hess b w p i j) := by
  have hf' : ContDiff ℝ ∞ (deriv f) :=
    (contDiff_succ_iff_deriv (n := ∞)).mp (by simpa using hf) |>.2.2
  have hw' : ContDiff ℝ ∞ (d j w) := contDiff_iff_contDiffAt.mpr fun _ => smoothD j hw.contDiffAt
  unfold hess
  rw [funext (prodD A hf hw j), addD i (smoothProd (A * e j 0) hf' hw).contDiffAt
    (smoothProd A hf hw').contDiffAt, prodD _ hf' hw, prodD A hf hw']
  simp only [prodD A hf hw, mul_add, Finset.sum_add_distrib]
  have hc : ∑ k, gamma 1 b k i j p * (A * e k 0 * deriv f (p 0) * w p) =
      gamma 1 b 0 i j p * (A * deriv f (p 0) * w p) := by
    rw [Finset.sum_eq_single 0]
    · simp [e]
    · intro k _ hk
      simp [e, Pi.single_eq_of_ne (Ne.symm hk)]
    · simp
  rw [hc]
  rw [show (∑ k, gamma 1 b k i j p * (A * f (p 0) * d k w p)) =
      A * f (p 0) * ∑ k, gamma 1 b k i j p * d k w p from by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intros; ring]
  ring

private theorem hessAdd {T : ℝ} {u w : Fn} (hu : Smooth T u) (hw : ContDiff ℝ ∞ w)
    (b : Fn) (i j : I) (p : E) (hp : p ∈ J T) :
    hess b (fun q => u q + w q) p i j = hess b u p i j + hess b w p i j := by
  have ho : IsOpen (J T) := isOpen_lt (continuous_apply 0).abs continuous_const
  have he : d j (fun q => u q + w q) =ᶠ[𝓝 p] fun q => d j u q + d j w q := by
    filter_upwards [ho.mem_nhds hp] with q hq using addD j (hu q hq) hw.contDiffAt
  have he' : d i (d j (fun q => u q + w q)) p = d i (fun q => d j u q + d j w q) p := by
    unfold d at *
    rw [he.fderiv_eq]
  unfold hess
  rw [he', addD i (smoothD j (hu p hp)) (smoothD j hw.contDiffAt)]
  simp only [addD _ (hu p hp) hw.contDiffAt, mul_add, Finset.sum_add_distrib]
  ring

end ExpandAux

open ExpandAux in
set_option maxHeartbeats 800000 in
theorem boost_expand {T ε μ τ A L : ℝ} (b : Fn) (hc : ChartGrowth T ε) (hs : SeedId T ε)
    (p : E) (hp : p ∈ J T) (hu : 0 < scale T ε μ τ A L p) (v : E) :
    let u := scale T ε μ τ A L
    let ℓ := auxL T ε μ τ A L
    let f := boost τ L
    u p * pair (kineticForm b u ℓ p) v v =
      seedU T ε p * pair (seedS T ε p) v v + pair (err T ε b p) v v +
      A * (deriv (deriv f) (p 0) * weight μ p * pair (Nform b p) v v +
        deriv f (p 0) * pair (rem1 μ b p) v v + f (p 0) * pair (rem0 μ b p) v v) := by
  let f := boost τ L
  have hf := boost_smooth τ L
  have hw : ContDiff ℝ ∞ (weight μ) := by
    have hr : ContDiff ℝ ∞ (fun p : E => 1 + radiusSq p) := by
      unfold radiusSq
      fun_prop
    exact (contDiff_const.mul (hr.sqrt (by intro p; unfold radiusSq; positivity))).exp
  have he (i j : I) : scale T ε μ τ A L p *
      kineticForm b (scale T ε μ τ A L) (auxL T ε μ τ A L) p i j =
      seedU T ε p * seedS T ε p i j + err T ε b p i j +
      A * (deriv (deriv f) (p 0) * weight μ p * Nform b p i j +
        deriv f (p 0) * rem1 μ b p i j + f (p 0) * rem0 μ b p i j) := by
    unfold kineticForm
    rw [mul_add, mul_div_cancel₀ _ hu.ne', ← hs.spatial p hp i j]
    rw [show scale T ε μ τ A L = (fun q => seedU T ε q + A * boost τ L (q 0) * weight μ q) from rfl,
      hessAdd hc.u.1 (smoothProd A hf hw) b i j p hp, hessProd A hf hw]
    unfold auxL err rem0 rem1 Nform f
    ring
  dsimp only
  simp only [pair, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  simpa only [mul_assoc, add_mul, mul_add, f] using congrArg (fun x : ℝ => x * v i * v j) (he i j)


theorem select_boost {τ m C : ℝ} (hτ : τ < 0) (hm : 0 < m) (hC : 0 ≤ C) :
    ∃ A L : ℝ, 0 < A ∧ 2 ≤ L ∧ ∀ t : ℝ, let f := boost τ L
      (if t < 0 then 0 else C) ≤
        A * (m * deriv (deriv f) t - C * (f t + deriv f t)) := by
  let L := 2 + 2 * (C + 1) / m
  let A := C / Real.exp (1/τ) + 1
  have hL : 2 ≤ L := le_add_of_nonneg_right (by positivity)
  have hA : 0 < A := by unfold A; positivity
  have hmL : C + 1 ≤ m * (L / 2) := by
    unfold L
    field_simp
    nlinarith
  refine ⟨A, L, hA, hL, ?_⟩
  intro t
  let f := boost τ L
  obtain ⟨hf, hd, hdd, hlow⟩ := boost_est hτ hL t
  have hb : (C + 1) * (f t + deriv f t) ≤ m * deriv (deriv f) t := by
    apply (mul_le_mul_of_nonneg_right hmL (add_nonneg hf hd)).trans
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hdd hm.le
  apply le_trans (b := A * f t) _ (mul_le_mul_of_nonneg_left (by linarith only [hb, hd]) hA.le)
  split_ifs with ht
  · exact mul_nonneg hA.le hf
  · apply le_trans _ (mul_le_mul_of_nonneg_left (hlow (le_of_not_gt ht)) hA.le)
    unfold A
    rw [add_mul, div_mul_cancel₀ _ (Real.exp_pos _).ne', one_mul]
    exact le_add_of_nonneg_right (Real.exp_pos _).le

theorem fit_boost {T ε μ τ : ℝ} {b : Fn} (hμ : 0 < μ) (hτ : τ < 0) (hc : ChartFacts T ε)
    (hg : ChartGrowth T ε) (hs : SeedId T ε) (hw : WallBounds T μ b) (hB : SeedBounds T ε) :
    ∃ A L, Fits T ε μ τ A L b := by
  obtain ⟨C, m, hC, hm, hN, he, h0, h1, hoff⟩ := boost_bounds hμ hw hB
  obtain ⟨A, L, hA, hL, hchoice⟩ := select_boost hτ hm hC
  have hlow : ∀ p ∈ J T, 1 ≤ scale T ε μ τ A L p := by
    intro p hp
    exact (hc.lower p hp).trans (le_add_of_nonneg_right
      (mul_nonneg (mul_nonneg hA.le (boost_est hτ hL (p 0)).1) (Real.exp_pos _).le))
  refine ⟨A, L, hA, hL, hlow, ?_⟩
  intro p hp v hv
  have hu := lt_of_lt_of_le zero_lt_one (hlow p hp)
  apply pos_of_mul_pos_right _ hu.le
  rw [boost_expand b hg hs p hp hu v]
  have hseed := mul_pos (lt_of_lt_of_le zero_lt_one (hc.lower p hp)) (hs.strict p hp v hv)
  have hw0 : 0 ≤ weight μ p := (Real.exp_pos _).le
  have hdot : 0 ≤ dot v v := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  have herr : -((if p 0 < 0 then 0 else C) * (weight μ p * dot v v)) ≤
      pair (err T ε b p) v v := by
    split_ifs with ht
    · simp [hoff p hp ht, pair]
    · rw [← mul_assoc]
      exact neg_le_of_abs_le (he p hp v)
  obtain ⟨hf, hd, hdd, _⟩ := boost_est hτ hL (p 0)
  have hdd0 := le_trans (mul_nonneg (show 0 ≤ L / 2 by linarith) (add_nonneg hf hd)) hdd
  have hn := mul_le_mul_of_nonneg_left (hN p hp v) (mul_nonneg hdd0 hw0)
  have hr0 := mul_le_mul_of_nonneg_left (neg_le_of_abs_le (h0 p hp v)) hf
  have hr1 := mul_le_mul_of_nonneg_left (neg_le_of_abs_le (h1 p hp v)) hd
  have hrem := mul_le_mul_of_nonneg_left (add_le_add (add_le_add hn hr1) hr0) hA.le
  have hsel := mul_le_mul_of_nonneg_right (hchoice (p 0)) (mul_nonneg hw0 hdot)
  linarith only [hseed, herr, hrem, hsel]



namespace Corrections

private def Delta (T μ : ℝ) (f g : Fn) :=
  Poly T g ∧ Rapid T μ (fun p => f p - g p)

variable {T μ : ℝ} {f g h k : Fn}

private theorem Delta.const (T μ a : ℝ) : Delta T μ (fun _ => a) (fun _ => a) :=
  ⟨poly_const T a, (Growth.zero T (weight μ)).congr (fun _ _ => (sub_self a).symm)⟩

private theorem Delta.poly (hf : Delta T μ f g) (hμ : 0 < μ) : Poly T f :=
  ((hf.2.poly hμ).add hf.1).congr (fun _ _ => sub_add_cancel _ _)

private theorem Delta.add (hf : Delta T μ f g) (hh : Delta T μ h k) :
    Delta T μ (fun p => f p + h p) (fun p => g p + k p) :=
  ⟨hf.1.add hh.1, (hf.2.add hh.2).congr (by intros; ring)⟩

private theorem Delta.sub (hf : Delta T μ f g) (hh : Delta T μ h k) :
    Delta T μ (fun p => f p - h p) (fun p => g p - k p) :=
  ⟨hf.1.sub hh.1, (hf.2.sub hh.2).congr (by intros; ring)⟩

private theorem Delta.mul (hf : Delta T μ f g) (hh : Delta T μ h k) (hμ : 0 < μ) :
    Delta T μ (fun p => f p * h p) (fun p => g p * k p) :=
  ⟨hf.1.mul hh.1,
    ((hf.2.mul (hh.poly hμ)).add (hh.2.mul hf.1)).congr (by intros; ring)⟩

private theorem Delta.inv (hf : Delta T μ f g) (hμ : 0 < μ)
    (hl : ∀ p ∈ J T, 1 ≤ f p) (hk : ∀ p ∈ J T, 1 ≤ g p) :
    Delta T μ (fun p => (f p)⁻¹) (fun p => (g p)⁻¹) := by
  have hi := hf.1.inv zero_lt_one hk
  refine ⟨hi, (hf.2.mul (((hf.poly hμ).inv zero_lt_one hl).mul hi |>.mul
    (poly_const T (-1)))).congr ?_⟩
  intro p hp
  have h1 := (zero_lt_one.trans_le (hl p hp)).ne'
  have h2 := (zero_lt_one.trans_le (hk p hp)).ne'
  field_simp
  ring

private theorem Delta.d (hf : Delta T μ f g) (hμ : 0 < μ) (i : I) :
    Delta T μ (d i f) (d i g) := by
  refine ⟨hf.1.d i, (hf.2.d i).congr ?_⟩
  intro p hp
  unfold InverseWall.d
  rw [fderiv_fun_sub (((hf.poly hμ).1 p hp).differentiableAt (by simp))
    ((hf.1.1 p hp).differentiableAt (by simp))]
  rfl

private theorem Delta.sum {a b : I → Fn} (ha : ∀ i, Delta T μ (a i) (b i)) :
    Delta T μ (fun p => ∑ i, a i p) (fun p => ∑ i, b i p) := by
  refine ⟨Growth.sum (fun i => (ha i).1), ?_⟩
  simp only [← Finset.sum_sub_distrib]
  exact Growth.sum (a := fun i p => a i p - b i p) (fun i => (ha i).2)

private theorem flat (i j k : I) (p : E) : gamma 1 0 k i j p = 0 := by
  unfold gamma d g
  simp [fderiv_fun_const]

variable {b : Fn}

private theorem conn (hw : WallRapid T μ b) (k i j : I) :
    Delta T μ (gamma 1 b k i j) (gamma 1 0 k i j) := by
  refine ⟨(poly_const T 0).congr (fun p _ => (flat i j k p).symm),
    (hw.conn k i j).congr ?_⟩
  intro p _
  rw [flat, sub_zero]

private theorem dhess (hw : WallRapid T μ b) (hμ : 0 < μ) (hf : Delta T μ f g) (i j : I) :
    Delta T μ (fun p => hess b f p i j) (fun p => hess 0 g p i j) :=
  ((hf.d hμ j).d hμ i).sub (Delta.sum fun k => (conn hw k i j).mul (hf.d hμ k) hμ)

private theorem dpotential {ε : ℝ} (hw : WallRapid T μ b) (hμ : 0 < μ)
    (hs : SeedId T ε) (hu : Delta T μ f (seedU T ε)) (hl : Delta T μ h (seedL T ε)) :
    Rapid T μ (diffP T ε (potential b f h)) := by
  have hi (i j : I) : Delta T μ (gi 1 b i j) (gi 1 0 i j) :=
    ⟨poly_const T (gi 1 0 i j 0), hw.inverse i j⟩
  have hb : Delta T μ (box b f) (box 0 (seedU T ε)) :=
    Delta.sum fun i => Delta.sum fun j => (hi i j).mul (dhess hw hμ hu i j) hμ
  have hg : Delta T μ (gradSq b f) (gradSq 0 (seedU T ε)) :=
    Delta.sum fun i => Delta.sum fun j =>
      ((hi i j).mul (hu.d hμ i) hμ).mul (hu.d hμ j) hμ
  have hv : Delta T μ (potential b f h) (potential 0 (seedU T ε) (seedL T ε)) :=
    ((hu.mul hb hμ).sub ((Delta.const T μ 3).mul hg hμ)).sub (hu.mul hl hμ)
  exact hv.2.congr fun p hp => congrArg (fun x => potential b f h p - x) (hs.scalar p hp)

private theorem dkinetic {ε : ℝ} (hw : WallRapid T μ b) (hμ : 0 < μ)
    (hc : ChartFacts T ε) (hs : SeedId T ε) (hu : Delta T μ f (seedU T ε))
    (hl : Delta T μ h (seedL T ε)) (hf : ∀ p ∈ J T, 1 ≤ f p) (i j : I) :
    Rapid T μ (fun p => kineticForm b f h p i j - seedS T ε p i j) := by
  have hm : Delta T μ (fun p => met b p i j) (fun p => met 0 p i j) :=
    ⟨poly_const T (met 0 0 i j), hw.metric i j⟩
  have hn := ((Delta.const T μ 2).mul (dhess hw hμ hu i j) hμ).add (hl.mul hm hμ)
  have hr := hn.mul (hu.inv hμ hf hc.lower) hμ
  refine ((hw.ricci i j).add hr.2).congr ?_
  intro p hp
  have h0 := (zero_lt_one.trans_le (hc.lower p hp)).ne'
  simp only [hs.spatial p hp i j]
  rw [mul_comm (seedU T ε p), mul_inv_cancel_right₀ h0]
  simp only [kineticForm, curv, div_eq_mul_inv, add_sub_assoc]

private theorem dpull {ε : ℝ} {M : Ten} (hc : ChartFacts T ε) (hg : ChartGrowth T ε)
    (hd : ∀ a c, Rapid T μ (fun p => M p a c - seedS T ε p a c)) (i j : I) :
    Rapid T μ (diffH T ε M i j) := by
  have hr : Rapid T μ (fun p => ∑ a, ∑ c, (M p a c - seedS T ε p a c) *
      K T ε p (e i) a * K T ε p (e j) c) :=
    Growth.sum fun a => Growth.sum fun c => ((hd a c).mul (hg.jac a i)).mul (hg.jac c j)
  refine hr.congr ?_
  intro p hp
  have he : pull (seedS T ε p) (K T ε p) i j = H₀ (fields T ε p) i j := by
    unfold seedS
    change pair (pull _ _) _ _ = _
    rw [pull_pair, hc.rev p hp, hc.rev p hp]
    simp [pair, e, Pi.single_apply]
  unfold diffH
  rw [← he]
  simp only [pull, pair, sub_mul, Finset.sum_sub_distrib]
end Corrections

open Corrections in
theorem corrections {T ε μ τ A L : ℝ} {b : Fn} (hμ : 0 < μ) (hc : ChartFacts T ε)
    (hg : ChartGrowth T ε) (hs : SeedId T ε) (hw : WallRapid T μ b)
    (hfit : Fits T ε μ τ A L b) :
    let u := scale T ε μ τ A L
    let ℓ := auxL T ε μ τ A L
    Fast T ε μ u (potential b u ℓ) (kineticForm b u ℓ) := by
  let u := scale T ε μ τ A L
  let ℓ := auxL T ε μ τ A L
  have ht (a : ℝ → ℝ) (ha : ContDiff ℝ ∞ a) :
      Rapid T μ (fun p => A * a (p 0) * weight μ p) :=
    ((weight_rapid T μ hμ).mul ((poly_const T A).mul (poly_time T ha))).congr
      (fun _ _ => mul_comm _ _)
  have hu : Delta T μ u (seedU T ε) := by
    refine ⟨hg.u, (ht _ (boost_smooth τ L)).congr ?_⟩
    intro p _
    change _ = seedU T ε p + _ - seedU T ε p
    rw [add_sub_cancel_left]
  have hl : Delta T μ ℓ (seedL T ε) := by
    have hb := (contDiff_infty_iff_deriv.mp (boost_smooth τ L)).2
    refine ⟨hg.ell, (ht _ (contDiff_infty_iff_deriv.mp hb).2).congr ?_⟩
    intro p _
    simp [ℓ, auxL]
  exact ⟨(hu.poly hμ).1, hu.2, dpotential hw hμ hs hu hl,
    dpull hc hg (dkinetic hw hμ hc hs hu hl hfit.lower)⟩


namespace TransportProof

variable {T ε μ : ℝ} {f : Fn}

private theorem face (hT : 0 < T) (hc : ChartFacts T ε) (f : Fn)
    (y : E) (hy : y ∉ chart T ε) (hy0 : y ≠ 0) :
    ∀ᶠ x in 𝓝 y, transport T ε f x = 0 := by
  by_contra hn
  have hnear : ∃ᶠ x in 𝓝 y, x ∈ chart T ε ∧ timeCut T (decode T ε x 0) ≠ 0 := by
    refine (not_eventually.mp hn).mono fun x hx => ?_
    unfold transport at hx
    by_cases h : x ∈ chart T ε
    · rw [indicator_of_mem h] at hx
      exact ⟨h, left_ne_zero_of_mul hx⟩
    exact (hx (indicator_of_notMem h _)).elim
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hy0
  have hiy : 0 < y i := lt_of_le_of_ne
    (ge_of_tendsto_of_frequently ((continuous_apply i).tendsto y)
      (hnear.mono fun _ hx => (hx.1.1 i).le)) (Ne.symm hi)
  have pos (j : I) : 0 < y j := by
    have h := le_of_tendsto_of_tendsto_of_frequently ((continuous_apply i).tendsto y)
      ((continuous_const.mul (continuous_apply j)).tendsto y)
      (hnear.mono fun x hx => hc.ratio x hx.1 i j)
    change y i ≤ 3 * y j at h
    linarith
  have hr : ContinuousAt (radicand T ε) y := by
    have hy' (j : I) : y j ≠ 0 := (pos j).ne'
    suffices ContDiffAt ℝ ∞ (radicand T ε) y from this.continuousAt
    unfold radicand radiusSq
    fun_prop (disch := exact hy' _)
  have hq : ∃ᶠ x in 𝓝 y, (5/4)^2 ≤ radicand T ε x ∧ radicand T ε x ≤ (2*T+11/4)^2 := by
    refine hnear.mono fun x hx => ?_
    have hcut := hx.2
    unfold timeCut at hcut
    have ha := mt Real.smoothTransition.zero_of_nonpos (left_ne_zero_of_mul hcut)
    have hb := mt Real.smoothTransition.zero_of_nonpos (right_ne_zero_of_mul hcut)
    have ht : decode T ε x 0 = Real.sqrt (radicand T ε x) - (T+2) := by
      simp [decode, radicand]
    have he := Real.sq_sqrt (le_trans zero_le_one hx.1.2.1.le)
    have hl : 5/4 ≤ Real.sqrt (radicand T ε x) := by linarith
    have hu : Real.sqrt (radicand T ε x) ≤ 2*T+11/4 := by linarith
    constructor <;> nlinarith
  apply hy
  refine ⟨pos, ?_, ?_⟩
  · linarith [ge_of_tendsto_of_frequently hr (hq.mono fun _ hx => hx.1)]
  · nlinarith [le_of_tendsto_of_frequently hr (hq.mono fun _ hx => hx.2)]

private theorem jet_step (hc : ChartFacts T ε) (hg : ChartGrowth T ε)
    (hf : Rapid T μ (f ∘ fields T ε)) :
    (∀ y ∈ chart T ε, DifferentiableAt ℝ f y) ∧
    ∀ i, Rapid T μ (d i f ∘ fields T ε) := by
  have hd (y : E) (hy : y ∈ chart T ε) : DifferentiableAt ℝ f y := by
    have hp := hf.1 _ (hc.target y hy)
    apply ((hp.comp y (hc.inverseSmooth y hy)).differentiableAt (by simp)).congr_of_eventuallyEq
    filter_upwards [hc.opened.mem_nhds hy] with z hz
    simp only [Function.comp_apply, hc.right z hz]
  refine ⟨hd, fun i => ?_⟩
  apply (Growth.sum (fun a => (hf.d a).mul (hg.jac a i))).congr
  intro p hp
  let v := K T ε p (e i)
  have hv : ∑ a, v a • e a = v := by
    funext a
    simp [e, Pi.single_apply]
  have he := congrArg (fderiv ℝ (f ∘ fields T ε) p) hv
  rw [map_sum] at he
  simp only [map_smul, smul_eq_mul, mul_comm (v _)] at he
  refine he.trans ?_
  rw [fderiv_comp p (hd _ (hc.source p hp)) ((hc.smooth p hp).differentiableAt (by simp)),
    ContinuousLinearMap.comp_apply, hc.rev p hp]
  rfl

private theorem jets_fast (hc : ChartFacts T ε) (hg : ChartGrowth T ε)
    (hf : Rapid T μ (f ∘ fields T ε)) (w : List I) : Rapid T μ (jet w f ∘ fields T ε) := by
  induction w with
  | nil => exact hf
  | cons i w ih => exact (jet_step hc hg ih).2 i

end TransportProof

open TransportProof in
theorem transport_smooth {T ε μ : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hμ : 0 < μ)
    (hc : ChartFacts T ε) (hg : ChartGrowth T ε) {f : Fn} (hf : Rapid T μ f) :
    ContDiff ℝ ∞ (transport T ε f) ∧ (∀ w, jet w (transport T ε f) 0 = 0) ∧
    ∃ C : ℝ, 0 ≤ C ∧ ∀ y, |transport T ε f y| ≤ C * ‖y‖ ^ 5 := by
  let F : Fn := fun y => timeCut T (decode T ε y 0) * f (decode T ε y)
  have hcut : ContDiff ℝ ∞ (timeCut T) := by
    unfold timeCut
    exact (Real.smoothTransition.contDiff.comp (by fun_prop :
      ContDiff ℝ ∞ (fun t : ℝ => 4 * (T + 3 / 4 + t)))).mul
      (Real.smoothTransition.contDiff.comp (by fun_prop :
        ContDiff ℝ ∞ (fun t : ℝ => 4 * (T + 3 / 4 - t))))
  have hF : Rapid T μ (F ∘ fields T ε) := by
    apply (hf.mul (poly_time T hcut)).congr
    intro p hp
    simp only [F, Function.comp_apply, hc.left p hp, mul_comm]
  have hj (w : List I) := jets_fast hc hg hF w
  have hb (w : List I) (n : ℕ) :
      ∃ C : ℝ, 0 ≤ C ∧ ∀ y ∈ chart T ε, |jet w F y| ≤ C * ‖y‖ ^ n := by
    obtain ⟨C, hC, h⟩ := rapid_at_fields hT hε hμ hc (hj w) n
    refine ⟨C, hC, fun y hy => ?_⟩
    simpa only [Function.comp_apply, hc.right y hy] using h _ (hc.target y hy)
  have hz : (0 : E) ∉ chart T ε := fun h => (lt_irrefl (0 : ℝ)) (h.1 0)
  obtain ⟨hs, he⟩ := removable hc.opened hz F (fun w => (jet_step hc hg (hj w)).1)
    (fun w => hb w 2) (face hT hc f)
  refine ⟨hs, fun w => ?_, ?_⟩
  · change jet w ((chart T ε).indicator F) 0 = 0
    rw [he, indicator_of_notMem hz]
  obtain ⟨C, hC, h⟩ := hb [] 5
  refine ⟨C, hC, fun y => ?_⟩
  change |(chart T ε).indicator F y| ≤ _
  by_cases hy : y ∈ chart T ε
  · rw [indicator_of_mem hy]
    exact h y hy
  rw [indicator_of_notMem hy, abs_zero]
  positivity


private theorem analytic_near : ∀ᶠ y in 𝓝 (0 : E), dot y y < 1 := by
  have h : Continuous (fun y : E => dot y y) := by unfold dot; fun_prop
  exact h.continuousAt.eventually (gt_mem_nhds (by simp [dot]))

private theorem analytic_jet {f g s : Fn} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (he : s =ᶠ[𝓝 (0 : E)] (fun y => f y - g y)) (w : List I) :
    ContDiff ℝ ∞ (jet w f) ∧ ContDiff ℝ ∞ (jet w g) ∧
    jet w s =ᶠ[𝓝 (0 : E)] (fun y => jet w f y - jet w g y) := by
  induction w with
  | nil => exact ⟨hf, hg, he⟩
  | cons i w ih =>
    obtain ⟨hF, hG, h⟩ := ih
    refine ⟨(hF.fderiv_right (by simp)).clm_apply contDiff_const,
      (hG.fderiv_right (by simp)).clm_apply contDiff_const, ?_⟩
    filter_upwards [h.fderiv (𝕜 := ℝ)] with y hy
    simp only [jet, d, hy, fderiv_fun_sub (hF.differentiable (by simp) y)
      (hG.differentiable (by simp) y), sub_apply]

private theorem analytic_extend {T ε : ℝ} (a : ℝ) {s f : Fn}
    (hs : ∀ y, 0 < B y → ContDiffAt ℝ ∞ s y)
    (ht : ContDiff ℝ ∞ (transport T ε f)) (hj : ∀ w, jet w (transport T ε f) 0 = 0) :
    ContDiff ℝ ∞ (extend T ε a s f) ∧ ∀ w, jet w (extend T ε a s f) 0 = jet w s 0 := by
  have hdot : ContDiff ℝ ∞ (fun y : E => dot y y) := by unfold dot; fun_prop
  have hcut : ContDiff ℝ ∞ targetCut :=
    Real.smoothTransition.contDiff.comp (contDiff_const.sub hdot)
  have he : ContDiff ℝ ∞ (extend T ε a s f) := by
    apply contDiff_iff_contDiffAt.mpr
    intro y
    by_cases h : 0 < B y
    · exact (contDiffAt_const.add (hcut.contDiffAt.mul ((hs y h).sub contDiffAt_const))).add
        ht.contDiffAt
    · have hy : 2 < dot y y := by unfold B at h; linarith
      refine (contDiffAt_const (c := a) |>.add (ht.contDiffAt (x := y))).congr_of_eventuallyEq ?_
      filter_upwards [hdot.continuous.continuousAt.eventually (lt_mem_nhds hy)] with z hz
      simp [extend, targetCut, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hz.le)]
  refine ⟨he, fun w => ?_⟩
  have h : s =ᶠ[𝓝 (0 : E)] (fun y => extend T ε a s f y - transport T ε f y) := by
    filter_upwards [analytic_near] with y hy
    rw [extend, targetCut, Real.smoothTransition.one_of_one_le (by linarith)]
    ring
  simpa only [hj w, sub_zero] using (analytic_jet he ht h w).2.2.eq_of_nhds.symm

private theorem analytic_norm (y : E) : ‖y‖ ^ 2 ≤ dot y y ∧ ‖y‖ ^ 4 ≤ ∑ i, y i ^ 4 := by
  obtain ⟨i, hi⟩ := Finite.exists_max (fun i => ‖y i‖)
  have h : ‖y‖ = |y i| := by
    rw [← Real.norm_eq_abs]
    exact le_antisymm ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr hi) (norm_le_pi_norm y i)
  rw [h, sq_abs, show |y i|^4 = y i^4 by rw [show (4 : ℕ) = 2 * 2 by rfl, pow_mul, sq_abs, pow_mul]]
  constructor
  · rw [sq]
    exact Finset.single_le_sum (f := fun j => y j * y j) (fun j _ => mul_self_nonneg _) (Finset.mem_univ i)
  · exact Finset.single_le_sum (f := fun j => y j ^ 4) (fun j _ => by positivity) (Finset.mem_univ i)

private theorem analytic_vacuum {T ε : ℝ} (hε : 0 < ε) {V : Fn} {C : ℝ}
    (hC : ∀ y, |transport T ε (diffP T ε V) y| ≤ C * ‖y‖ ^ 5) :
    ∀ᶠ y in 𝓝[≠] (0 : E), modelP T ε V y < 0 := by
  have hc : 0 < 2 * c T := by unfold c; positivity
  have hd : Continuous (fun y : E => C * ‖y‖ * (ε^2 * B y^2)) := by
    unfold B dot; fun_prop
  have hsmall : ∀ᶠ y in 𝓝 (0 : E), C * ‖y‖ * (ε^2 * B y^2) < 2 * c T :=
    hd.continuousAt.eventually (gt_mem_nhds (by simpa using hc))
  filter_upwards [self_mem_nhdsWithin, eventually_nhdsWithin_of_eventually_nhds analytic_near,
    eventually_nhdsWithin_of_eventually_nhds hsmall] with y hy hy1 hsm
  have hy0 : 0 < ‖y‖ := norm_pos_iff.mpr hy
  have hB : 0 < B y := by unfold B; linarith
  have hden : 0 < ε^2 * B y^2 := by positivity
  have hlt : C * ‖y‖^5 < (2 * c T * (∑ i, y i ^ 4)) / (ε^2 * B y^2) := by
    apply (lt_div_iff₀ hden).mpr
    calc
      _ = C * ‖y‖ * (ε^2 * B y^2) * ‖y‖^4 := by ring
      _ < 2 * c T * ‖y‖^4 := mul_lt_mul_of_pos_right hsm (by positivity)
      _ ≤ _ := mul_le_mul_of_nonneg_left (analytic_norm y).2 hc.le
  have ht := ((le_abs_self _).trans (hC y)).trans_lt hlt
  rw [modelP, extend, targetCut, Real.smoothTransition.one_of_one_le (by linarith), P₀]
  rw [neg_mul, neg_mul, neg_div]
  linarith only [ht]

theorem analytic_part {T ε μ : ℝ} {u V : Fn} {M : Ten} (hT : 0 < T)
    (hε : ε ∈ Ioc (0 : ℝ) 1) (hμ : 0 < μ) (hc : ChartFacts T ε) (hg : ChartGrowth T ε)
    (hf : Fast T ε μ u V M) :
    AnalyticPart T ε (modelU T ε u) (modelP T ε V) (modelH T ε M) := by
  have hB : ContDiff ℝ ∞ B := by unfold B dot; fun_prop
  have hε' := hε.1
  obtain ⟨tu, ju, _⟩ := transport_smooth hT hε hμ hc hg hf.uDelta
  obtain ⟨tp, jp, C, _, hC⟩ := transport_smooth hT hε hμ hc hg hf.pDelta
  have hu := analytic_extend 1 (s := U₀) (fun y hy =>
    (hB.contDiffAt.sqrt hy.ne').inv (Real.sqrt_pos.mpr hy).ne') tu ju
  have hp := analytic_extend 0 (s := P₀ T ε) (by
    intro y hy
    unfold P₀
    apply ContDiffAt.div
    · fun_prop
    · exact contDiffAt_const.mul (hB.contDiffAt.pow _)
    · positivity) tp jp
  have hh (i j : I) : ContDiff ℝ ∞ (fun y => modelH T ε M y i j) ∧
      ∀ w, jet w (fun y => modelH T ε M y i j) 0 = jet w (fun y => H₀ y i j) 0 := by
    obtain ⟨th, jh, _⟩ := transport_smooth hT hε hμ hc hg (hf.hDelta i j)
    refine analytic_extend (unitForm i j) (s := fun y => H₀ y i j) ?_ th jh
    intro y hy
    unfold H₀
    exact (contDiffAt_const.div hB.contDiffAt hy.ne').add
      (ContDiffAt.div (by fun_prop) (contDiffAt_const.mul (hB.contDiffAt.pow _)) (by positivity))
  refine ⟨hu.1, hp.1, contDiff_pi.mpr (fun i => contDiff_pi.mpr (fun j => (hh i j).1)),
    ⟨2, ?_⟩, analytic_vacuum hε' hC, fun w => ⟨hu.2 w, hp.2 w, fun i j => (hh i j).2 w⟩⟩
  intro y hy
  have hd : 2 ≤ dot y y := by nlinarith [(analytic_norm y).1]
  have hn : y ∉ chart T ε := fun h => by linarith [hc.small y h]
  have he (a : ℝ) (s f : Fn) : extend T ε a s f y = a := by
    simp [extend, targetCut, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hd),
      transport, Set.indicator_of_notMem hn]
  exact ⟨he _ _ _, he _ _ _, funext fun i => funext fun j => he _ _ _⟩


namespace WallBlend

private theorem dot_pos {v : E} (hv : v ≠ 0) : 0 < dot v v := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
  exact Finset.sum_pos' (fun j _ => mul_self_nonneg (v j))
    ⟨i, Finset.mem_univ _, mul_self_pos.mpr hi⟩

private theorem unit_sym (i j : I) : unitForm i j = unitForm j i := by
  simp [unitForm, e, Pi.single_apply, eq_comm]

private theorem unit_good : 1 ≤ (1 : ℝ) ∧ Sym unitForm ∧ Strict unitForm := by
  refine ⟨le_rfl, unit_sym, ?_⟩
  intro v hv
  simpa [pair, unitForm, e, Pi.single_apply, dot] using dot_pos hv

private theorem seed_good {y : E} (hy : dot y y < 2) :
    1 ≤ U₀ y ∧ Sym (H₀ y) ∧ Strict (H₀ y) := by
  have hB : 0 < B y := by unfold B; linarith
  have hn : 0 ≤ dot y y := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  refine ⟨(one_le_inv₀ (Real.sqrt_pos_of_pos hB)).2 (Real.sqrt_le_one.2 ?_), ?_, ?_⟩
  · unfold B
    linarith
  · intro i j
    simp only [H₀, unit_sym i j, mul_comm (y i) (y j)]
  · intro v hv
    have he : pair (H₀ y) v v = dot v v / B y + dot y v * dot y v / (6 * B y ^ 2) := by
      simp [pair, H₀, unitForm, e, dot, Fin.sum_univ_four, Pi.single_apply]
      ring
    rw [he]
    exact add_pos_of_pos_of_nonneg (div_pos (dot_pos hv) hB)
      (div_nonneg (mul_self_nonneg _) (by positivity))

private theorem mix {a b t : ℝ} {A B : Form}
    (ha : 1 ≤ a ∧ Sym A ∧ Strict A) (hb : 1 ≤ b ∧ Sym B ∧ Strict B)
    (ht : 0 ≤ t) (ht' : t ≤ 1) :
    1 ≤ a + t * (b - a) ∧ Sym (fun i j => A i j + t * (B i j - A i j)) ∧
      Strict (fun i j => A i j + t * (B i j - A i j)) := by
  refine ⟨?_, ?_, ?_⟩
  · nlinarith [mul_nonneg (sub_nonneg.mpr ht') (sub_nonneg.mpr ha.1),
      mul_nonneg ht (sub_nonneg.mpr hb.1)]
  · intro i j
    simp only [ha.2.1 i j, hb.2.1 i j]
  · intro v hv
    have he : pair (fun i j => A i j + t * (B i j - A i j)) v v =
        pair A v v + t * (pair B v v - pair A v v) := by
      simp only [pair, add_mul, mul_assoc, sub_mul, Finset.sum_add_distrib,
        Finset.sum_sub_distrib, ← Finset.mul_sum]
    rw [he]
    rcases ht'.eq_or_lt with ht1 | ht1
    · simpa [ht1] using hb.2.2 v hv
    · nlinarith [mul_pos (sub_pos.mpr ht1) (ha.2.2 v hv), mul_nonneg ht (hb.2.2 v hv).le]

private theorem pull_good {T ε : ℝ} (hc : ChartFacts T ε) {p : E} (hp : p ∈ J T)
    {M : Form} (hm : Sym M ∧ Strict M) :
    Sym (pull M (K T ε p)) ∧ Strict (pull M (K T ε p)) := by
  constructor
  · intro i j
    unfold pull pair
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [hm.1 b a]
    ring
  · intro v hv
    rw [pull_pair]
    apply hm.2
    intro he
    apply hv
    rw [← hc.rev p hp v, he, map_zero]

private theorem target_one {T ε : ℝ} (hc : ChartFacts T ε) {y : E} (hy : y ∈ chart T ε) :
    targetCut y = 1 := by
  apply Real.smoothTransition.one_of_one_le
  linarith [hc.small y hy]

end WallBlend

theorem blend_positive {T ε : ℝ} {u : Fn} {M : Ten} (hc : ChartFacts T ε)
    (hu : ∀ p ∈ J T, 1 ≤ u p) (hm : ∀ p ∈ J T, Sym (M p) ∧ Strict (M p)) :
    ∀ y, 1 ≤ modelU T ε u y ∧ Sym (modelH T ε M y) ∧ Strict (modelH T ε M y) := by
  intro y
  unfold modelH
  by_cases hy : y ∈ chart T ε
  · let p := decode T ε y
    have hp : p ∈ J T := hc.target y hy
    have ht : 0 ≤ timeCut T (p 0) :=
      mul_nonneg (Real.smoothTransition.nonneg _) (Real.smoothTransition.nonneg _)
    have ht' : timeCut T (p 0) ≤ 1 := by
      exact (mul_le_of_le_one_left (Real.smoothTransition.nonneg _)
        (Real.smoothTransition.le_one _)).trans (Real.smoothTransition.le_one _)
    have h := WallBlend.mix (WallBlend.seed_good (lt_trans (hc.small y hy) one_lt_two))
      ⟨hu p hp, WallBlend.pull_good hc hp (hm p hp)⟩ ht ht'
    simpa only [modelU, extend, transport, indicator_of_mem hy, diffU, seedU, Function.comp_apply,
      diffH, hc.right y hy, WallBlend.target_one hc hy, one_mul, add_sub_cancel, p] using h
  · simp only [modelU, extend, transport, indicator_of_notMem hy, add_zero]
    by_cases hs : dot y y < 2
    · exact WallBlend.mix (t := targetCut y) WallBlend.unit_good (WallBlend.seed_good hs)
        (Real.smoothTransition.nonneg _) (Real.smoothTransition.le_one _)
    · have ht : targetCut y = 0 := Real.smoothTransition.zero_of_nonpos (by linarith)
      simpa only [ht, zero_mul, add_zero] using WallBlend.unit_good

theorem restore {T ε : ℝ} (u V : Fn) (M : Ten) (hc : ChartFacts T ε) (p : E) (hp : p ∈ core T) :
    let Y := fields T ε
    modelU T ε u (Y p) = u p ∧ modelP T ε V (Y p) = V p ∧
      ∀ i j, pair (modelH T ε M (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e j)) = M p i j := by
  change |p 0| < T + 1/2 at hp
  have hp' : p ∈ J T := by change |p 0| < T + 1; linarith
  have hy := hc.source p hp'
  have ht : timeCut T (p 0) = 1 := by
    obtain ⟨h₁, h₂⟩ := abs_lt.mp hp
    unfold timeCut
    rw [Real.smoothTransition.one_of_one_le (by linarith : 1 ≤ 4 * (T + 3/4 + p 0)),
      Real.smoothTransition.one_of_one_le (by linarith : 1 ≤ 4 * (T + 3/4 - p 0)), one_mul]
  have hH : modelH T ε M (fields T ε p) = pull (M p) (K T ε p) := by
    funext i j
    simp only [modelH, extend, transport, indicator_of_mem hy, diffH, hc.left p hp',
      WallBlend.target_one hc hy, ht, one_mul, add_sub_cancel]
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · simp only [modelU, extend, transport, indicator_of_mem hy, diffU, seedU, Function.comp_apply, hc.left p hp',
      WallBlend.target_one hc hy, ht, one_mul, add_sub_cancel]
  · simp only [modelP, extend, transport, indicator_of_mem hy, diffP, hc.left p hp',
      WallBlend.target_one hc hy, ht, one_mul, add_sub_cancel]
  · intro i j
    rw [hH, pull_pair, hc.inv p hp', hc.inv p hp']
    simp [pair, e, Pi.single_apply]

-- ASSEMBLY
theorem finite_wall_realization {T ε μ τ : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1)
    (hμ : 0 < μ) (hτ : τ ∈ Ioo (-T) 0) {b : E → ℝ} (hb : Wall T μ b) :
    ∃ (A L : ℝ) (U P : E → ℝ) (H : E → Form), 0 < A ∧ 0 < L ∧
      Regular T ε U P H ∧ ∀ p ∈ slab (T+1/2), Realizes T ε μ τ A L b U P H p := by
  have hc := chart_facts hT hε
  have hg := chart_growth hT hε hc
  have hs := seed_id hT hε hc
  obtain ⟨A, L, hfit⟩ := fit_boost hμ hτ.2 hc hg hs (wall_bounds hμ hb) (seed_bounds hT hε hc)
  let u := scale T ε μ τ A L
  let ℓ := auxL T ε μ τ A L
  let V := potential b u ℓ
  let M := kineticForm b u ℓ
  let Y := fields T ε
  let U := modelU T ε u
  let P := modelP T ε V
  let H := modelH T ε M
  have hf : Fast T ε μ u V M := corrections hμ hc hg hs (wall_rapid hμ hb) hfit
  have ha : AnalyticPart T ε U P H := analytic_part hT hε hμ hc hg hf
  have hpos : ∀ y, 1 ≤ U y ∧ Sym (H y) ∧ Strict (H y) :=
    blend_positive hc hfit.lower fun p hp =>
      ⟨kinetic_sym hb.smooth ℓ p (hf.smooth p hp), hfit.strict p hp⟩
  refine ⟨A, L, U, P, H, hfit.amplitude, lt_of_lt_of_le (by norm_num) hfit.rate, ?_, ?_⟩
  · refine ⟨ha.smoothU, ha.smoothP, ha.smoothH, ha.exterior, fun y => (hpos y).1,
      fun y => (hpos y).2.1, uniform_elliptic ha.smoothH ?_ (fun y => (hpos y).2.2),
      ha.vacuum, ha.jets⟩
    obtain ⟨R, hR⟩ := ha.exterior
    exact ⟨R, fun y hy => (hR y hy).2.2⟩
  intro p hp
  have hp' : p ∈ J T := by
    change |p 0| < T + 1/2 at hp
    change |p 0| < T + 1
    linarith
  have hi : Function.Injective (fderiv ℝ Y p) := Function.LeftInverse.injective (hc.inv p hp')
  have he : U ∘ Y =ᶠ[𝓝 p] u := by
    have ho : IsOpen (core T) := isOpen_lt (by fun_prop) continuous_const
    filter_upwards [ho.mem_nhds hp] with q hq using (restore u V M hc q hq).1
  refine ⟨hc.smooth p hp', hc.left p hp', hc.inverseSmooth _ (hc.source p hp'),
    ⟨hi, fun v => ⟨_, hc.rev p hp' v⟩⟩, he.eq_of_nhds, ?_, ?_⟩
  · intro v hv
    apply (hpos (Y p)).2.2
    exact fun h => hv (hi (h.trans (map_zero _).symm))
  intro i j
  change ric (U ∘ Y) b i j p = pair (H (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e j)) +
    P (Y p) * g (U ∘ Y) b i j p
  have hr := restore u V M hc p hp
  have hu : ContDiffAt ℝ ∞ (U ∘ Y) p := (ha.smoothU.contDiffAt.comp p (hc.smooth p hp'))
  have hu0 : 0 < (U ∘ Y) p := lt_of_lt_of_le zero_lt_one (hpos (Y p)).1
  have hd : ∀ i, d i (U ∘ Y) =ᶠ[𝓝 p] d i u := by
    intro a
    filter_upwards [eventually_eventually_nhds.mpr he] with q hq
    exact congrArg (fun D : E →L[ℝ] ℝ => D (e a)) (EventuallyEq.fderiv_eq (𝕜 := ℝ) hq)
  have hdd (a c : I) : d a (d c (U ∘ Y)) p = d a (d c u) p :=
    congrArg (fun D : E →L[ℝ] ℝ => D (e a)) ((hd c).fderiv_eq (𝕜 := ℝ))
  have hd' (a : I) := (hd a).eq_of_nhds
  have hm : kineticForm b (U ∘ Y) ℓ p i j = M p i j := by
    simp only [M, kineticForm, hess, hdd, hd', he.eq_of_nhds]
  have hv : potential b (U ∘ Y) ℓ p = V p := by
    simp only [V, potential, box, gradSq, hess, hdd, hd', he.eq_of_nhds]
  rw [conformal_ric hb.smooth ℓ p hu hu0, hm, hv]
  exact congrArg₂ (· + ·) (hr.2.2 i j).symm
    (congrArg (fun x => x * g (U ∘ Y) b i j p) hr.2.1.symm)

namespace WallMap
-- MAP GEOMETRY
structure LC (Ω : Set E) (u b : Scalar) : Prop where
  opened : IsOpen Ω
  smoothG : ∀ p ∈ Ω, ∀ i j, ContDiffAt ℝ ∞ (g u b i j) p
  smoothI : ∀ p ∈ Ω, ∀ i j, ContDiffAt ℝ ∞ (gi u b i j) p
  smoothC : ∀ p ∈ Ω, ∀ k i j, ContDiffAt ℝ ∞ (gamma u b k i j) p
  symG : ∀ p i j, g u b i j p = g u b j i p
  symI : ∀ p i j, gi u b i j p = gi u b j i p
  torsion : ∀ p k i j, gamma u b k i j p = gamma u b k j i p
  inverse : ∀ p ∈ Ω, ∀ i j, (∑ l, gi u b i l p * g u b l j p) = e i j
  compat : ∀ p ∈ Ω, ∀ m i j, d m (g u b i j) p =
    ∑ l, (gamma u b l m i p * g u b l j p + gamma u b l m j p * g u b i l p)
  dual : ∀ p ∈ Ω, ∀ m i j, d m (gi u b i j) p =
    -∑ l, (gamma u b i m l p * gi u b l j p + gamma u b j m l p * gi u b i l p)

-- MAP CURVATURE DEFINITIONS
def cov (u b : Scalar) (A : Tensor) (m i j : I) (p : E) :=
  d m (A i j) p - ∑ l, (gamma u b l m i p * A l j p + gamma u b l m j p * A i l p)

def R (u b : Scalar) (k a i j : I) (p : E) :=
  d i (gamma u b k j a) p - d j (gamma u b k i a) p +
    ∑ l, (gamma u b k i l p * gamma u b l j a p - gamma u b k j l p * gamma u b l i a p)

def DR (u b : Scalar) (m k a i j : I) (p : E) :=
  d m (R u b k a i j) p + ∑ l, (gamma u b k m l p * R u b l a i j p -
    gamma u b l m a p * R u b k l i j p - gamma u b l m i p * R u b k a l j p -
    gamma u b l m j p * R u b k a i l p)

variable {Ω : Set E} {u b : Scalar} {Y : E → E} {H : E → Form} {P : Scalar} {p : E}

private theorem lc_sym (u b : Scalar) (i j : I) : g u b i j = g u b j i := by
  funext x; unfold g; ring

private theorem lc_isym (u b : Scalar) (p : E) (i j : I) : gi u b i j p = gi u b j i p := by
  unfold gi; ring

private theorem lc_inv (b : Scalar) (hp : 0 < u p) (i j : I) :
    ∑ k, gi u b i k p * g u b k j p = e i j := by
  rw [← RicShift.inv b p i j]
  apply Finset.sum_congr rfl; intro k _
  rw [lc_sym u b k j, RicShift.scaleG b u, show gi u b i k p = u p ^ 2 * gi 1 b i k p by simp [gi]]
  field_simp

private theorem lc_rev (b : Scalar) (hp : 0 < u p) (i j : I) :
    ∑ k, g u b i k p * gi u b k j p = e i j := by
  rw [show e i j = e j i by simp [RicShift.del, eq_comm], ← lc_inv b hp j i]
  apply Finset.sum_congr rfl; intro k _
  rw [lc_sym u b i k, lc_isym u b p k j, mul_comm]

private theorem lc_compat (b : Scalar) (hp : 0 < u p) (m i j : I) : d m (g u b i j) p =
    ∑ l, (gamma u b l m i p * g u b l j p + gamma u b l m j p * g u b i l p) := by
  have lower (i j : I) : (∑ l, gamma u b l m i p * g u b j l p) =
      (d m (g u b i j) p + d i (g u b m j) p - d j (g u b m i) p) / 2 := by
    unfold gamma
    simp_rw [div_mul_eq_mul_div, mul_comm _ (g u b j _ p), ← Finset.sum_div]
    rw [RicShift.cancel (fun j l => g u b j l p) (fun i l => gi u b i l p) (lc_rev b hp)
      (fun l => d m (g u b i l) p + d i (g u b m l) p - d l (g u b m i) p) j]
  rw [Finset.sum_add_distrib]
  simp_rw [fun l => lc_sym u b l j]
  rw [lower, lower, lc_sym u b j i]; ring

private theorem lc_dual (hΩ : IsOpen Ω) (hp : ∀ x ∈ Ω, 0 < u x) (hx : p ∈ Ω)
    (hg : ∀ i j, ContDiffAt ℝ ∞ (g u b i j) p) (hs : ∀ i j, ContDiffAt ℝ ∞ (gi u b i j) p)
    (m i j : I) : d m (gi u b i j) p =
      -∑ l, (gamma u b i m l p * gi u b l j p + gamma u b j m l p * gi u b i l p) := by
  let G : Matrix I I ℝ := Matrix.of fun i j => g u b i j p
  let S : Matrix I I ℝ := Matrix.of fun i j => gi u b i j p
  let C : Matrix I I ℝ := Matrix.of fun i j => gamma u b i m j p
  let D : Matrix I I ℝ := Matrix.of fun i j => d m (g u b i j) p
  let T : Matrix I I ℝ := Matrix.of fun i j => d m (gi u b i j) p
  have hGS : G * S = 1 := by
    ext i j; simpa only [G, S, Matrix.mul_apply, Matrix.of_apply, Matrix.one_apply, RicShift.del]
      using lc_rev b (hp p hx) i j
  have hSG : S * G = 1 := by
    ext i j; simpa only [G, S, Matrix.mul_apply, Matrix.of_apply, Matrix.one_apply, RicShift.del]
      using lc_inv b (hp p hx) i j
  have hD : D = C.transpose * G + G * C := by
    ext i j
    simp only [D, C, G, Matrix.add_apply, Matrix.mul_apply, Matrix.of_apply, Matrix.transpose_apply,
      ← Finset.sum_add_distrib, lc_compat b (hp p hx) m, mul_comm (g u b i _ p)]
  have hT : T * G + S * D = 0 := by
    ext i j
    have he : (fun x => ∑ k, gi u b i k x * g u b k j x) =ᶠ[𝓝 p] (fun _ => e i j) := by
      filter_upwards [hΩ.mem_nhds hx] with x hx using lc_inv b (hp x hx) i j
    have h1 (k : I) := (hs i k).differentiableAt (by simp)
    have h2 (k : I) := (hg k j).differentiableAt (by simp)
    have ht := RicShift.ds (p := p) m (f := fun k x => gi u b i k x * g u b k j x)
      (fun k => (h1 k).mul (h2 k))
    simp_rw [fun k => RicShift.dm m (h1 k) (h2 k)] at ht
    simp only [T, G, S, D, Matrix.add_apply, Matrix.mul_apply, Matrix.of_apply, Matrix.zero_apply,
      ← Finset.sum_add_distrib, ← ht]
    unfold d; rw [he.fderiv_eq]; simp
  have ht : T = -(C * S + S * C.transpose) := by
    have h := congrArg (fun M => M * S) hT
    change (T * G + S * D) * S = 0 * S at h
    rw [hD, mul_add, ← mul_assoc S G C, hSG, one_mul, add_mul, mul_assoc T, hGS, mul_one,
      add_mul, mul_assoc S, mul_assoc C.transpose, hGS, mul_one, zero_mul] at h
    rw [add_comm (C * S)]; exact eq_neg_of_add_eq_zero_left h
  have he := congrArg (fun M : Matrix I I ℝ => M i j) ht
  simpa only [T, S, C, Matrix.add_apply, Matrix.neg_apply, Matrix.mul_apply, Matrix.of_apply,
    Matrix.transpose_apply, ← Finset.sum_add_distrib, mul_comm (gi u b i _ p)] using he

theorem lc (hΩ : IsOpen Ω) (hu : ∀ p ∈ Ω, ContDiffAt ℝ ∞ u p) (hb : ContDiff ℝ ∞ b)
    (hp : ∀ p ∈ Ω, 0 < u p) : LC Ω u b := by
  have hg (p : E) (hx : p ∈ Ω) (i j : I) : ContDiffAt ℝ ∞ (g u b i j) p := by
    rw [RicShift.scaleG]
    exact ((RicShift.gs hb i j).contDiffAt).div ((hu p hx).pow 2) (pow_ne_zero _ (hp p hx).ne')
  have hs (p : E) (hx : p ∈ Ω) (i j : I) : ContDiffAt ℝ ∞ (gi u b i j) p := by
    rw [show gi u b i j = fun x => u x ^ 2 * gi 1 b i j x by funext x; simp [gi]]
    exact ((hu p hx).pow 2).mul ((RicShift.gis hb i j).contDiffAt)
  refine ⟨hΩ, hg, hs, ?_, fun p i j => congrFun (lc_sym u b i j) p, lc_isym u b, ?_,
    fun p hx => lc_inv b (hp p hx), fun p hx => lc_compat b (hp p hx),
    fun p hx => lc_dual hΩ hp hx (hg p hx) (hs p hx)⟩
  · intro p hx k i j
    have hd (l i j : I) := RicShift.dd (hg p hx i j) l
    unfold gamma
    apply ContDiffAt.div_const
    exact ContDiffAt.sum fun l _ => (hs p hx k l).mul (((hd i j l).add (hd j i l)).sub (hd l i j))
  · intro p k i j
    unfold gamma; rw [lc_sym u b i j]; simp only [add_comm]

private abbrev cyMat := Matrix I I ℝ

private def cyC (u b : Scalar) (p : E) (i : I) : cyMat :=
  Matrix.of fun k a => gamma u b k i a p

private def cyD (u b : Scalar) (p : E) (m i : I) : cyMat :=
  Matrix.of fun k a => d m (gamma u b k i a) p

private def cyDD (u b : Scalar) (p : E) (m i j : I) : cyMat :=
  Matrix.of fun k a => d m (d i (gamma u b k j a)) p

private def cyF (C : I → cyMat) (D : I → I → cyMat) (i j : I) :=
  D i j - D j i + (C i * C j - C j * C i)

private def cyDF (C : I → cyMat) (D : I → I → cyMat) (DD : I → I → I → cyMat)
    (m i j : I) :=
  DD m i j - DD m j i + (D m i * C j + C i * D m j - (D m j * C i + C j * D m i))

private def cyA (C : I → cyMat) (D : I → I → cyMat) (DD : I → I → I → cyMat)
    (m i j : I) :=
  cyDF C D DD m i j + (C m * cyF C D i j - cyF C D i j * C m)

private theorem cyMixed (hc : LC Ω u b) (hp : p ∈ Ω) (m i j : I) :
    cyDD u b p m i j = cyDD u b p i m j := by
  ext k a
  have hu := hc.smoothC p hp k j a
  have h := ((hu.fderiv_right (m := 1) (by simp)).differentiableAt one_ne_zero).hasFDerivAt
  have hd (r s : I) : d r (d s (gamma u b k j a)) p =
      fderiv ℝ (fderiv ℝ (gamma u b k j a)) p (e r) (e s) := by
    unfold d
    rw [(h.clm_apply (hasFDerivAt_const (e s) p)).fderiv]
    simp
  simp only [cyDD, Matrix.of_apply, hd]
  exact (hu.isSymmSndFDerivAt (by simp)).eq _ _

private theorem cyCancel (C : I → cyMat) (D : I → I → cyMat) (DD : I → I → I → cyMat)
    (h : ∀ m i j, DD m i j = DD i m j) (m i j : I) :
    cyA C D DD m i j + cyA C D DD i j m + cyA C D DD j m i = 0 := by
  unfold cyA cyDF cyF
  rw [h m i j, h m j i, h i j m]
  noncomm_ring

private theorem cyEntry (u b : Scalar) (p : E) (k a i j : I) :
    cyF (cyC u b p) (cyD u b p) i j k a = R u b k a i j p := by
  simp only [cyF, cyD, cyC, Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply,
    Matrix.of_apply, R, Finset.sum_sub_distrib]

private theorem cyDiffEntry (hc : LC Ω u b) (hp : p ∈ Ω) (m k a i j : I) :
    cyDF (cyC u b p) (cyD u b p) (cyDD u b p) m i j k a = d m (R u b k a i j) p := by
  have h (r s t : I) := (hc.smoothC p hp r s t).differentiableAt (by simp)
  have hd (r s t l : I) : DifferentiableAt ℝ (d l (gamma u b r s t)) p :=
    (((hc.smoothC p hp r s t).fderiv_right (m := ∞) (by simp)).clm_apply
      contDiffAt_const).differentiableAt (by simp)
  have hz (l : I) (_ : l ∈ Finset.univ) := ((h k i l).fun_mul (h l j a)).fun_sub
    ((h k j l).fun_mul (h l i a))
  unfold R
  rw [d, fderiv_fun_add ((hd k j a i).fun_sub (hd k i a j))
    (DifferentiableAt.fun_sum hz), fderiv_fun_sub (hd k j a i) (hd k i a j),
    fderiv_fun_sum hz]
  simp only [cyDF, cyC, cyD, cyDD, Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply,
    Matrix.of_apply, fderiv_fun_sub ((h _ _ _).fun_mul (h _ _ _)) ((h _ _ _).fun_mul (h _ _ _)),
    fderiv_fun_mul (h _ _ _) (h _ _ _), sum_apply, add_apply, sub_apply, smul_apply,
    smul_eq_mul, Finset.sum_sub_distrib, Finset.sum_add_distrib, d, mul_comm, add_comm]

private def cyLower (u b : Scalar) (p : E) (m k a i j : I) :=
  ∑ l, (gamma u b l m i p * R u b k a l j p + gamma u b l m j p * R u b k a i l p)

private theorem cySplit (hc : LC Ω u b) (hp : p ∈ Ω) (m k a i j : I) :
    DR u b m k a i j p =
      cyA (cyC u b p) (cyD u b p) (cyDD u b p) m i j k a - cyLower u b p m k a i j := by
  simp only [cyA, Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply, cyDiffEntry hc hp,
    cyEntry, cyLower, DR, Finset.sum_sub_distrib, Finset.sum_add_distrib]
  simp only [cyC, Matrix.of_apply, mul_comm (R u b _ _ _ _ p)]
  ring

private theorem cySkew (u b : Scalar) (p : E) (k a i j : I) :
    R u b k a i j p = -R u b k a j i p := by
  simp only [R, Finset.sum_sub_distrib]
  ring

private theorem cyLowerCancel (hc : LC Ω u b) (m k a i j : I) (p : E) :
    cyLower u b p m k a i j + cyLower u b p i k a j m + cyLower u b p j k a m i = 0 := by
  unfold cyLower
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro l _
  rw [hc.torsion p l m i, hc.torsion p l m j, hc.torsion p l i j,
    cySkew u b p k a l j, cySkew u b p k a l m, cySkew u b p k a l i]
  ring

theorem cyclic (hc : LC Ω u b) (hp : p ∈ Ω) (m k a i j : I) :
    DR u b m k a i j p + DR u b i k a j m p + DR u b j k a m i p = 0 := by
  have h := congrArg (fun M : cyMat => M k a)
    (cyCancel (cyC u b p) (cyD u b p) (cyDD u b p) (cyMixed hc hp) m i j)
  simp only [Matrix.add_apply, Matrix.zero_apply] at h
  rw [cySplit hc hp, cySplit hc hp, cySplit hc hp]
  linarith only [h, cyLowerCancel hc m k a i j p]

private abbrev SkMat := Matrix I I ℝ
private def skS (u b : Scalar) (p : E) : SkMat := Matrix.of fun k a => gi u b k a p
private def skC (u b : Scalar) (i : I) (p : E) : SkMat := Matrix.of fun k a => gamma u b k i a p
private def skF (u b : Scalar) (i j : I) (p : E) : SkMat := Matrix.of fun k a => R u b k a i j p
private def skD (m : I) (A : E → SkMat) (p : E) : SkMat :=
  Matrix.of fun k a => d m (fun q => A q k a) p

private def skAct (S : SkMat) : SkMat →ₗ[ℝ] SkMat where
  toFun A := A * S + S * A.transpose
  map_add' A B := by simp only [Matrix.transpose_add, add_mul, mul_add]; abel
  map_smul' t A := by simp [smul_add]

private theorem skAct_eq (S A : SkMat) : skAct S A = A * S + S * A.transpose := rfl

private theorem skComm (S A B : SkMat) : skAct S (A * B - B * A) =
    skAct (skAct S B) A - skAct (skAct S A) B := by
  simp only [skAct_eq, Matrix.transpose_sub, Matrix.transpose_mul]
  noncomm_ring

private theorem skCongr (m : I) {A B : E → SkMat} (h : A =ᶠ[𝓝 p] B) :
    skD m A p = skD m B p := by
  ext k l
  have he : (fun q => A q k l) =ᶠ[𝓝 p] (fun q => B q k l) := h.mono fun _ e => congrArg (fun M : SkMat => M k l) e
  exact congrArg (fun D : E →L[ℝ] ℝ => D (e m)) (he.fderiv_eq (𝕜 := ℝ))

private theorem skProduct (m : I) {S A : E → SkMat}
    (hs : ∀ k l, ContDiffAt ℝ ∞ (fun q => S q k l) p)
    (ha : ∀ k l, ContDiffAt ℝ ∞ (fun q => A q k l) p) :
    skD m (fun q => skAct (S q) (A q)) p = skAct (S p) (skD m A p) + skAct (skD m S p) (A p) := by
  ext k l
  have ds (i j : I) := (hs i j).differentiableAt (by simp)
  have da (i j : I) := (ha i j).differentiableAt (by simp)
  have h₁ := fun i (_ : i ∈ Finset.univ) => (da k i).fun_mul (ds i l)
  have h₂ := fun i (_ : i ∈ Finset.univ) => (ds k i).fun_mul (da l i)
  simp only [skD, skAct_eq, Matrix.of_apply, Matrix.add_apply, Matrix.mul_apply,
    Matrix.transpose_apply, d]
  rw [fderiv_fun_add (DifferentiableAt.fun_sum h₁) (DifferentiableAt.fun_sum h₂),
    fderiv_fun_sum h₁, fderiv_fun_sum h₂]
  simp only [sum_apply, add_apply, fderiv_fun_mul (da k _) (ds _ l),
    fderiv_fun_mul (ds k _) (da l _), smul_apply, smul_eq_mul,
    Finset.sum_add_distrib]
  simp only [mul_comm]
  abel

private theorem skDual (hc : LC Ω u b) (hp : p ∈ Ω) (i : I) :
    skD i (skS u b) p = -skAct (skS u b p) (skC u b i p) := by
  ext k l
  simp only [skD, skS, skC, skAct_eq, Matrix.of_apply, Matrix.neg_apply, Matrix.add_apply,
    Matrix.mul_apply, Matrix.transpose_apply, hc.dual p hp, Finset.sum_add_distrib, mul_comm]

private theorem skSecond (hc : LC Ω u b) (hp : p ∈ Ω) (i j : I) :
    skD i (skD j (skS u b)) p = -skAct (skS u b p) (skD i (skC u b j) p) +
      skAct (skAct (skS u b p) (skC u b i p)) (skC u b j p) := by
  have he : skD j (skS u b) =ᶠ[𝓝 p] fun q => -skAct (skS u b q) (skC u b j q) := by
    filter_upwards [hc.opened.mem_nhds hp] with q hq using skDual hc hq j
  have hneg (A : E → SkMat) : skD i (fun q => -A q) p = -skD i A p := by
    ext k l
    simp [skD, d, fderiv_fun_neg]
  rw [skCongr i he, hneg, skProduct (S := skS u b) (A := skC u b j) i (hc.smoothI p hp)
    (fun k l => hc.smoothC p hp k j l), skDual hc hp]
  simp only [skAct_eq, neg_mul, mul_neg]
  abel

private theorem skMixed (hc : LC Ω u b) (hp : p ∈ Ω) (i j : I) :
    skD i (skD j (skS u b)) p = skD j (skD i (skS u b)) p := by
  ext k l
  let f := gi u b k l
  have hs : ContDiffAt ℝ ∞ f p := hc.smoothI p hp k l
  have h := ((hs.fderiv_right (m := 1) (by simp)).differentiableAt one_ne_zero).hasFDerivAt
  have hd (a c : I) : d a (d c f) p = fderiv ℝ (fderiv ℝ f) p (e a) (e c) := by
    unfold d
    rw [(h.clm_apply (hasFDerivAt_const (e c) p)).fderiv]
    simp
  change d i (d j f) p = d j (d i f) p
  rw [hd, hd]
  exact (hs.isSymmSndFDerivAt (by simp)).eq _ _

private theorem skCurv (hc : LC Ω u b) (hp : p ∈ Ω) (i j : I) :
    skAct (skS u b p) (skF u b i j p) = 0 := by
  have hf : skF u b i j p = skD i (skC u b j) p - skD j (skC u b i) p +
      (skC u b i p * skC u b j p - skC u b j p * skC u b i p) := by
    ext k l
    simp only [skF, skD, skC, R, Matrix.of_apply, Matrix.add_apply, Matrix.sub_apply,
      Matrix.mul_apply, Finset.sum_sub_distrib]
  have he := skMixed hc hp i j
  rw [skSecond hc hp, skSecond hc hp] at he
  rw [hf, map_add, map_sub, skComm]
  linear_combination (norm := abel) -he

private theorem skSmooth (hc : LC Ω u b) (hp : p ∈ Ω) (i j k l : I) :
    ContDiffAt ℝ ∞ (fun q => skF u b i j q k l) p := by
  have h (a c : I) : ContDiffAt ℝ ∞ (d a (gamma u b k c l)) p :=
    ((hc.smoothC p hp k c l).fderiv_right (by simp)).clm_apply contDiffAt_const
  change ContDiffAt ℝ ∞ (R u b k l i j) p
  unfold R
  refine ((h i j).sub (h j i)).add (ContDiffAt.sum fun r _ => ?_)
  exact ((hc.smoothC p hp k i r).mul (hc.smoothC p hp r j l)).sub
    ((hc.smoothC p hp k j r).mul (hc.smoothC p hp r i l))

private theorem skDifferentiated (hc : LC Ω u b) (hp : p ∈ Ω) (m i j : I) :
    skAct (skS u b p) (skD m (skF u b i j) p +
      (skC u b m p * skF u b i j p - skF u b i j p * skC u b m p)) = 0 := by
  have h : (fun q => skAct (skS u b q) (skF u b i j q)) =ᶠ[𝓝 p] fun _ => 0 := by
    filter_upwards [hc.opened.mem_nhds hp] with q hq using skCurv hc hq i j
  have hz : skD m (fun _ => 0) p = 0 := by
    ext k l
    simp [skD, d]
  have he := skCongr m h
  rw [hz, skProduct (S := skS u b) m (hc.smoothI p hp) (skSmooth hc hp i j), skDual hc hp] at he
  rw [map_add, skComm, skCurv hc hp]
  simpa only [skAct_eq, mul_zero, zero_mul, add_zero, zero_sub, mul_neg, neg_mul,
    ← neg_add] using he

theorem raised_skew (hc : LC Ω u b) (hp : p ∈ Ω) (m k l i j : I) :
    (∑ a, gi u b l a p * DR u b m k a i j p) =
    -(∑ a, gi u b k a p * DR u b m l a i j p) := by
  have hd : Matrix.of (fun a c => DR u b m a c i j p) =
      skD m (skF u b i j) p + (skC u b m p * skF u b i j p - skF u b i j p * skC u b m p) -
      (∑ r, gamma u b r m i p • skF u b r j p) - (∑ r, gamma u b r m j p • skF u b i r p) := by
    ext a c
    simp only [DR, skD, skF, skC, Matrix.of_apply, Matrix.add_apply, Matrix.sub_apply,
      Matrix.sum_apply, Matrix.mul_apply, Matrix.smul_apply, smul_eq_mul, Finset.sum_sub_distrib,
      mul_comm]
    abel
  have he : skAct (skS u b p) (Matrix.of (fun a c => DR u b m a c i j p)) = 0 := by
    rw [hd, map_sub, map_sub, skDifferentiated hc hp]
    simp only [map_sum, map_smul, skCurv hc hp, smul_zero, Finset.sum_const_zero, sub_zero]
  have hh := congrArg (fun M : SkMat => M k l) he
  apply eq_neg_of_add_eq_zero_left
  simpa only [skAct_eq, Matrix.add_apply, Matrix.mul_apply, skS, Matrix.of_apply,
    Matrix.transpose_apply, Matrix.zero_apply, hc.symI p _ l, mul_comm] using hh

private theorem wmTrace_Rneg (u b : Scalar) (k a i j : I) :
    R u b k a i j = fun q => -R u b k a j i q := by
  funext q
  simp only [R, Finset.sum_sub_distrib]
  ring

private theorem wmTrace_DRneg (u b : Scalar) (p : E) (m k a i j : I) :
    DR u b m k a i j p = -DR u b m k a j i p := by
  have hn (t s x y : I) := congrFun (wmTrace_Rneg u b t s x y) p
  have hd : d m (R u b k a i j) p = -d m (R u b k a j i) p := by
    unfold d
    rw [wmTrace_Rneg u b k a i j, fderiv_fun_neg]
    rfl
  unfold DR
  rw [hd, neg_add, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [hn l a i j, hn k l i j, hn k a l j, hn k a i l]
  ring

private theorem wmTrace_ric (hc : LC Ω u b) (a j : I) :
    ric u b a j = fun q => ∑ k, R u b k a k j q := by
  have ht (k x y : I) : gamma u b k x y = gamma u b k y x :=
    funext fun q => hc.torsion q k x y
  funext q
  unfold ric R
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [ht k a j, ht k a k]
  congr 1
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [ht l a j, ht l a k]

private theorem wmTrace_smooth (hc : LC Ω u b) (hp : p ∈ Ω) (k a i j : I) :
    DifferentiableAt ℝ (R u b k a i j) p := by
  have hg := hc.smoothC p hp
  have hd (s t x y : I) : ContDiffAt ℝ ∞ (d s (gamma u b t x y)) p :=
    ((hg t x y).fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const
  apply ContDiffAt.differentiableAt (n := ∞) _ (by simp)
  unfold R
  refine ((hd i k j a).sub (hd j k i a)).add (ContDiffAt.sum fun l _ => ?_)
  exact ((hg k i l).mul (hg l j a)).sub ((hg k j l).mul (hg l i a))

private theorem wmTrace_cov (hc : LC Ω u b) (hp : p ∈ Ω) (m a j : I) :
    cov u b (ric u b) m a j p = ∑ k, DR u b m k a k j p := by
  have hd : d m (ric u b a j) p = ∑ k, d m (R u b k a k j) p := by
    rw [wmTrace_ric hc]
    unfold d
    rw [fderiv_fun_sum (A := fun k => R u b k a k j)
      (fun k _ => wmTrace_smooth hc hp k a k j), sum_apply]
  have hcanc : (∑ k, ∑ l, gamma u b k m l p * R u b l a k j p) =
      ∑ k, ∑ l, gamma u b l m k p * R u b k a l j p := Finset.sum_comm
  unfold cov DR
  rw [hd]
  simp only [wmTrace_ric hc, Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  rw [hcanc]
  rw [Finset.sum_comm (f := fun l k => gamma u b l m a p * R u b k l k j p),
    Finset.sum_comm (f := fun l k => gamma u b l m j p * R u b k a k l p)]
  ring

theorem contracted (hc : LC Ω u b) (hp : p ∈ Ω) (j : I) :
    (∑ m, ∑ a, gi u b m a p * (2 * cov u b (ric u b) m a j p -
      cov u b (ric u b) j a m p)) = 0 := by
  let F (m k : I) := ∑ a, gi u b m a p * DR u b m k a k j p
  let G (m k : I) := ∑ a, gi u b m a p * DR u b j k a k m p
  have hcy (m k : I) : F m k + F k m - G m k = 0 := by
    have hs : (∑ a, gi u b m a p * DR u b k k a j m p) = F k m := by
      rw [raised_skew hc hp k k m j m, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [wmTrace_DRneg u b p k m a j m, mul_neg, neg_neg]
    rw [← hs]
    unfold F G
    rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    refine Finset.sum_eq_zero fun a _ => ?_
    rw [wmTrace_DRneg u b p j k a k m, mul_neg, sub_neg_eq_add,
      ← mul_add, ← mul_add, cyclic hc hp m k a k j, mul_zero]
  have hsum : (∑ m, ∑ k, (F m k + F k m - G m k)) = 0 :=
    Finset.sum_eq_zero fun m _ => Finset.sum_eq_zero fun k _ => hcy m k
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib] at hsum
  rw [Finset.sum_comm (f := fun m k => F k m)] at hsum
  have hf (m : I) : (∑ k, F m k) = ∑ a, gi u b m a p * cov u b (ric u b) m a j p := by
    simp only [F, wmTrace_cov hc hp, Finset.mul_sum]
    exact Finset.sum_comm
  have hg (m : I) : (∑ k, G m k) = ∑ a, gi u b m a p * cov u b (ric u b) j a m p := by
    simp only [G, wmTrace_cov hc hp, Finset.mul_sum]
    exact Finset.sum_comm
  simp only [hf, hg] at hsum
  simpa only [two_mul, mul_sub, mul_add, Finset.sum_add_distrib, Finset.sum_sub_distrib] using hsum

private theorem srcEntry {M : E → Form} (hm : DifferentiableAt ℝ M p) (v : E) (a c : I) :
    fderiv ℝ (fun q => M q a c) p v = fderiv ℝ M p v a c := by
  have h := (hasFDerivAt_apply (𝕜 := ℝ) c (M p a)).comp p
    ((hasFDerivAt_apply (𝕜 := ℝ) a (M p)).comp p hm.hasFDerivAt)
  exact congrArg (fun D : E →L[ℝ] ℝ => D v) h.fderiv

private theorem srcSym (M : Form) (hs : ∀ a c, M a c = M c a) (x y : E) :
    pair M x y = pair M y x := by
  unfold pair
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro c _
  rw [hs c a]
  ring

private theorem srcDiff {M : E → Form} {x y : E → E} (hm : DifferentiableAt ℝ M p)
    (hx : DifferentiableAt ℝ x p) (hy : DifferentiableAt ℝ y p) (v : E) :
    fderiv ℝ (fun q => pair (M q) (x q) (y q)) p v =
    pair (fderiv ℝ M p v) (x p) (y p) + pair (M p) (fderiv ℝ x p v) (y p) +
    pair (M p) (x p) (fderiv ℝ y p v) := by
  have entry (a c : I) := (hasFDerivAt_apply (𝕜 := ℝ) c (M p a)).comp p
    ((hasFDerivAt_apply (𝕜 := ℝ) a (M p)).comp p hm.hasFDerivAt)
  have dx (a : I) := (hasFDerivAt_apply (𝕜 := ℝ) a (x p)).comp p hx.hasFDerivAt
  have dy (c : I) := (hasFDerivAt_apply (𝕜 := ℝ) c (y p)).comp p hy.hasFDerivAt
  have h := HasFDerivAt.fun_sum (u := Finset.univ) fun a _ =>
    HasFDerivAt.fun_sum (u := Finset.univ) fun c _ => ((entry a c).mul (dx a)).mul (dy c)
  refine (congrArg (fun D : E →L[ℝ] ℝ => D v) h.fderiv).trans ?_
  simp only [sum_apply, add_apply, smul_apply, smul_eq_mul,
    Function.comp_apply, Pi.mul_apply, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.proj_apply, pair, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro c _
  ring

private theorem srcAcc (hc : LC Ω u b) (hy : ContDiffAt ℝ ∞ Y p) (i j : I) :
    acceleration u b Y i j p = acceleration u b Y j i p := by
  have hd := (hy.fderiv_right (m := ∞) (by simp)).differentiableAt (by simp)
  have hv (a c : I) : fderiv ℝ (velocity Y c) p (e a) =
      fderiv ℝ (fderiv ℝ Y) p (e a) (e c) := by
    unfold velocity
    rw [(hd.hasFDerivAt.clm_apply (hasFDerivAt_const (e c) p)).fderiv]
    simp
  unfold acceleration
  rw [hv, hv j, (hy.isSymmSndFDerivAt (by simp)).eq (e i) (e j)]
  simp only [hc.torsion p _ i j]

private theorem srcSub (M : Form) (x y : E) (a : I → ℝ) (z : I → E) :
    pair M x (y - ∑ l, a l • z l) = pair M x y - ∑ l, a l * pair M x (z l) := by
  simp only [pair, Pi.sub_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, mul_sub,
    Finset.sum_sub_distrib, Finset.mul_sum]
  congr 1
  rw [Finset.sum_comm (f := fun l i => ∑ j, a l * (M i j * x i * z l j))]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro l _
  apply Finset.sum_congr rfl
  intros
  ring

theorem source (hc : LC Ω u b) (hp : p ∈ Ω)
    (hy : ContDiffAt ℝ ∞ Y p) (hh : ContDiff ℝ ∞ H) (hs : ∀ y a c, H y a c = H y c a)
    (hv : ContDiff ℝ ∞ P)
    (he : ∀ q ∈ Ω, ∀ i j, ric u b i j q = pair (H (Y q)) (velocity Y i q) (velocity Y j q) +
      P (Y q) * g u b i j q) (i j k : I) :
    cov u b (ric u b) i j k p + cov u b (ric u b) j i k p - cov u b (ric u b) k j i p =
    force u b Y H p (velocity Y k p) i j + force u b Y H p (velocity Y k p) j i +
    fderiv ℝ P (Y p) (velocity Y i p) * g u b j k p +
    fderiv ℝ P (Y p) (velocity Y j p) * g u b i k p -
    fderiv ℝ P (Y p) (velocity Y k p) * g u b j i p := by
  have dy := hy.differentiableAt (by simp)
  have dh := hh.differentiable (by simp) (Y p)
  have dm := dh.comp p dy
  have dv (a : I) : DifferentiableAt ℝ (velocity Y a) p :=
    ((hy.fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const).differentiableAt (by simp)
  have sy (v x y : E) : pair (fderiv ℝ H (Y p) v) x y = pair (fderiv ℝ H (Y p) v) y x := by
    apply srcSym
    intro a c
    rw [← srcEntry dh, ← srcEntry dh v c a, funext (fun q => hs q a c)]
  have cv (m a c : I) : cov u b (ric u b) m a c p =
      pair (fderiv ℝ H (Y p) (velocity Y m p)) (velocity Y a p) (velocity Y c p) +
      pair (H (Y p)) (velocity Y c p) (acceleration u b Y m a p) +
      pair (H (Y p)) (velocity Y a p) (acceleration u b Y m c p) +
      fderiv ℝ P (Y p) (velocity Y m p) * g u b a c p := by
    have eq : ric u b a c =ᶠ[𝓝 p] fun q =>
        pair ((H ∘ Y) q) (velocity Y a q) (velocity Y c q) + (P ∘ Y) q * g u b a c q := by
      filter_upwards [hc.opened.mem_nhds hp] with q hq using he q hq a c
    have dt : DifferentiableAt ℝ (fun q => pair ((H ∘ Y) q) (velocity Y a q) (velocity Y c q)) p := by
      have da := dv a
      have dc := dv c
      unfold pair
      fun_prop
    have dp := hv.differentiable (by simp) (Y p)
    have dg := (hc.smoothG p hp a c).differentiableAt (by simp)
    unfold cov d
    rw [eq.fderiv_eq, fderiv_fun_add dt ((dp.comp p dy).fun_mul dg), add_apply,
      srcDiff dm (dv a) (dv c), fderiv_fun_mul (dp.comp p dy) dg,
      fderiv_comp p dh dy, fderiv_comp p dp dy]
    simp only [add_apply, smul_apply, smul_eq_mul, ContinuousLinearMap.comp_apply,
      Function.comp_apply, show fderiv ℝ Y p (e m) = velocity Y m p from rfl,
      show fderiv ℝ (g u b a c) p (e m) = _ from hc.compat p hp m a c, he p hp, acceleration, srcSub]
    rw [srcSym _ (hs (Y p)) (fderiv ℝ (velocity Y a) p (e m))]
    simp only [Finset.mul_sum, mul_add, Finset.sum_add_distrib]
    have s (l : I) := srcSym _ (hs (Y p)) (velocity Y l p) (velocity Y c p)
    simp only [s, mul_left_comm (gamma u b _ _ _ p) (P (Y p))]
    ring
  rw [cv, cv, cv]
  unfold force
  rw [srcAcc hc hy k j, srcAcc hc hy k i, sy _ (velocity Y j p) (velocity Y k p),
    sy _ (velocity Y i p) (velocity Y k p), sy _ (velocity Y j p) (velocity Y i p)]
  ring

private theorem balance_swap (hc : LC Ω u b) (p : E) (A : Form) :
    (∑ i, ∑ j, gi u b i j p * A j i) = ∑ i, ∑ j, gi u b i j p * A i j := by
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by rw [hc.symI p j i]

private theorem balance_vector (hc : LC Ω u b) (hp : p ∈ Ω) (k : I) (z : E) :
    (∑ i, ∑ j, gi u b i j p * (z i * g u b j k p)) = z k := by
  have row (i : I) : (∑ j, gi u b i j p * (z i * g u b j k p)) = z i * e i k := by
    rw [← hc.inverse p hp i k, Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => mul_left_comm _ _ _
  simp_rw [row]
  simp [e, Pi.single_apply]

private theorem balance_scalar (hc : LC Ω u b) (hp : p ∈ Ω) (a : ℝ) :
    (∑ i, ∑ j, gi u b i j p * (a * g u b j i p)) = 4 * a := by
  have row (i : I) : (∑ j, gi u b i j p * (a * g u b j i p)) = a := by
    calc
      _ = a * (∑ j, gi u b i j p * g u b j i p) := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun j _ => mul_left_comm _ _ _
      _ = a := by rw [hc.inverse p hp i i]; simp [e]
  simp_rw [row]
  norm_num [I]

private theorem balance_basis (hc : LC Ω u b) (hp : p ∈ Ω)
    (hy : ContDiffAt ℝ ∞ Y p) (hh : ContDiff ℝ ∞ H) (hs : ∀ y a c, H y a c = H y c a)
    (hv : ContDiff ℝ ∞ P)
    (he : ∀ q ∈ Ω, ∀ i j, ric u b i j q = pair (H (Y q)) (velocity Y i q) (velocity Y j q) +
      P (Y q) * g u b i j q) (k : I) : residual u b Y H P p (velocity Y k p) = 0 := by
  let z : E := fun i => fderiv ℝ P (Y p) (velocity Y i p)
  let F := force u b Y H p (velocity Y k p)
  have h := congrArg (fun A : Form => ∑ i, ∑ j, gi u b i j p * A i j)
    (show (fun i j => cov u b (ric u b) i j k p + cov u b (ric u b) j i k p -
      cov u b (ric u b) k j i p) = (fun i j => F i j + F j i + z i * g u b j k p +
      z j * g u b i k p - z k * g u b j i p) from
        funext fun i => funext fun j => source hc hp hy hh hs hv he i j k)
  have ht := contracted hc hp k
  simp only [mul_add, mul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib] at h ht
  rw [balance_swap hc p (fun i j => cov u b (ric u b) i j k p), balance_swap hc p F,
    balance_swap hc p (fun i j => z i * g u b j k p), balance_vector hc hp k z,
    balance_scalar hc hp (z k)] at h
  simp_rw [mul_left_comm (gi u b _ _ p) 2, ← Finset.mul_sum] at ht
  change (∑ i, ∑ j, gi u b i j p * F i j) - z k = 0
  linarith only [h, ht]

private theorem balance_linear (u b : Scalar) (Y : E → E) (H : E → Form) (P : Scalar) (p : E) :
    IsLinearMap ℝ (residual u b Y H P p) := by
  constructor
  · intro v w
    have add (i j : I) : force u b Y H p (v + w) i j =
        force u b Y H p v i j + force u b Y H p w i j := by
      simp only [force, pair, map_add, Pi.add_apply, mul_add, add_mul, Finset.sum_add_distrib]
      ring
    simp only [residual, add, mul_add, Finset.sum_add_distrib, map_add]
    ring
  · intro c v
    have smul (i j : I) : force u b Y H p (c • v) i j = c * force u b Y H p v i j := by
      simp only [force, pair, map_smul, Pi.smul_apply, smul_eq_mul, mul_sub, mul_add,
        ← mul_div_assoc, Finset.mul_sum, mul_assoc, mul_left_comm, mul_comm]
    simp only [residual, smul, map_smul, smul_eq_mul, mul_sub, Finset.mul_sum,
      mul_left_comm (gi u b _ _ p) c]

-- BALANCE: contract source and use contracted, dimension four, inverse, then rank.
theorem map_of_einstein (hΩ : IsOpen Ω) (hu : ∀ q ∈ Ω, ContDiffAt ℝ ∞ u q)
    (hb : ContDiff ℝ ∞ b) (hpos : ∀ q ∈ Ω, 0 < u q) (hp : p ∈ Ω)
    (hy : ContDiffAt ℝ ∞ Y p) (hr : Function.Surjective (fderiv ℝ Y p))
    (hh : ContDiff ℝ ∞ H) (hs : ∀ y a c, H y a c = H y c a) (hv : ContDiff ℝ ∞ P)
    (he : ∀ q ∈ Ω, ∀ i j, ric u b i j q = pair (H (Y q)) (velocity Y i q) (velocity Y j q) +
      P (Y q) * g u b i j q) (v : E) : residual u b Y H P p v = 0 := by
  have hc := lc hΩ hu hb hpos
  let L := IsLinearMap.mk' _ (balance_linear u b Y H P p)
  have hL (k : I) : L (fderiv ℝ Y p (e k)) = 0 :=
    balance_basis hc hp hy hh hs hv he k
  obtain ⟨w, rfl⟩ := hr v
  have hw : w = ∑ k, w k • e k := by
    ext i
    simp [Finset.sum_apply, e, Pi.single_apply]
  change L (fderiv ℝ Y p w) = 0
  rw [hw, map_sum, map_sum]
  simp only [map_smul, hL, smul_zero, Finset.sum_const_zero]

-- MAP ROOT
theorem scalar_EL {T ε μ τ A L : ℝ} {b U P : Scalar} {H : E → Form}
    (hb : Wall T μ b) (hr : Regular T ε U P H)
    (he : ∀ q ∈ slab (T+1/2), Realizes T ε μ τ A L b U P H q)
    (p : E) (hp : p ∈ slab (T+1/2)) (v : E) :
    residual (U ∘ fields T ε) b (fields T ε) H P p v = 0 := by
  refine map_of_einstein (Ω := slab (T+1/2)) (isOpen_lt (by fun_prop) continuous_const)
    (fun q hq => hr.smoothU.contDiffAt.comp q (he q hq).smooth) hb.smooth
    (fun q _ => lt_of_lt_of_le zero_lt_one (hr.positive _)) hp
    (he p hp).smooth (he p hp).rank.2 hr.smoothH hr.symmetric hr.smoothP ?_ v
  exact fun q hq => (he q hq).einstein

end WallMap

namespace TanhWall
open Plane (alcShape)
open Real in
private theorem alcRatio (a b : ℝ) (hb : 0 < b) :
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
theorem alcShape_eq {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (v : ℝ) :
    alcShape v σ R = fun s => (v * cosh (σ * R) ^ 2) /
        (sinh (σ * √s) ^ 2 + cosh (σ * R) ^ 2) := by
  funext s
  rw [alcShape, mul_add, mul_sub, alcRatio _ _ (mul_pos hσ hR), mul_div_assoc]

open Real FormalMultilinearSeries in
private theorem alcEvenCosh :
    ∃ f : ℝ → ℝ, (∀ s, AnalyticAt ℝ f s) ∧ (∀ x : ℝ, f (x^2) = cosh x) ∧ ∀ s, -1 ≤ f s := by
  let p := ofScalars ℝ (fun n => (1 : ℝ) / (Nat.factorial (2 * n) : ℝ))
  have hrad : p.radius = ⊤ := by
    apply p.radius_eq_top_of_summable_norm
    intro r
    refine ((hasSum_cosh (√(r : ℝ))).congr_fun ?_).summable
    intro n
    rw [pow_mul, sq_sqrt r.coe_nonneg]
    simp only [p, ofScalars_norm, Real.norm_eq_abs, abs_of_pos (by positivity :
      (0:ℝ) < 1 / (Nat.factorial (2 * n) : ℝ))]
    ring
  have hsq : ∀ x : ℝ, p.sum (x^2) = cosh x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cosh x).congr_fun ?_).tsum_eq
    intro n
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul]
    ring
  have hnegsq : ∀ x : ℝ, p.sum (-(x^2)) = cos x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cos x).congr_fun ?_).tsum_eq
    intro n
    rw [← neg_one_mul (x^2)]
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul, mul_pow]
    ring
  refine ⟨p.sum, ?_, hsq, ?_⟩
  · intro s
    apply ((p.hasFPowerSeriesOnBall (by rw [hrad]; exact ENNReal.zero_lt_top)).analyticAt_of_mem
      ?_)
    rw [Metric.mem_eball, hrad]
    exact (edist_ne_top _ _).lt_top
  · intro s
    rcases le_total 0 s with h | h
    · rw [← sq_sqrt h, hsq]
      exact le_trans (by norm_num : (-1:ℝ) ≤ 0) (cosh_pos _).le
    · rw [show s = -((√(-s))^2) by rw [sq_sqrt (neg_nonneg.mpr h), neg_neg], hnegsq]
      exact neg_one_le_cos _

open Real in
theorem alcAnalyticExtension {v σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) :
    ∃ F : ℝ → ℝ, (∀ s, AnalyticAt ℝ F s) ∧ ∀ s, 0 ≤ s → F s = alcShape v σ R s := by
  obtain ⟨f, hf, hsq, hlo⟩ := alcEvenCosh
  refine ⟨fun s => v * cosh (σ * R)^2 /
    ((f ((2 * σ)^2 * s) - 1) / 2 + cosh (σ * R)^2), ?_, ?_⟩
  · have h := sinh_pos_iff.mpr (mul_pos hσ hR)
    intro s
    have ha : AnalyticAt ℝ (fun t => (2 * σ)^2 * t) s := analyticAt_const.mul analyticAt_id
    have hb : AnalyticAt ℝ (fun t => (f ((2 * σ)^2 * t) - 1) / 2 + cosh (σ * R)^2) s :=
      ((((hf _).comp ha).sub analyticAt_const).div_const).add analyticAt_const
    refine analyticAt_const.div hb ?_
    rw [cosh_sq]
    exact ne_of_gt (by linarith [hlo ((2 * σ)^2 * s), sq_pos_of_pos h])
  · intro s hs
    rw [alcShape_eq hσ hR]
    dsimp only
    rw [show (2 * σ)^2 * s = (2 * (σ * √s))^2 by
      rw [← mul_assoc, mul_pow (2*σ), sq_sqrt hs], hsq, cosh_two_mul, cosh_sq (σ * √s)]
    ring


open Real

def sqDist (X : ℝ → ℝ) (p : E) := (p 1 - X (p 0)) ^ 2 + p 2 ^ 2 + p 3 ^ 2

def pulse (V X : ℝ → ℝ) (σ R : ℝ) (p : E) := alcShape (V (p 0)) σ R (sqDist X p)

theorem sq_nonneg_dist (X : ℝ → ℝ) (p : E) : 0 ≤ sqDist X p := by
  unfold sqDist
  positivity

theorem smooth_sq {X : ℝ → ℝ} (hX : ContDiff ℝ ∞ X) : ContDiff ℝ ∞ (sqDist X) := by
  unfold sqDist
  fun_prop

theorem smooth_pulse {V X : ℝ → ℝ} (hV : ContDiff ℝ ∞ V) (hX : ContDiff ℝ ∞ X)
    {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) : ContDiff ℝ ∞ (pulse V X σ R) := by
  obtain ⟨F, hF, he⟩ := alcAnalyticExtension (v := 1) hσ hR
  have eq : pulse V X σ R = fun p => V (p 0) * F (sqDist X p) := by
    funext p
    rw [he _ (sq_nonneg_dist X p)]
    simp only [pulse, alcShape, one_mul]
  rw [eq]
  have hd : ContDiff ℝ ∞ F := contDiff_iff_contDiffAt.mpr (fun s => (hF s).contDiffAt)
  exact (hV.comp (contDiff_apply ℝ (fun _ : I => ℝ) 0)).mul (hd.comp (smooth_sq hX))

theorem compare_radius (T : ℝ) {X : ℝ → ℝ} (hX : ContDiff ℝ ∞ X) :
    ∃ M : ℝ, 0 ≤ M ∧ ∀ p ∈ J T, √(1 + radiusSq p) ≤ 2 * √(sqDist X p) + M := by
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := -(T+1)) (b := T+1)).exists_bound_of_continuousOn
    hX.continuous.continuousOn
  refine ⟨1+2*|C|, by positivity, fun p hp => ?_⟩
  have ht : |p 0| < T+1 := hp
  have hXle : |X (p 0)| ≤ |C| := by
    rw [← Real.norm_eq_abs]
    exact (hC _ (abs_le.mp ht.le)).trans (le_abs_self C)
  have hs := Real.sq_sqrt (sq_nonneg_dist X p)
  have hm := pow_le_pow_left₀ (abs_nonneg _) hXle 2
  rw [sq_abs, sq_abs] at hm
  refine Real.sqrt_le_iff.mpr ⟨by positivity, ?_⟩
  have h : 1 + radiusSq p ≤ 1 + 4 * sqDist X p + 4 * C ^ 2 := by
    unfold radiusSq sqDist
    nlinarith [sq_nonneg (p 1 - 2 * X (p 0)), sq_nonneg (p 1 - X (p 0)),
      sq_nonneg (p 2), sq_nonneg (p 3), sq_nonneg C]
  refine h.trans ?_
  nlinarith [Real.sqrt_nonneg (sqDist X p), abs_nonneg C, sq_abs C,
    mul_nonneg (Real.sqrt_nonneg (sqDist X p)) (abs_nonneg C)]

theorem center_rapid {X : ℝ → ℝ} (hX : ContDiff ℝ ∞ X) (T μ : ℝ)
    {f : Fn} (hf : ContDiff ℝ ∞ f) (hz : ∀ p, 2 < sqDist X p → f p = 0) : Rapid T μ f := by
  obtain ⟨M,hM,hcomp⟩ := compare_radius T hX
  let L := max (T+1) (4+M)
  have hL : 0 ≤ L := le_trans (by positivity) (le_max_right _ _)
  have hK : IsCompact (Metric.closedBall (0 : E) L) := isCompact_closedBall _ _
  refine ⟨fun _ _ => hf.contDiffAt, fun w => ?_⟩
  have hw : ContDiff ℝ ∞ (jet w f) := by
    induction w with
    | nil => exact hf
    | cons i w ih => exact (contDiff_infty_iff_fderiv.mp ih).2.clm_apply contDiff_const
  have he : Continuous (fun p => jet w f p / weight μ p) := by
    apply hw.continuous.div
    · unfold weight radiusSq; fun_prop
    · exact fun _ => (Real.exp_pos _).ne'
  obtain ⟨C,hC⟩ := hK.exists_bound_of_continuousOn he.continuousOn
  refine ⟨0, max C 0, le_max_right _ _, fun p hp => ?_⟩
  have hwpos : 0 < weight μ p := Real.exp_pos _
  simp only [pow_zero, mul_one, abs_of_pos hwpos]
  by_cases h : 2 < sqDist X p
  · have hjet : jet w f =ᶠ[𝓝 p] (fun _ => 0) := by
      clear hw he hC
      induction w with
      | nil =>
        filter_upwards [((smooth_sq hX).continuous.tendsto p).eventually (lt_mem_nhds h)] with q hq
        exact hz q hq
      | cons i w ih =>
        filter_upwards [ih.fderiv (𝕜 := ℝ)] with q hq
        simp [jet, d, hq, fderiv_fun_const]
    rw [hjet.eq_of_nhds, abs_zero]
    positivity
  have hrad : √(1 + radiusSq p) ≤ 4 + M := by
    have hd : √(sqDist X p) ≤ 2 := Real.sqrt_le_iff.mpr ⟨by norm_num, by linarith⟩
    linarith [hcomp p hp]
  have hpK : p ∈ Metric.closedBall (0 : E) L := by
    rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg hL]
    intro i
    rw [Real.norm_eq_abs]
    by_cases hi : i = 0
    · subst i; exact le_trans (show |p 0| < T+1 from hp).le (le_max_left _ _)
    apply le_trans _ (hrad.trans (le_max_right _ _))
    rw [Real.le_sqrt (abs_nonneg _) (by unfold radiusSq; positivity), sq_abs]
    unfold radiusSq
    have hi' : i = 1 ∨ i = 2 ∨ i = 3 := by fin_cases i <;> first | contradiction | decide
    rcases hi' with rfl | rfl | rfl <;> linarith [sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3)]
  have hb := (hC p hpK).trans (le_max_left C 0)
  rw [Real.norm_eq_abs, abs_div, abs_of_pos hwpos, div_le_iff₀ hwpos] at hb
  exact hb

theorem exp_rapid {T μ : ℝ} {f : Fn} (hf : Poly T f) {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ p ∈ J T, exp (f p) ≤ C * weight μ p) : Rapid T μ (fun p => exp (f p)) := by
  have hjet (w : List I) : ∃ a, Poly T a ∧ ∀ p ∈ J T, jet w (fun q => exp (f q)) p = a p * exp (f p) := by
    induction w with
    | nil => exact ⟨_, poly_const T 1, fun _ _ => (one_mul _).symm⟩
    | cons i w ih =>
      obtain ⟨a, ha, he⟩ := ih
      refine ⟨_, (ha.d i).add (ha.mul (hf.d i)), fun p hp => ?_⟩
      have ho : IsOpen (J T) := isOpen_lt (continuous_apply 0).abs continuous_const
      have hj : jet w (fun q => exp (f q)) =ᶠ[𝓝 p] fun q => a q * exp (f q) :=
        (ho.eventually_mem hp).mono he
      have hd := ((hf.1 p hp).differentiableAt (by simp)).hasFDerivAt.exp
      simp only [jet, d, hj.fderiv_eq (𝕜 := ℝ), fderiv_fun_mul
        ((ha.1 p hp).differentiableAt (by simp)) hd.differentiableAt,
        hd.fderiv, add_apply, smul_apply, smul_eq_mul]
      ring
  refine ⟨fun p hp => (hf.1 p hp).exp, fun w => ?_⟩
  obtain ⟨a,ha,he⟩ := hjet w
  obtain ⟨n,D,hD,hb⟩ := ha.2 []
  refine ⟨n,D*C,mul_nonneg hD hC, fun p hp => ?_⟩
  have hB : |a p| ≤ D * (1 + radiusSq p)^n := by simpa [jet] using hb p hp
  rw [he p hp, abs_mul, abs_of_pos (exp_pos _), abs_of_pos (show 0 < weight μ p from exp_pos _)]
  exact (mul_le_mul hB (h p hp) (exp_pos _).le ((abs_nonneg _).trans hB)).trans (le_of_eq (by ring))

theorem absorb {T μ : ℝ} {f : Fn} (hf : Rapid T μ f) (hμ : 0 < μ) (w : List I) :
    ∃ C : ℝ, ∀ p ∈ J T, |jet w f p| ≤ C * weight (μ/2) p := by
  obtain ⟨n,C,hC,hb⟩ := hf.2 w
  let a := μ/2
  have ha : 0 < a := by unfold a; positivity
  refine ⟨C * ((2*n).factorial / a ^ (2*n)), fun p hp => (hb p hp).trans ?_⟩
  let r := √(1 + radiusSq p)
  have hr : 0 ≤ r := sqrt_nonneg _
  have hs : r^2 = 1 + radiusSq p := sq_sqrt (by unfold radiusSq; positivity)
  have h : (1 + radiusSq p)^n ≤ ((2*n).factorial / a^(2*n)) * exp (a*r) := by
    have he := pow_div_factorial_le_exp (a*r) (mul_nonneg ha.le hr) (2*n)
    rw [mul_pow, pow_mul r, hs, div_le_iff₀ (by positivity)] at he
    rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
    simpa only [mul_comm] using he
  have hw : |weight μ p| = exp (-a*r) * weight (μ/2) p := by
    unfold weight
    rw [abs_of_pos (exp_pos _), ← exp_add]
    congr 1
    unfold a r
    ring
  rw [hw]
  apply (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h hC)
    (by unfold weight; positivity)).trans
  rw [show -a*r = -(a*r) by ring, exp_neg]
  field_simp
  exact le_rfl

def floorSq (X : ℝ → ℝ) (p : E) := sqDist X p + smoothTransition (2 - sqDist X p)

theorem floor_lo (X : ℝ → ℝ) (p : E) : 1 ≤ floorSq X p := by
  unfold floorSq
  rcases le_total 1 (sqDist X p) with h|h
  · exact h.trans (le_add_of_nonneg_right (smoothTransition.nonneg _))
  · rw [smoothTransition.one_of_one_le (by linarith)]
    exact le_add_of_nonneg_left (sq_nonneg_dist _ _)

def q (X : ℝ → ℝ) (σ : ℝ) (p : E) := exp (-2 * (σ * √(floorSq X p)))

theorem q_rapid (T : ℝ) {X : ℝ → ℝ} (hX : ContDiff ℝ ∞ X) {σ : ℝ} (hσ : 0 < σ) :
    Rapid T σ (q X σ) := by
  have hcut := center_rapid hX T σ (f := fun p => smoothTransition (2 - sqDist X p))
    (smoothTransition.contDiff.comp (contDiff_const.sub (smooth_sq hX)))
    (fun p hp => smoothTransition.zero_of_nonpos (by linarith))
  have hsq {f : Fn} (hf : Poly T f) : Poly T (fun p => f p ^ 2) := by
    simpa only [pow_two] using hf.mul hf
  have hs : Poly T (sqDist X) := (((hsq ((poly_coord T 1).sub (poly_time T hX))).add
    (hsq (poly_coord T 2)))).add (hsq (poly_coord T 3))
  have hF : Poly T (floorSq X) := hs.add (hcut.poly hσ)
  have hrt := hF.sqrt zero_lt_one (fun p _ => floor_lo X p)
  obtain ⟨M, _, hM⟩ := compare_radius T hX
  refine exp_rapid ((poly_const T (-2)).mul ((poly_const T σ).mul hrt)) (exp_pos (σ*M)).le ?_
  intro p hp
  have hr : √(sqDist X p) ≤ √(floorSq X p) :=
    sqrt_le_sqrt (le_add_of_nonneg_right (smoothTransition.nonneg _))
  rw [weight, ← exp_add, exp_le_exp]
  nlinarith [mul_le_mul_of_nonneg_left ((hM p hp).trans
    (add_le_add_left (mul_le_mul_of_nonneg_left hr (by norm_num : (0:ℝ) ≤ 2)) M)) hσ.le]

def denom (b z : ℝ) := 1 + (4 * cosh b ^ 2 - 2) * z + z * z

theorem denom_lo (b : ℝ) {z : ℝ} (hz : 0 ≤ z) : 1 ≤ denom b z := by
  have hc : 0 ≤ 4 * cosh b ^ 2 - 2 := by nlinarith [one_le_cosh b]
  unfold denom
  exact (le_add_of_nonneg_right (mul_nonneg hc hz)).trans (le_add_of_nonneg_right (mul_nonneg hz hz))

theorem denom_eq (a b : ℝ) :
    denom b (exp (-2*a)) = 4 * exp (-2*a) * (sinh a ^ 2 + cosh b ^ 2) := by
  rw [denom, sinh_eq, show -2*a = -(a+a) by ring, exp_neg, exp_neg, exp_add]
  field_simp
  ring

def tail (V X : ℝ → ℝ) (σ R : ℝ) (p : E) :=
  q X σ p * (4 * (V (p 0) * cosh (σ*R)^2)) * (denom (σ*R) (q X σ p))⁻¹

theorem tail_eq {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (V X : ℝ → ℝ)
    (p : E) (hp : 2 < sqDist X p) : tail V X σ R p = pulse V X σ R p := by
  have hf : floorSq X p = sqDist X p := by
    rw [floorSq, smoothTransition.zero_of_nonpos (by linarith), add_zero]
  rw [pulse, alcShape_eq hσ hR, tail, q, hf, denom_eq]
  dsimp only
  have hh : 0 < sinh (σ * √(sqDist X p)) ^ 2 + cosh (σ * R) ^ 2 := by positivity
  field_simp

theorem tail_smooth {V X : ℝ → ℝ} (hV : ContDiff ℝ ∞ V) (hX : ContDiff ℝ ∞ X)
    (σ R : ℝ) : ContDiff ℝ ∞ (tail V X σ R) := by
  have hs : ContDiff ℝ ∞ (floorSq X) := (smooth_sq hX).add
    (smoothTransition.contDiff.comp (contDiff_const.sub (smooth_sq hX)))
  have hq : ContDiff ℝ ∞ (q X σ) := (contDiff_const.mul (contDiff_const.mul
    (hs.sqrt (fun p => (zero_lt_one.trans_le (floor_lo X p)).ne')))).exp
  have hd : ContDiff ℝ ∞ (fun p => denom (σ*R) (q X σ p)) :=
    (contDiff_const.add (contDiff_const.mul hq)).add (hq.mul hq)
  exact (hq.mul (contDiff_const.mul ((hV.comp (contDiff_apply ℝ (fun _ : I => ℝ) 0)).mul
    contDiff_const))).mul (hd.inv (fun p =>
      (zero_lt_one.trans_le (denom_lo _ (show 0 ≤ q X σ p from (exp_pos _).le))).ne'))

theorem pulse_rapid (T : ℝ) {V X : ℝ → ℝ} (hV : ContDiff ℝ ∞ V) (hX : ContDiff ℝ ∞ X)
    {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) : Rapid T σ (pulse V X σ R) := by
  have hq := q_rapid T hX hσ
  have hp := hq.poly hσ
  have hd : Poly T (fun p => denom (σ*R) (q X σ p)) :=
    ((poly_const T 1).add ((poly_const T (4 * cosh (σ*R)^2 - 2)).mul hp)).add (hp.mul hp)
  have hi := hd.inv zero_lt_one (fun p _ =>
    denom_lo _ (show 0 ≤ q X σ p from (exp_pos _).le))
  have ht : Rapid T σ (tail V X σ R) := (hq.mul ((poly_const T 4).mul
    ((poly_time T hV).mul (poly_const T (cosh (σ*R)^2))))).mul hi
  have hc := center_rapid hX T σ
    ((smooth_pulse hV hX hσ hR).sub (tail_smooth hV hX σ R))
    (fun p h => sub_eq_zero.mpr (tail_eq hσ hR V X p h).symm)
  exact (hc.add ht).congr (fun _ _ => sub_add_cancel _ _)

theorem tanh_wall (T : ℝ) {V X : ℝ → ℝ} (hV : ContDiff ℝ ∞ V) (hX : ContDiff ℝ ∞ X)
    (hoff : ∀ t < 0, V t = 0) {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) :
    Wall T (σ/2) (pulse V X σ R) := by
  refine ⟨smooth_pulse hV hX hσ hR, ?_, absorb (pulse_rapid T hV hX hσ hR) hσ⟩
  have h : MapsTo V (Iio 0) {0} := fun t ht => hoff t ht
  have hc := h.closure hV.continuous
  rw [closure_Iio, closure_singleton] at hc
  intro p hp
  have hv : V (p 0) = 0 := hc hp
  simp only [pulse, alcShape, hv, zero_mul]

end TanhWall

namespace Preflight
variable {T ε μ τ A L : ℝ} {b U P : Fn} {H : Ten}
theorem seed_le (hc : ChartFacts T ε) (p : E) (hp : p ∈ J T) (i : I) :
    seedU T ε p ^ 2 / 2 * seedS T ε p i i ≤
      dot (fderiv ℝ (fields T ε) p (e i)) (fderiv ℝ (fields T ε) p (e i)) / B (fields T ε p)^2 := by
  let y := fields T ε p
  let v := fderiv ℝ (fields T ε) p (e i)
  have hb : 0 < B y := by linarith [show 5/6 < B y from hc.localB p hp]
  have hs : dot y y ≤ 6 * B y := by
    linarith [show dot y y < 1 from hc.small _ (hc.source p hp), show 5/6 < B y from hc.localB p hp]
  have hv : 0 ≤ dot v v := Finset.sum_nonneg fun _ _ => mul_self_nonneg _
  have hq : dot y v ^ 2 ≤ dot y y * dot v v := by
    simpa only [dot, sq] using Finset.sum_mul_sq_le_sq_mul_sq Finset.univ y v
  rw [← SeedCalc.usq hc p hp,seedS,pull,seed_pair]
  change (B y)⁻¹ / 2 * (dot v v / B y + dot y v * dot y v / (6 * B y ^ 2)) ≤ dot v v / B y ^ 2
  field_simp
  nlinarith [mul_le_mul_of_nonneg_right hs hv]

theorem speed (T : ℝ) (a : I) : (∑ i, SeedCalc.D T a i (origin T) ^ 2) ≤ 20 := by
  fin_cases a <;> norm_num [Fin.sum_univ_succ, SeedCalc.D, e, Pi.single_apply, origin]

theorem seed_neg (hc : ChartFacts T ε) (hp : origin T ∈ J T) (hT : 0 < T) (hε : 0 < ε) :
    seedU T ε (origin T) ^ 2 / 2 * (∑ i, seedS T ε (origin T) i i) +
      P₀ T ε (fields T ε (origin T)) < 0 := by
  let p := origin T
  let Y := fields T ε
  let v := fun i => fderiv ℝ Y p (e i)
  have hb : 0 < B (Y p) := by linarith [show 5/6 < B (Y p) from hc.localB p hp]
  have hc' : 20 < 2 * c T := by unfold c; nlinarith
  have hv : (∑ i, dot (v i) (v i)) < 2 * c T / ε^2 * ∑ a, Y p a ^ 4 := by
    unfold dot
    rw [Finset.sum_comm, Finset.mul_sum]
    apply Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty
    intro a _
    have hn : 0 < den T p a := by linarith [hc.denom p hp a]
    calc
      _ = (ε / (den T p a)^2)^2 * ∑ i, SeedCalc.D T a i p ^ 2 := by
        rw [Finset.mul_sum]; apply Finset.sum_congr rfl
        intro i _
        simp only [v,Y,SeedCalc.dfield hc p hp,div_eq_mul_inv,← inv_pow]; ring
      _ < (ε / (den T p a)^2)^2 * (2 * c T) :=
        mul_lt_mul_of_pos_left ((speed T a).trans_lt hc') (by positivity)
      _ = _ := by simp only [Y,fields]; field_simp
  rw [← lt_neg_iff_add_neg]
  rw [Finset.mul_sum]
  refine lt_of_le_of_lt (Finset.sum_le_sum fun i _ => seed_le hc p hp i) ?_
  rw [← Finset.sum_div]
  exact lt_of_lt_of_eq (div_lt_div_of_pos_right hv (sq_pos_of_pos hb)) (by
    unfold P₀; unfold Y p; ring)

theorem neg (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1) (hμ : 0 < μ) (hτ : τ ∈ Ioo (-T) 0)
    (hb : Wall T μ b) (hr : Regular T ε U P H)
    (hR : ∀ q ∈ core T, Realizes T ε μ τ A L b U P H q) :
    rho T ε U P H (origin T) < 0 := by
  let p := origin T
  let Y := fields T ε
  let u := U ∘ Y
  have pt : p 0 = -T := rfl
  have hp : p ∈ core T := by change |p 0| < T + 1/2; rw [pt,abs_neg,abs_of_pos hT]; linarith
  have hj : p ∈ J T := by change |p 0| < T + 1; rw [pt,abs_neg,abs_of_pos hT]; linarith
  have hc := chart_facts hT hε
  have hs := seed_id hT hε hc
  have he : u =ᶠ[𝓝 p] seedU T ε := by
    have ho : IsOpen (core T) := isOpen_lt (by fun_prop) continuous_const
    have hq : ∀ᶠ q : E in 𝓝 p, q 0 < τ :=
      (isOpen_lt (continuous_apply (0:I)) continuous_const).mem_nhds (show p 0 < τ by rw [pt]; exact hτ.1)
    filter_upwards [ho.mem_nhds hp, hq] with q hq ht
    change U (fields T ε q) = _
    rw [(hR q hq).coupling]
    simp [scale,boost,expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr ht.le),seedU]
  have hd (i : I) : d i u =ᶠ[𝓝 p] d i (seedU T ε) := by
    filter_upwards [eventually_eventually_nhds.mpr he] with q hq
    exact congrArg (fun D : E →L[ℝ] ℝ => D (e i)) (EventuallyEq.fderiv_eq (𝕜 := ℝ) hq)
  have hdd (i j : I) : d i (d j u) p = d i (d j (seedU T ε)) p :=
    congrArg (fun D : E →L[ℝ] ℝ => D (e i)) ((hd j).fderiv_eq (𝕜 := ℝ))
  have hdu (i : I) := (hd i).eq_of_nhds
  have hp0 : p 0 < 0 := by rw [pt]; linarith
  have hb0 := hb.off p hp0.le
  have hw := (wall_bounds hμ hb).off p hp0
  have hess0 (i j : I) : hess b u p i j = hess 0 (seedU T ε) p i j := by
    rw [SeedCalc.flat]
    simp [hess,hdd,(hw i j).2.2]
  have gi0 (i j : I) : gi 1 b i j p = gi 1 0 i j p := by simp [gi,hb0]
  have potential0 : potential b u (seedL T ε) p = P₀ T ε (Y p) := by
    rw [← show potential 0 (seedU T ε) (seedL T ε) p = P₀ T ε (Y p) from hs.scalar p hj]
    simp only [potential,box,gradSq,hess0,gi0,hdu,he.eq_of_nhds]
  have hpos : 0 < u p := zero_lt_one.trans_le (hr.positive (Y p))
  have kinetic0 (i : I) : kineticForm b u (seedL T ε) p i i = seedS T ε p i i := by
    rw [kineticForm,curv,(hw i i).2.1,zero_add,hess0,(hw i i).1,hs.spatial p hj,← he.eq_of_nhds]
    exact mul_div_cancel_left₀ _ hpos.ne'
  have smooth : ContDiffAt ℝ ∞ u p := hr.smoothU.contDiffAt.comp p (hc.smooth p hj)
  have diag (i : I) : pair (H (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e i)) =
      seedS T ε p i i + (P₀ T ε (Y p) - P (Y p)) * g u b i i p := by
    have eqn : ric u b i i p = pair (H (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e i)) +
        P (Y p) * g u b i i p := (hR p hp).einstein i i
    rw [conformal_ric hb.smooth (seedL T ε) p smooth hpos,kinetic0,potential0] at eqn
    linear_combination -eqn
  have metric : (∑ i, g u b i i p) = 2 / u p ^ 2 := by
    norm_num [Fin.sum_univ_succ,g,hb0,e,Pi.single_apply]; ring
  change u p ^ 2 / 2 * (∑ i, pair (H (Y p)) (fderiv ℝ Y p (e i)) (fderiv ℝ Y p (e i))) + P (Y p) < 0
  simp only [diag,Finset.sum_add_distrib,← Finset.mul_sum,metric]
  refine lt_of_eq_of_lt ?_ (seed_neg hc hj hT hε.1)
  change _ = seedU T ε p ^ 2 / 2 * (∑ i, seedS T ε p i i) + P₀ T ε (Y p)
  rw [← he.eq_of_nhds]
  field_simp; ring

end Preflight

theorem finite_flight {T ε τ : ℝ} (hT : 0 < T) (hε : ε ∈ Ioc (0 : ℝ) 1)
    (hτ : τ ∈ Ioo (-T) 0) :
    (∀ (μ : ℝ) (b : E → ℝ), 0 < μ → Wall T μ b →
      Coupled T ε μ τ (fun p => ![b p, 0])) ∧
    (∀ (σ R : ℝ) (V X : ℝ → ℝ), 0 < σ → 0 < R → ContDiff ℝ ∞ V → ContDiff ℝ ∞ X →
      (∀ t ≤ 0, V t = 0) →
      let B := Plane.flight V X σ R
      Wall T (σ/2) (fun p => B p 0) ∧ Coupled T ε (σ/2) τ B) := by
  have general (μ : ℝ) (b : E → ℝ) (hμ : 0 < μ) (hb : Wall T μ b) :
      Coupled T ε μ τ (fun p => ![b p, 0]) := by
    obtain ⟨A, L, U, P, H, hA, hL, hr, he⟩ := finite_wall_realization hT hε hμ hτ hb
    refine ⟨A, L, U, P, H, hA, hL, hr, Preflight.neg hT hε hμ hτ hb hr he, ?_⟩
    intro p hp
    refine ⟨he p hp, WallMap.scalar_EL hb hr he p hp, ?_⟩
    intro v w
    have hu : 0 < U (fields T ε p) := lt_of_lt_of_le zero_lt_one (hr.positive _)
    simp [Plane.g, g, pair, Fin.sum_univ_four, e, Pi.single_apply]
    field_simp
    ring
  refine ⟨general, ?_⟩
  intro σ R V X hσ hR hV hX hoff
  let B := Plane.flight V X σ R
  let b : E → ℝ := fun p => B p 0
  have hshift : b = TanhWall.pulse V X σ R := by
    funext p
    simp [b, B, Plane.flight, TanhWall.pulse, TanhWall.sqDist, Plane.alcShape]
  have hw : Wall T (σ/2) b := by
    rw [hshift]
    exact TanhWall.tanh_wall T hV hX (fun t ht => hoff t ht.le) hσ hR
  exact ⟨hw, general (σ/2) b (by positivity) hw⟩

end InverseWall

namespace Plane
open MeasureTheory

open Real in
private theorem alcRatio (a b : ℝ) (hb : 0 < b) :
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
theorem alcShape_eq {σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) (v : ℝ) :
    alcShape v σ R = fun s => (v * cosh (σ * R) ^ 2) /
        (sinh (σ * √s) ^ 2 + cosh (σ * R) ^ 2) := by
  funext s
  rw [alcShape, mul_add, mul_sub, alcRatio _ _ (mul_pos hσ hR), mul_div_assoc]

open Real FormalMultilinearSeries in
private theorem alcEvenCosh :
    ∃ f : ℝ → ℝ, ContDiff ℝ ∞ f ∧ (∀ x : ℝ, f (x^2) = cosh x) ∧ ∀ s, -1 ≤ f s := by
  let p := ofScalars ℝ (fun n => (1 : ℝ) / (Nat.factorial (2 * n) : ℝ))
  have hrad : p.radius = ⊤ := by
    apply p.radius_eq_top_of_summable_norm
    intro r
    refine ((hasSum_cosh (√(r : ℝ))).congr_fun ?_).summable
    intro n
    rw [pow_mul, sq_sqrt r.coe_nonneg]
    simp only [p, ofScalars_norm, Real.norm_eq_abs, abs_of_pos (by positivity :
      (0:ℝ) < 1 / (Nat.factorial (2 * n) : ℝ))]
    ring
  have hsq : ∀ x : ℝ, p.sum (x^2) = cosh x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cosh x).congr_fun ?_).tsum_eq
    intro n
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul]
    ring
  have hnegsq : ∀ x : ℝ, p.sum (-(x^2)) = cos x := by
    intro x
    unfold FormalMultilinearSeries.sum
    refine ((hasSum_cos x).congr_fun ?_).tsum_eq
    intro n
    rw [← neg_one_mul (x^2)]
    simp only [p, ofScalars_apply_eq, smul_eq_mul, pow_mul, mul_pow]
    ring
  refine ⟨p.sum, contDiff_iff_contDiffAt.mpr ?_, hsq, ?_⟩
  · intro s
    apply ((p.hasFPowerSeriesOnBall (by rw [hrad]; exact ENNReal.zero_lt_top)).analyticAt_of_mem
      ?_).contDiffAt
    rw [Metric.mem_eball, hrad]
    exact (edist_ne_top _ _).lt_top
  · intro s
    rcases le_total 0 s with h | h
    · rw [← sq_sqrt h, hsq]
      exact le_trans (by norm_num : (-1:ℝ) ≤ 0) (cosh_pos _).le
    · rw [show s = -((√(-s))^2) by rw [sq_sqrt (neg_nonneg.mpr h), neg_neg], hnegsq]
      exact neg_one_le_cos _

open Real in
theorem alcSmoothExtension {v σ R : ℝ} (hσ : 0 < σ) (hR : 0 < R) :
    ∃ F : ℝ → ℝ, ContDiff ℝ ∞ F ∧ ∀ s, 0 ≤ s → F s = alcShape v σ R s := by
  obtain ⟨f, hf, hsq, hlo⟩ := alcEvenCosh
  refine ⟨fun s => v * cosh (σ * R)^2 /
    ((f ((2 * σ)^2 * s) - 1) / 2 + cosh (σ * R)^2), ?_, ?_⟩
  · have h := sinh_pos_iff.mpr (mul_pos hσ hR)
    refine contDiff_const.div
      ((((hf.comp (contDiff_const.mul contDiff_id)).sub contDiff_const).div_const 2).add
        contDiff_const) ?_
    intro s
    rw [cosh_sq]
    exact ne_of_gt (by linarith [hlo ((2 * σ)^2 * s), sq_pos_of_pos h])
  · intro s hs
    rw [alcShape_eq hσ hR]
    dsimp only
    rw [show (2 * σ)^2 * s = (2 * (σ * √s))^2 by
      rw [← mul_assoc, mul_pow (2*σ), sq_sqrt hs], hsq, cosh_two_mul, cosh_sq (σ * √s)]
    ring

private theorem flight_smooth {V X : ℝ → ℝ} {σ R : ℝ} (hV : ContDiff ℝ ∞ V)
    (hX : ContDiff ℝ ∞ X) (hσ : 0 < σ) (hR : 0 < R) : ContDiff ℝ ∞ (flight V X σ R) := by
  obtain ⟨F, hF, he⟩ := alcSmoothExtension (v := 1) hσ hR
  let rad := fun p : E => (p 1 - X (p 0))^2 + p 2^2 + p 3^2
  have hx : ContDiff ℝ ∞ (fun p => flight V X σ R p 0) := by
    have heq : (fun p => flight V X σ R p 0) = fun p => V (p 0) * F (rad p) := by
      funext p
      rw [he _ (by unfold rad; positivity)]
      rfl
    rw [heq]
    unfold rad
    fun_prop
  apply contDiff_pi.mpr
  · intro i
    fin_cases i
    · exact hx
    · exact contDiff_const (c := (0 : ℝ))

open Real in
private theorem station_height {σ R M δ : ℝ} (hσ : 0 < σ) (hR : 0 < R) (hM : 0 < M)
    (hδ : 0 < δ) : ∃ Y : ℝ, 0 < Y ∧ ∀ w r : ℝ, |w| ≤ M → Y^2 ≤ r →
      |w * alcShape 1 σ R r| < δ := by
  let C := cosh (σ * R)^2
  have hC : 0 < C := pow_pos (cosh_pos _) _
  obtain ⟨Y, hy⟩ := exists_gt (max 0 (arsinh (√(M*C/δ)) / σ))
  obtain ⟨hY, h⟩ := max_lt_iff.mp hy
  refine ⟨Y, hY, fun w r hw hr => ?_⟩
  have hs : √(M*C/δ) < sinh (σ * √r) := by
    apply (sinh_arsinh _).symm.trans_lt
    rw [sinh_lt_sinh]
    apply ((div_lt_iff₀ hσ).mp h).trans_le
    rw [mul_comm Y]
    exact mul_le_mul_of_nonneg_left ((le_sqrt hY.le (by nlinarith)).mpr hr) hσ.le
  have ht : M*C/δ < sinh (σ * √r)^2 + C := by
    nlinarith [sq_sqrt (show 0 ≤ M*C/δ by positivity), sqrt_nonneg (M*C/δ)]
  rw [alcShape_eq hσ hR, one_mul, ← mul_div_assoc]
  change |w * C / (sinh (σ * √r)^2 + C)| < δ
  rw [abs_div, abs_mul, abs_of_pos hC, abs_of_pos (by positivity : 0 < sinh (σ * √r)^2 + C),
    div_lt_iff₀ (by positivity), mul_comm δ]
  exact (mul_le_mul_of_nonneg_right hw hC.le).trans_lt ((div_lt_iff₀ hδ).mp ht)

open Real in
private theorem station_pulse {H : ℝ} (hH : 1 < H) :
    ∃ P W : ℝ → ℝ, ContDiff ℝ ∞ W ∧ (∀ t, HasDerivAt P (W t) t) ∧
      (∀ t, |W t| ≤ 1) ∧ (∀ t ≤ 0, P t = 0 ∧ W t = 0) ∧
      (∀ t ≥ H+1, P t = H ∧ W t = 0) ∧ (∀ t ∈ Icc 1 H, W t = 1) ∧ W = pulse H := by
  let W := fun t => smoothTransition t - smoothTransition (t-H)
  let F := fun t : ℝ => ∫ x in (0 : ℝ)..t, smoothTransition x
  let P := fun t => F t - F (t-H)
  have hw : ContDiff ℝ ∞ smoothTransition := smoothTransition.contDiff
  have hi := fun a b => hw.continuous.intervalIntegrable a b (μ := volume)
  have dF (t : ℝ) : HasDerivAt F (smoothTransition t) t :=
    intervalIntegral.integral_hasDerivAt_right (hi 0 t)
      (hw.continuous.stronglyMeasurableAtFilter _ _) hw.continuous.continuousAt
  have eq (t : ℝ) : P t = ∫ x in t-H..t, smoothTransition x := by
    exact sub_eq_iff_eq_add'.mpr (intervalIntegral.integral_add_adjacent_intervals
      (hi 0 (t-H)) (hi (t-H) t)).symm
  refine ⟨P, W, hw.sub (hw.comp (contDiff_id.sub contDiff_const)), ?_, ?_, ?_, ?_, ?_, rfl⟩
  · intro t
    have h := (dF (t-H)).comp t ((hasDerivAt_id' t).sub_const H)
    rw [mul_one] at h
    exact (dF t).sub h
  · intro t
    unfold W
    exact abs_le.mpr (by constructor <;> linarith [smoothTransition.le_one t,
      smoothTransition.nonneg t, smoothTransition.le_one (t-H), smoothTransition.nonneg (t-H)])
  · intro t ht
    have hz : EqOn smoothTransition (fun _ => 0) (uIcc (t-H) t) := by
      rw [uIcc_of_le (by linarith : t-H ≤ t)]
      exact fun x hx => smoothTransition.zero_of_nonpos (hx.2.trans ht)
    rw [eq, intervalIntegral.integral_congr hz]
    simp [W, smoothTransition.zero_of_nonpos ht,
      smoothTransition.zero_of_nonpos (by linarith : t-H ≤ 0)]
  · intro t ht
    have hz : EqOn smoothTransition (fun _ => 1) (uIcc (t-H) t) := by
      rw [uIcc_of_le (by linarith : t-H ≤ t)]
      exact fun x hx => smoothTransition.one_of_one_le (le_trans (by linarith : 1 ≤ t-H) hx.1)
    rw [eq, intervalIntegral.integral_congr hz, intervalIntegral.integral_const]
    simp [W, smoothTransition.one_of_one_le (by linarith : 1 ≤ t),
      smoothTransition.one_of_one_le (by linarith : 1 ≤ t-H)]
  · intro t ht
    simp [W, smoothTransition.one_of_one_le ht.1, smoothTransition.zero_of_nonpos (sub_nonpos.mpr ht.2)]

theorem station_program {σ R ε δ : ℝ} (hσ : 0 < σ) (hR : 0 < R) (hε : 0 < ε) (hδ : 0 < δ) (L : ℝ) :
    ∃ (V X : ℝ → ℝ) (d Y a b v s u : ℝ),
      ContDiff ℝ ∞ V ∧ HasCompactSupport V ∧ V ≠ 0 ∧ ContDiff ℝ ∞ X ∧ HasCompactSupport X ∧
      (∀ t, HasDerivAt X (V t) t) ∧ 0 < d ∧ L < d ∧ 0 < Y ∧ 0 < a ∧ a+4*Y < b ∧
      b+4*Y < ε*(2*d) ∧ (∀ t ≤ 0, X t = 0 ∧ V t = 0) ∧
      (∀ t ∈ Icc a (a+4*Y), X t = d ∧ V t = 0) ∧ (∀ t ≥ b, X t = 0 ∧ V t = 0) ∧
      1 < v ∧ 0 < s ∧ s < u ∧ L < u-s ∧ u < a ∧ (∀ t ∈ Icc s u, V t = v) ∧
      Planned V X d Y a b v s u ∧
      ∀ x t : ℝ, |flight V X σ R ![t,x,Y,0] 0| < min δ (1/2) := by
  obtain ⟨v, hv⟩ := exists_gt (max 1 (3/ε))
  obtain ⟨hv1, hvε⟩ := max_lt_iff.mp hv
  have hv0 : 0 < v := by linarith
  obtain ⟨Y, hY, hbound⟩ := station_height hσ hR (show 0 < 2*v by positivity)
    (lt_min hδ (by norm_num : (0:ℝ) < 1/2))
  obtain ⟨H, h⟩ := exists_gt (max (L+1) (1+4*Y))
  obtain ⟨hL, hy⟩ := max_lt_iff.mp h
  have hH : 1 < H := by linarith
  obtain ⟨P, W, hw, dp, wlim, hstart, hend, hflat, hW⟩ := station_pulse hH
  let a := H+1
  let c := a+4*Y
  let b := c+a
  have ha : 0 < a := by unfold a; linarith
  have hc : H < c := by unfold c a; linarith
  let V := fun t => v * (W t - W (t-c))
  let X := fun t => v * (P t - P (t-c))
  have dv : ContDiff ℝ ∞ V := contDiff_const.mul (hw.sub (hw.comp (contDiff_id.sub contDiff_const)))
  have dx (t : ℝ) : HasDerivAt X (V t) t := by
    have d := (dp (t-c)).comp t ((hasDerivAt_id' t).sub_const c)
    rw [mul_one] at d
    exact ((dp t).sub d).const_mul v
  have sx : ContDiff ℝ ∞ X := by
    rw [contDiff_infty_iff_deriv]
    exact ⟨fun t => (dx t).differentiableAt, (show deriv X = V from funext fun t => (dx t).deriv) ▸ dv⟩
  have hinit (t : ℝ) (ht : t ≤ 0) : X t = 0 ∧ V t = 0 := by
    obtain ⟨h₁,h₂⟩ := hstart t ht
    obtain ⟨h₃,h₄⟩ := hstart (t-c) (by linarith)
    simp [X,V,h₁,h₂,h₃,h₄]
  have hfin (t : ℝ) (ht : b ≤ t) : X t = 0 ∧ V t = 0 := by
    unfold b a at ht
    obtain ⟨h₁,h₂⟩ := hend t (by linarith)
    obtain ⟨h₃,h₄⟩ := hend (t-c) (by linarith)
    simp [X,V,h₁,h₂,h₃,h₄]
  have hout (t : ℝ) (ht : t ∉ Icc 0 b) : X t = 0 ∧ V t = 0 := by
    by_cases h : t ≤ 0
    · exact hinit t h
    · exact hfin t (le_of_not_ge fun hh => ht ⟨le_of_not_ge h,hh⟩)
  have hp (t : ℝ) (ht : t ∈ Icc 1 H) : V t = v := by
    simp [V, hflat t ht, (hstart (t-c) (sub_nonpos.mpr (ht.2.trans hc.le))).2]
  refine ⟨V, X, v*H, Y, a, b, v, 1, H, dv, HasCompactSupport.intro isCompact_Icc
    (fun t ht => (hout t ht).2), ?_, sx, HasCompactSupport.intro isCompact_Icc
    (fun t ht => (hout t ht).1), dx, mul_pos hv0 (by linarith), ?_, hY, ha, ?_, ?_,
    hinit, ?_, hfin, hv1, one_pos, hH, by linarith, by unfold a; linarith, hp, ?_, ?_⟩
  · intro heq
    exact hv0.ne' ((hp 1 ⟨le_rfl, hH.le⟩).symm.trans (congrFun heq 1))
  · nlinarith
  · change c < c+a
    linarith
  · have he := mul_lt_mul_of_pos_right ((div_lt_iff₀ hε).mp hvε) (show 0 < H by linarith)
    unfold b c a
    linarith
  · intro t ht
    obtain ⟨h₁,h₂⟩ := hend t ht.1
    obtain ⟨h₃,h₄⟩ := hstart (t-c) (sub_nonpos.mpr ht.2)
    simp [X,V,h₁,h₂,h₃,h₄]
  · have hw0 (t : ℝ) : 0 ≤ W t := by
      rw [hW, pulse]
      exact sub_nonneg.mpr (Real.smoothTransition.monotone (by linarith))
    have hxd : Differentiable ℝ X := fun t => (dx t).differentiableAt
    refine ⟨rfl, rfl, rfl, rfl, ?_, ?_, ?_, ?_⟩
    · intro t
      unfold V
      rw [hW]
    · intro t ht
      change v * (W (c+t) - W (c+t-c)) = -v
      rw [(hend (c+t) (by linarith [ht.1])).2, add_sub_cancel_left, hflat t ht]
      ring
    · apply monotoneOn_of_deriv_nonneg (convex_Iic a) hxd.continuous.continuousOn hxd.differentiableOn
      intro t ht
      have ht' : t ≤ a := mem_Iic.mp (interior_subset ht)
      rw [(dx t).deriv]
      unfold V
      rw [(hstart (t-c) (by unfold c; linarith)).2, sub_zero]
      exact mul_nonneg hv0.le (hw0 t)
    · apply antitoneOn_of_deriv_nonpos (convex_Ici c) hxd.continuous.continuousOn hxd.differentiableOn
      intro t ht
      have ht' : c ≤ t := mem_Ici.mp (interior_subset ht)
      rw [(dx t).deriv]
      unfold V
      rw [(hend t (by unfold c a at ht'; linarith)).2]
      exact mul_nonpos_of_nonneg_of_nonpos hv0.le (sub_nonpos.mpr (hw0 _))
  · intro x t
    change |V t * alcShape 1 σ R ((x - X t)^2 + Y^2 + (0:ℝ)^2)| < _
    apply hbound
    · unfold V
      rw [abs_mul, abs_of_pos hv0]
      calc
        _ ≤ v * (|W t| + |W (t-c)|) := mul_le_mul_of_nonneg_left (abs_sub _ _) hv0.le
        _ ≤ 2*v := by nlinarith [wlim t, wlim (t-c)]
    · nlinarith [sq_nonneg (x - X t)]

theorem station_offset {Y : ℝ} (hY : 0 < Y) :
    ∃ F : ℝ → ℝ, ContDiff ℝ ∞ F ∧ (∀ t ≤ 0, F t = 0 ∧ deriv F t = 0) ∧
      (∀ t ≥ 2*Y, F t = Y ∧ deriv F t = 0) ∧
      ∀ t, 0 ≤ F t ∧ F t ≤ Y ∧ 0 ≤ deriv F t ∧ deriv F t ≤ 2/3 := by
  obtain ⟨P, W, hw, dp, wlim, hstart, hend, _, hW⟩ := station_pulse (by norm_num : (1:ℝ) < 3)
  let F := fun t => Y/3 * P (2/Y * t)
  have d (t : ℝ) : HasDerivAt F (2/3 * W (2/Y * t)) t := by
    have h := ((dp (2/Y * t)).comp t ((hasDerivAt_id' t).const_mul (2/Y))).const_mul (Y/3)
    rw [show Y/3 * (W (2/Y * t) * (2/Y * 1)) = 2/3 * W (2/Y * t) by field_simp] at h
    exact h
  have ds : Differentiable ℝ F := fun t => (d t).differentiableAt
  have dv (t : ℝ) : 0 ≤ deriv F t ∧ deriv F t ≤ 2/3 := by
    rw [(d t).deriv]
    have h₁ : 0 ≤ W (2/Y * t) := by
      rw [hW, pulse]
      exact sub_nonneg.mpr (Real.smoothTransition.monotone (by linarith))
    have h₂ := (abs_le.mp (wlim (2/Y * t))).2
    constructor <;> linarith
  have hm := monotone_of_deriv_nonneg ds (fun t => (dv t).1)
  have h₀ (t : ℝ) (ht : t ≤ 0) : F t = 0 ∧ deriv F t = 0 := by
    obtain ⟨h₁,h₂⟩ := hstart (2/Y * t) (mul_nonpos_of_nonneg_of_nonpos (by positivity) ht)
    rw [(d t).deriv]
    simp [F, h₁, h₂]
  have h₁ (t : ℝ) (ht : 2*Y ≤ t) : F t = Y ∧ deriv F t = 0 := by
    have he : 3+1 ≤ 2/Y * t := by rw [div_mul_eq_mul_div, le_div_iff₀ hY]; linarith
    obtain ⟨h₂,h₃⟩ := hend (2/Y * t) he
    rw [(d t).deriv]
    simp [F, h₂, h₃]
  refine ⟨F, contDiff_infty_iff_deriv.mpr ⟨ds, ?_⟩, h₀, h₁, fun t => ⟨?_, ?_, dv t⟩⟩
  · rw [show deriv F = fun t => 2/3 * W (2/Y * t) from funext fun t => (d t).deriv]
    exact contDiff_const.mul (hw.comp (contDiff_const.mul contDiff_id))
  · rcases le_total t 0 with h|h
    · exact (h₀ t h).1.symm.le
    · exact (h₀ 0 le_rfl).1.symm.le.trans (hm h)
  · rcases le_total t (2*Y) with h|h
    · exact (hm h).trans (h₁ (2*Y) le_rfl).1.le
    · exact (h₁ t h).1.le



open Real in
private theorem front_root {σ R v : ℝ} (hσ : 0 < σ) (hR : 0 < R) (hv : 1 < v) :
    ∃ ρ : ℝ, 0 < ρ ∧ v * (1 - alcShape 1 σ R (ρ ^ 2)) = 1 ∧
      ∀ r : ℝ, 0 < r → v * (1 - alcShape 1 σ R (r ^ 2)) = 1 → r = ρ := by
  have hv' : 0 < v - 1 := sub_pos.mpr hv
  have hC := cosh_pos (σ * R)
  let y := cosh (σ * R) / √(v - 1)
  have hy : 0 < y := div_pos hC (sqrt_pos_of_pos hv')
  have hroot (r : ℝ) (hr : 0 < r) :
      v * (1 - alcShape 1 σ R (r ^ 2)) = 1 ↔ sinh (σ * r) = y := by
    simp only [alcShape_eq hσ hR, sqrt_sq hr.le, one_mul]
    rw [← sq_eq_sq₀ (sinh_pos_iff.mpr (mul_pos hσ hr)).le hy.le]
    unfold y
    rw [div_pow, sq_sqrt hv'.le, eq_div_iff hv'.ne']
    have hden : 0 < sinh (σ * r) ^ 2 + cosh (σ * R) ^ 2 := by positivity
    rw [one_sub_div hden.ne', ← mul_div_assoc, div_eq_iff hden.ne']
    constructor <;> intro he <;> linarith
  let ρ := arsinh y / σ
  have hρ : 0 < ρ := div_pos (arsinh_pos_iff.mpr hy) hσ
  have hs : sinh (σ * ρ) = y := by rw [show σ * ρ = arsinh y from mul_div_cancel₀ _ hσ.ne', sinh_arsinh]
  refine ⟨ρ, hρ, (hroot ρ hρ).mpr hs, ?_⟩
  intro r hr he
  exact mul_left_cancel₀ hσ.ne' (sinh_strictMono.injective (((hroot r hr).mp he).trans hs.symm))

open Real in
private theorem front_profile {σ R v : ℝ} (hσ : 0 < σ) (hR : 0 < R) (hv : 0 < v) :
    ContDiff ℝ 1 (fun q : ℝ => v * alcShape 1 σ R (q ^ 2)) ∧
    ∀ q y z : ℝ, v * alcShape 1 σ R (q ^ 2 + y ^ 2 + z ^ 2) ≤ v * alcShape 1 σ R (q ^ 2) := by
  have hC := cosh_pos (σ * R)
  rw [alcShape_eq hσ hR]
  have hsq (q : ℝ) : sinh (σ * √(q ^ 2)) ^ 2 = sinh (σ * q) ^ 2 := by
    rw [sqrt_sq_eq_abs, ← sq_abs (sinh (σ * q)), abs_sinh, abs_mul, abs_of_pos hσ]
  constructor
  · simp_rw [hsq]
    exact contDiff_const.mul (contDiff_const.div
      ((((contDiff_const.mul contDiff_id).sinh).pow 2).add contDiff_const) (by intro q; dsimp; positivity))
  · intro q y z
    apply mul_le_mul_of_nonneg_left _ hv.le
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    apply add_le_add_left
    apply (sq_le_sq₀ (by positivity) (by positivity)).mpr
    apply sinh_le_sinh.mpr
    apply mul_le_mul_of_nonneg_left _ hσ.le
    exact sqrt_le_sqrt (by nlinarith [sq_nonneg y, sq_nonneg z])

private theorem front_monotone {f : ℝ → ℝ} {a d : ℝ} (had : a ≤ d)
    (hac : AbsolutelyContinuousOnInterval f a d)
    (h : ∀ᵐ w ∂volume.restrict (Ioc a d), 0 ≤ deriv f w) : MonotoneOn f (Icc a d) := by
  intro x hx y hy hxy
  have hac' := hac.mono (c := x) (d := y) (by
    rw [uIcc_of_le hxy, uIcc_of_le had]
    exact Icc_subset_Icc hx.1 hy.2)
  rw [← sub_nonneg, ← hac'.integral_deriv_eq_sub, intervalIntegral.integral_of_le hxy]
  exact integral_nonneg_of_ae (ae_restrict_of_ae_restrict_of_subset (Ioc_subset_Ioc hx.1 hy.2) h)

-- An AC integrating factor avoids dividing by the clock rate, even when it vanishes.
open Real in
private theorem front_comparison {T q F : ℝ → ℝ} {a d ρ : ℝ} (had : a ≤ d)
    (hT : AbsolutelyContinuousOnInterval T a d) (hq : AbsolutelyContinuousOnInterval q a d)
    (hF : ContDiff ℝ 1 F) (hstart : q a < ρ)
    (hineq : ∀ᵐ w ∂volume.restrict (Ioc a d), ∃ τ ξ : ℝ, HasDerivAt T τ w ∧
      HasDerivAt q ξ w ∧ 0 ≤ τ ∧ ξ ≤ (F (q w) - F ρ) * τ) : ∀ w ∈ Icc a d, q w < ρ := by
  have hqc : ContinuousOn q (Icc a d) := hq.continuousOn.mono Icc_subset_uIcc
  obtain ⟨K, hK⟩ := hF.locallyLipschitz.locallyLipschitzOn.exists_lipschitzOnWith_of_compact
    ((isCompact_Icc.image_of_continuousOn hqc).insert ρ)
  have hExp : ContDiff ℝ 1 (fun t : ℝ => exp (K * t)) := (contDiff_const.mul contDiff_id).exp
  obtain ⟨L, hL⟩ := hExp.locallyLipschitz.locallyLipschitzOn.exists_lipschitzOnWith_of_compact
    (isCompact_uIcc.image_of_continuousOn hT.continuousOn)
  let H := fun w => exp (K * T w) * (ρ - q w)
  have hH : AbsolutelyContinuousOnInterval H a d :=
    (hL.comp_absolutelyContinuousOnInterval (mapsTo_image T _) hT).mul
      (((LipschitzWith.const ρ).comp_absolutelyContinuousOnInterval hT).sub hq)
  intro w hw
  by_contra! hc
  have hhit : {x | x ∈ Icc a d ∧ ρ ≤ q x}.Nonempty := ⟨w, hw, hc⟩
  obtain ⟨m, ⟨hm, hmq⟩, hmin⟩ := (isCompact_Icc.of_isClosed_subset
    (isClosed_Icc.isClosed_le continuousOn_const hqc) (fun _ hx => hx.1)).exists_isLeast hhit
  have hbefore : ∀ x ∈ Icc a m, q x ≤ ρ := by
    intro x hx
    by_contra! hgt
    obtain ⟨y, hy, hyq⟩ := intermediate_value_Icc hx.1
      (hqc.mono (Icc_subset_Icc le_rfl (hx.2.trans hm.2))) (show ρ ∈ Icc (q a) (q x) from ⟨hstart.le, hgt.le⟩)
    have hmy : m ≤ y := hmin ⟨⟨hy.1, hy.2.trans (hx.2.trans hm.2)⟩, hyq.ge⟩
    exact hgt.ne (by rw [← le_antisymm hy.2 (hx.2.trans hmy), hyq])
  have hd : ∀ᵐ x ∂volume.restrict (Ioc a m), 0 ≤ deriv H x := by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset (Ioc_subset_Ioc le_rfl hm.2) hineq,
      ae_restrict_mem measurableSet_Ioc] with x he hx
    obtain ⟨τ, ξ, hτ, hξ, hτ0, hbound⟩ := he
    have hk := hK.dist_le_mul (q x) (mem_insert_of_mem _ (mem_image_of_mem q
      (show x ∈ Icc a d from ⟨hx.1.le, hx.2.trans hm.2⟩))) ρ (mem_insert _ _)
    rw [Real.dist_eq, Real.dist_eq, abs_sub_comm (q x), abs_of_nonneg (sub_nonneg.mpr
      (hbefore x ⟨hx.1.le, hx.2⟩))] at hk
    have hgap := hbound.trans (mul_le_mul_of_nonneg_right ((le_abs_self _).trans hk) hτ0)
    have hder := ((hτ.const_mul (K : ℝ)).exp).mul (hξ.const_sub ρ)
    change 0 ≤ deriv ((fun x => exp (K * T x)) * (fun x => ρ - q x)) x
    rw [hder.deriv]
    nlinarith only [mul_nonneg (exp_pos (K * T x)).le (sub_nonneg.mpr hgap)]
  have hac := hH.mono (c := a) (d := m) (by
    rw [uIcc_of_le hm.1, uIcc_of_le had]
    exact Icc_subset_Icc le_rfl hm.2)
  have hmono := front_monotone hm.1 hac hd (left_mem_Icc.mpr hm.1) (right_mem_Icc.mpr hm.1) hm.1
  have ha : 0 < H a := mul_pos (exp_pos _) (sub_pos.mpr hstart)
  exact (not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos (exp_pos _).le (sub_nonpos.mpr hmq))) (ha.trans_le hmono)

private theorem front_cone {b : Shift} {p z : E} (hg : g b p z z ≤ 0)
    (hf : g b p z (normal b p) ≤ 0) : 0 ≤ z 0 ∧ z 1 - b p 0 * z 0 ≤ z 0 := by
  have ht : 0 ≤ z 0 := by simpa [g, normal, pt] using hf
  refine ⟨ht, le_of_sq_le_sq ?_ ht⟩
  unfold g at hg
  nlinarith only [hg, sq_nonneg (z 2 - b p 1 * z 0), sq_nonneg (z 3)]

theorem front_barrier {V X : ℝ → ℝ} {σ R v s u : ℝ} (hσ : 0 < σ) (hR : 0 < R)
    (hx : ∀ t, HasDerivAt X (V t) t) (hv : 1 < v) (_hsu : s < u)
    (hV : ∀ t ∈ Icc s u, V t = v) : FrontBarrier V X σ R v s u := by
  obtain ⟨ρ, hρ, he, hu⟩ := front_root hσ hR hv
  have hroot : v * alcShape 1 σ R (ρ ^ 2) = v - 1 := by linarith
  have exclude (c : ℝ → E) (a d : ℝ) (hc : CausalAC (flight V X σ R) c a d)
      (hs : s ≤ c a 0) (hu' : c d 0 ≤ u) (hstart : c a 1 - X (c a 0) < ρ) :
      ∀ w ∈ Icc a d, c w 1 - X (c w 0) < ρ := by
    obtain ⟨had, hac, hd⟩ := hc
    let T := fun x => c x 0
    let q := fun x => c x 1 - X (T x)
    have hcoord (i : Fin 4) : AbsolutelyContinuousOnInterval (fun x => c x i) a d :=
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i).lipschitzWith.comp_absolutelyContinuousOnInterval hac
    have hT : AbsolutelyContinuousOnInterval T a d := hcoord 0
    have hmono : MonotoneOn T (Icc a d) := by
      apply front_monotone had hT
      filter_upwards [hd] with x he'
      obtain ⟨z, hz, hg, hf⟩ := he'
      exact (hasDerivAt_pi.mp hz 0).deriv.symm ▸ (front_cone hg hf).1
    have hmap : MapsTo T (Icc a d) (Icc s u) := by
      intro x hxx
      exact ⟨hs.trans (hmono (left_mem_Icc.mpr had) hxx hxx.1),
        (hmono hxx (right_mem_Icc.mpr had) hxx.2).trans hu'⟩
    have hLip : LipschitzOnWith ‖v‖₊ X (Icc s u) := by
      apply (convex_Icc s u).lipschitzOnWith_of_nnnorm_hasDerivWithin_le (f' := V)
      · exact fun t _ => (hx t).hasDerivWithinAt
      · intro t ht
        rw [hV t ht]
    have hq : AbsolutelyContinuousOnInterval q a d :=
      (hcoord 1).sub (hLip.comp_absolutelyContinuousOnInterval (by rwa [uIcc_of_le had]) hT)
    obtain ⟨hreg, hoff⟩ := front_profile hσ hR (zero_lt_one.trans hv)
    refine front_comparison had hT hq hreg hstart ?_
    filter_upwards [hd, ae_restrict_mem measurableSet_Ioc] with x he' hxx
    obtain ⟨z, hz, hg, hf⟩ := he'
    obtain ⟨ht, hb⟩ := front_cone hg hf
    have hplateau := hV (T x) (hmap (Ioc_subset_Icc_self hxx))
    have hxt := hx (T x)
    rw [hplateau] at hxt
    have htx : HasDerivAt T (z 0) x := hasDerivAt_pi.mp hz 0
    refine ⟨z 0, z 1 - v * z 0, htx, (hasDerivAt_pi.mp hz 1).sub (hxt.comp x htx), ht, ?_⟩
    change z 1 - V (T x) * alcShape 1 σ R (q x ^ 2 + c x 2 ^ 2 + c x 3 ^ 2) * z 0 ≤ z 0 at hb
    rw [hplateau] at hb
    rw [hroot]
    nlinarith only [hb, mul_le_mul_of_nonneg_right (hoff (q x) (c x 2) (c x 3)) ht]
  refine ⟨ρ, hρ, he, hu, ?_, ?_, exclude⟩
  · dsimp only
    intro t ht
    have htV := hV t ht
    refine ⟨hasDerivAt_pi.mpr ?_, ?_⟩
    · intro i
      fin_cases i
      · exact hasDerivAt_id' t
      · exact (htV ▸ hx t).add_const ρ
      · exact hasDerivAt_const t 0
      · exact hasDerivAt_const t 0
    · simp [flight, g, pt, normal, htV, hroot]
  · intro t ht p hp hfront hlink
    obtain ⟨c,a,d,hc,hstart,hend⟩ := hlink
    have hx0 := exclude c a d hc (by rw [hstart]; exact ht.1) (by rw [hend]; exact hp.2)
      (by rw [hstart]; simpa [cabin] using hρ) d (right_mem_Icc.mpr hc.1)
    rw [hend] at hx0
    exact hfront.not_gt hx0


private theorem exterior_speed {b : Shift} {Y η : ℝ} {p q : E}
    (hbound : ∀ x : E, Y^2 ≤ x 2 ^ 2 + x 3 ^ 2 → |b x 0| ≤ η)
    (hl : ExteriorLink b Y p q) : |q 1 - p 1| ≤ (1+η)*(q 0 - p 0) := by
  obtain ⟨c, a, d, ⟨had,hac,hv⟩, rfl,rfl,he⟩ := hl
  have hcoord (i : Fin 4) : AbsolutelyContinuousOnInterval (fun x => c x i) a d :=
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i).lipschitzWith.comp_absolutelyContinuousOnInterval hac
  rw [← (hcoord 1).integral_deriv_eq_sub, ← (hcoord 0).integral_deriv_eq_sub,
    ← intervalIntegral.integral_const_mul]
  refine (intervalIntegral.abs_integral_le_integral_abs had).trans
    (intervalIntegral.integral_mono_ae_restrict had (hcoord 1).intervalIntegrable_deriv.abs
      ((hcoord 0).intervalIntegrable_deriv.const_mul (1+η)) ?_)
  rw [restrict_Ioc_eq_restrict_Icc] at hv
  filter_upwards [hv, ae_restrict_mem measurableSet_Icc] with t ht hmem
  obtain ⟨z,hz,hg,hf⟩ := ht
  rw [(hasDerivAt_pi.mp hz 1).deriv, (hasDerivAt_pi.mp hz 0).deriv]
  have hz0 := (front_cone hg hf).1
  have hcone : |z 1 - b (c t) 0 * z 0| ≤ z 0 := by
    apply abs_le_of_sq_le_sq _ hz0
    unfold g at hg
    nlinarith only [hg, sq_nonneg (z 2 - b (c t) 1 * z 0), sq_nonneg (z 3)]
  calc
    |z 1| ≤ |z 1 - b (c t) 0 * z 0| + |b (c t) 0 * z 0| := by
      simpa using abs_sub_le (z 1) (b (c t) 0 * z 0) 0
    _ ≤ z 0 + η * z 0 := by
      rw [abs_mul, abs_of_nonneg hz0]
      exact add_le_add hcone (mul_le_mul_of_nonneg_right (hbound _ (he t hmem)) hz0)
    _ = (1+η)*z 0 := by ring

open Real in
theorem ground_comparison {V X : ℝ → ℝ} {σ R d Y δ : ℝ} (hσ : 0 < σ) (hR : 0 < R)
    (hd : 0 < d) (hδ : 0 < δ) (hclock : GroundClocks (flight V X σ R) Y δ) :
    GroundComparison (flight V X σ R) d Y δ := by
  let η := min δ (1/2)
  have hbound (p : E) (hy : Y^2 ≤ p 2 ^ 2 + p 3 ^ 2) : |flight V X σ R p 0| ≤ η := by
    refine le_trans ?_ (((hclock (X (p 0))).1 (p 0)).1.le)
    have hC := cosh_pos (σ * R)
    change |V (p 0) * alcShape 1 σ R ((p 1 - X (p 0))^2 + p 2^2 + p 3^2)| ≤
      |V (p 0) * alcShape 1 σ R ((X (p 0) - X (p 0))^2 + Y^2 + 0^2)|
    simp only [sub_self, zero_pow (by decide : 2 ≠ 0), zero_add, add_zero, abs_mul, alcShape_eq hσ hR]
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    rw [abs_of_nonneg (by positivity), abs_of_nonneg (by positivity)]
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    apply add_le_add_left
    apply (sq_le_sq₀ (by positivity) (by positivity)).mpr
    apply sinh_le_sinh.mpr
    apply mul_le_mul_of_nonneg_left _ hσ.le
    exact sqrt_le_sqrt (by linarith [sq_nonneg (p 1 - X (p 0))])
  dsimp only [GroundComparison]
  intro T U W hout hback
  have h1 : d ≤ (1+η)*(U-T) := by
    simpa [ground, abs_of_pos hd] using exterior_speed hbound hout
  have h2 : d ≤ (1+η)*(W-U) := by
    simpa [ground, abs_of_pos hd] using exterior_speed hbound hback
  have hη : 0 < 1+η := by unfold η; positivity
  have htotal : 2*d/(1+η) ≤ W-T := (div_le_iff₀ hη).mpr (by linarith)
  have hTW : T < W := sub_pos.mp (lt_of_lt_of_le (by positivity) htotal)
  refine le_trans ?_ (((hclock 0).2 T W hTW).2.1)
  rw [mul_div_right_comm]
  exact mul_le_mul_of_nonneg_right htotal (by linarith [min_le_right δ (1/2)])

private theorem graph_deriv {x y : ℝ → ℝ} {u v t : ℝ} (hx : HasDerivAt x u t)
    (hy : HasDerivAt y v t) :
    HasDerivAt (fun r => ground (x r) (y r) r) ![1,u,v,0] t := by
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i
  · exact hasDerivAt_id' t
  · exact hx
  · exact hy
  · exact hasDerivAt_const t (0 : ℝ)

private theorem graph_smooth {x y : ℝ → ℝ} {n : ℕ∞ω} (hx : ContDiff ℝ n x) (hy : ContDiff ℝ n y) :
    ContDiff ℝ n (fun r => ground (x r) (y r) r) := by
  apply contDiff_pi.mpr
  intro i
  fin_cases i
  · exact contDiff_id
  · exact hx
  · exact hy
  · exact contDiff_const (c := (0 : ℝ))

private theorem static_deriv (x Y t : ℝ) : HasDerivAt (ground x Y) ![1,0,0,0] t :=
  graph_deriv (hasDerivAt_const t x) (hasDerivAt_const t Y)

private theorem future_pair (b : Shift) (p v : E) : g b p v (normal b p) = -v 0 := by
  simp [g, normal, pt]

private theorem fixed_clocks {b : Shift} {Y δ : ℝ} (hb : ContDiff ℝ ∞ b)
    (h1 : ∀ p, b p 1 = 0) (hbound : ∀ x t, |b (ground x Y t) 0| < min δ (1/2)) :
    GroundClocks b Y δ := by
  intro x
  have hs : ContDiff ℝ 1 (ground x Y) := graph_smooth (contDiff_const (c := x)) (contDiff_const (c := Y))
  let z := fun t => b (ground x Y t) 0
  have hg (t : ℝ) : g b (ground x Y t) (deriv (ground x Y) t) (deriv (ground x Y) t) =
      -1 + (z t)^2 := by
    rw [(static_deriv x Y t).deriv]
    simp [g, h1, z, sq]
  have hz (t : ℝ) : |z t| < 1/2 := (hbound x t).trans_le (min_le_right _ _)
  have hpoint (t : ℝ) : g b (ground x Y t) (deriv (ground x Y) t) (deriv (ground x Y) t) < 0 ∧
      g b (ground x Y t) (deriv (ground x Y) t) (normal b (ground x Y t)) < 0 := by
    rw [hg, future_pair, (static_deriv x Y t).deriv]
    refine ⟨?_, by norm_num⟩
    nlinarith [hz t, sq_abs (z t), abs_nonneg (z t)]
  refine ⟨fun t => ⟨hbound x t, hpoint t⟩, ?_⟩
  intro a d had
  refine ⟨⟨had, hs.contDiffOn.absolutelyContinuousOnInterval, ?_⟩, ?_⟩
  · exact Eventually.of_forall (fun t => ⟨_, (hs.differentiable one_ne_zero t).hasDerivAt, hpoint t⟩)
  have hr (t : ℝ) : rate b (ground x Y) t = Real.sqrt (1 - (z t)^2) := by
    rw [rate, hg, neg_add, neg_neg, sub_eq_add_neg]
  have hc : Continuous (rate b (ground x Y)) := by
    rw [show rate b (ground x Y) = _ from funext hr]
    have cz : Continuous z := (continuous_apply 0).comp (hb.continuous.comp hs.continuous)
    exact (continuous_const.sub (cz.pow 2)).sqrt
  have hlow (t : ℝ) : 1 - min δ (1/2) ≤ rate b (ground x Y) t := by
    rw [hr]
    refine (sub_le_sub_left (hbound x t).le 1).trans (Real.le_sqrt_of_sq_le ?_)
    change (1 - |z t|)^2 ≤ 1 - (z t)^2
    nlinarith [sq_abs (z t), mul_nonneg (abs_nonneg (z t)) (sub_nonneg.mpr (hz t).le)]
  have hhigh (t : ℝ) : rate b (ground x Y) t ≤ 1 := by
    rw [hr, Real.sqrt_le_iff]
    exact ⟨zero_le_one, by nlinarith [sq_nonneg (z t)]⟩
  have hi := hc.intervalIntegrable a d (μ := volume)
  have low := intervalIntegral.integral_mono_on had.le intervalIntegrable_const hi (fun t _ => hlow t)
  have high := intervalIntegral.integral_mono_on had.le hi intervalIntegrable_const (fun t _ => hhigh t)
  simp only [intervalIntegral.integral_const, smul_eq_mul, mul_one] at low high
  exact ⟨low, high⟩

private theorem exterior_trips {b : Shift} {d Y δ : ℝ} (hd : 0 < d) (hclock : GroundClocks b Y δ)
    (h1 : ∀ p, b p 1 = 0) : ExteriorTrips b d Y := by
  have leg {x : ℝ → ℝ} {a e v : ℝ} {p q : E} (hstart : ground (x a) Y a = p)
      (hstop : ground (x e) Y e = q) (hae : a < e) (hx : ContDiff ℝ 1 x)
      (hdx : ∀ t, HasDerivAt x v t) (hv : |v| ≤ 1/2) : ExteriorLink b Y p q := by
    let c := fun t => ground (x t) Y t
    have hc : ContDiff ℝ 1 c := graph_smooth hx (contDiff_const (c := Y))
    refine ⟨c,a,e,⟨hae.le,hc.contDiffOn.absolutelyContinuousOnInterval,?_⟩,hstart,hstop,?_⟩
    · apply Eventually.of_forall
      intro t
      have hbound : |b (c t) 0| ≤ 1/2 := (((hclock (x t)).1 t).1).le.trans (min_le_right _ _)
      have hz : |v - b (c t) 0| ≤ 1 := (abs_sub _ _).trans (by linarith)
      refine ⟨_, graph_deriv (hdx t) (hasDerivAt_const t Y), ?_, ?_⟩
      · simp [g, h1]
        nlinarith only [sq_abs (v - b (c t) 0), hz, abs_nonneg (v - b (c t) 0)]
      · rw [future_pair]
        norm_num
    · intro t _
      simp [c, ground]
  intro T
  constructor
  · refine leg (x := fun t => (t-T)/2) (a := T) (e := T+2*d) (v := 1/2) ?_ ?_ (by linarith)
      (by fun_prop) (fun t => ((hasDerivAt_id' t).sub_const T).div_const 2) (by norm_num)
    · simp
    · rw [show (T+2*d-T)/2 = d by ring]
  · refine leg (x := fun t => (T+4*d-t)/2) (a := T+2*d) (e := T+4*d) (v := -1/2) ?_ ?_ (by linarith)
      (by fun_prop) (fun t => ((hasDerivAt_id' t).const_sub (T+4*d)).div_const 2) (by norm_num)
    · rw [show (T+4*d-(T+2*d))/2 = d by ring]
    · simp

private theorem flat_link {b : Shift} {p q : E} (hflat : ∀ x : E, x 0 ≤ 0 → b x = 0)
    (hl : Link b p q) (hq : q 0 ≤ 0) : |q 1 - p 1| ≤ q 0 - p 0 := by
  obtain ⟨c, a, d, ⟨had,hac,hv⟩, rfl,rfl⟩ := hl
  have hcoord (i : Fin 4) : AbsolutelyContinuousOnInterval (fun x => c x i) a d :=
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i).lipschitzWith.comp_absolutelyContinuousOnInterval hac
  have hmono : MonotoneOn (fun x => c x 0) (Icc a d) := by
    apply front_monotone had (hcoord 0)
    filter_upwards [hv] with t ht
    obtain ⟨z,hz,hg,hf⟩ := ht
    rw [(hasDerivAt_pi.mp hz 0).deriv]
    exact (front_cone hg hf).1
  have hspeed : ∀ᵐ t ∂volume.restrict (Ioc a d), ∃ z : E, HasDerivAt c z t ∧ |z 1| ≤ z 0 := by
    filter_upwards [hv, ae_restrict_mem measurableSet_Ioc] with t ht hmem
    obtain ⟨z,hz,hg,hf⟩ := ht
    refine ⟨z, hz, abs_le_of_sq_le_sq ?_ (front_cone hg hf).1⟩
    have h0 := hflat (c t) ((hmono (Ioc_subset_Icc_self hmem) (right_mem_Icc.mpr had) hmem.2).trans hq)
    simp only [g, h0, Pi.zero_apply, zero_mul, sub_zero] at hg
    nlinarith only [hg, sq_nonneg (z 2), sq_nonneg (z 3)]
  have hphase (f : ℝ → ℝ) (hf : AbsolutelyContinuousOnInterval f a d)
      (hd : ∀ᵐ t ∂volume.restrict (Ioc a d), 0 ≤ deriv f t) : f a ≤ f d :=
    front_monotone had hf hd (left_mem_Icc.mpr had) (right_mem_Icc.mpr had) had
  have hp := hphase _ ((hcoord 0).add (hcoord 1)) (by
    filter_upwards [hspeed] with t ht
    obtain ⟨z,hd,hz⟩ := ht
    rw [((hasDerivAt_pi.mp hd 0).add (hasDerivAt_pi.mp hd 1)).deriv]
    linarith [(abs_le.mp hz).1])
  have hm := hphase _ ((hcoord 0).sub (hcoord 1)) (by
    filter_upwards [hspeed] with t ht
    obtain ⟨z,hd,hz⟩ := ht
    rw [((hasDerivAt_pi.mp hd 0).sub (hasDerivAt_pi.mp hd 1)).deriv]
    linarith [(abs_le.mp hz).2])
  simp only [Pi.add_apply, Pi.sub_apply] at hp hm
  exact abs_le.mpr ⟨by linarith, by linarith⟩

private theorem flat_light {b : Shift} {x : ℝ → ℝ} {v Y a d : ℝ} {p q : E}
    (hflat : ∀ z : E, z 0 ≤ 0 → b z = 0) (hd : d ≤ 0)
    (ha : ground (x a) Y a = p) (hq : ground (x d) Y d = q) (had : a < d)
    (hx : ContDiff ℝ 1 x) (hdx : ∀ t, HasDerivAt x v t) (hv : v^2 = 1) :
    LightLeg b (fun t => ground (x t) Y t) a d p q := by
  let c := fun t => ground (x t) Y t
  have hc : ContDiff ℝ 1 c := graph_smooth hx (contDiff_const (c := Y))
  have h (t : ℝ) (ht : t ∈ Icc a d) : HasDerivAt c (deriv c t) t ∧
      g b (c t) (deriv c t) (deriv c t) = 0 ∧ g b (c t) (deriv c t) (normal b (c t)) < 0 := by
    have hd' : HasDerivAt c ![1,v,0,0] t := graph_deriv (hdx t) (hasDerivAt_const t Y)
    have h0 : b (c t) = 0 := hflat _ (ht.2.trans hd)
    rw [hd'.deriv, future_pair]
    refine ⟨hd', ?_, by norm_num⟩
    simp [g, h0, ← sq, hv]
  refine ⟨ha, hq, had, ⟨had.le, hc.contDiffOn.absolutelyContinuousOnInterval, ?_⟩, h⟩
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
  obtain ⟨hder,hg,hf⟩ := h t (Ioc_subset_Icc_self ht)
  exact ⟨_,hder,hg.le,hf.le⟩

private theorem initial_radar {b : Shift} {d Y : ℝ} (hflat : ∀ z : E, z 0 ≤ 0 → b z = 0)
    (hd : 0 < d) : InitialRadar b d Y := by
  intro T hT
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine flat_light (v := 1) hflat (by linarith) ?_ ?_ (by linarith)
      (contDiff_id.sub contDiff_const) (fun t => (hasDerivAt_id' t).sub_const _) (by norm_num)
    · rw [sub_self]
    · rw [show T-d-(T-2*d) = d by ring]
  · refine flat_light (v := -1) hflat hT ?_ ?_ (by linarith)
      (contDiff_const.sub contDiff_id) (fun t => (hasDerivAt_id' t).const_sub _) (by norm_num)
    · rw [sub_sub_cancel]
    · rw [sub_self]
  · have heq : EqOn (rate b (ground 0 Y)) (fun _ => 1) (uIcc (T-2*d) T) := by
      rw [uIcc_of_le (by linarith : T-2*d ≤ T)]
      intro t ht
      have h0 : b (ground 0 Y t) = 0 := hflat _ (ht.2.trans hT)
      rw [rate, (static_deriv 0 Y t).deriv]
      simp [g, h0]
    rw [elapsed, intervalIntegral.integral_congr heq, intervalIntegral.integral_const, smul_eq_mul]
    ring
  · intro U W hout hback
    by_contra! h
    have h₂ := flat_link hflat hback (show W ≤ 0 by linarith)
    change |0 - d| ≤ W - U at h₂
    rw [zero_sub, abs_neg, abs_of_pos hd] at h₂
    have h₁ := flat_link hflat hout (show U ≤ 0 by linarith)
    change |d - 0| ≤ U - (T-2*d) at h₁
    rw [sub_zero, abs_of_pos hd] at h₁
    linarith

private theorem lateral_track {Y a f : ℝ} (hY : 0 < Y) (ha : 0 < a) (hf : a+4*Y < f) :
    ∃ y : ℝ → ℝ, ContDiff ℝ ∞ y ∧
      (∀ t, y t ∈ Icc 0 Y ∧ |deriv y t| ≤ 2/3) ∧
      (∀ t ≤ -2*Y, y t = Y ∧ deriv y t = 0) ∧
      (∀ t : ℝ, t ∈ Icc 0 a ∨ t ∈ Icc (a+4*Y) f → y t = 0 ∧ deriv y t = 0) ∧
      (y (a+2*Y) = Y ∧ deriv y (a+2*Y) = 0) ∧
      (∀ t ≥ f+2*Y, y t = Y ∧ deriv y t = 0) := by
  obtain ⟨F,hF,h0,h2,hb⟩ := station_offset hY
  let y := fun t => F (-t) + F (t-a) - F (t-(a+2*Y)) + F (t-f)
  have hy : ContDiff ℝ ∞ y := by unfold y; fun_prop
  have dF (t : ℝ) : HasDerivAt F (deriv F t) t := (hF.differentiable (by simp) t).hasDerivAt
  have hder (t : ℝ) : deriv y t =
      -deriv F (-t) + deriv F (t-a) - deriv F (t-(a+2*Y)) + deriv F (t-f) := by
    have sub (r : ℝ) : HasDerivAt (fun x => F (x-r)) (deriv F (t-r)) t := by
      simpa only [mul_one, Function.comp_def] using (dF (t-r)).comp t ((hasDerivAt_id' t).sub_const r)
    have neg : HasDerivAt (fun x => F (-x)) (-deriv F (-t)) t := by
      simpa only [mul_neg_one, Function.comp_def] using (dF (-t)).comp t (hasDerivAt_id' t).neg
    exact (((neg.add (sub a)).sub (sub (a+2*Y))).add (sub f)).deriv
  have first (t : ℝ) (ht : t ≤ a) : y t = F (-t) ∧ deriv y t = -deriv F (-t) := by
    rw [hder]
    obtain ⟨h1,d1⟩ := h0 (t-a) (by linarith)
    obtain ⟨h3,d3⟩ := h0 (t-(a+2*Y)) (by linarith)
    obtain ⟨h4,d4⟩ := h0 (t-f) (by linarith)
    simp [y,h1,h3,h4,d1,d3,d4]
  have up (t : ℝ) (ht : a ≤ t) (ht' : t ≤ a+2*Y) :
      y t = F (t-a) ∧ deriv y t = deriv F (t-a) := by
    rw [hder]
    obtain ⟨h1,d1⟩ := h0 (-t) (by linarith)
    obtain ⟨h3,d3⟩ := h0 (t-(a+2*Y)) (by linarith)
    obtain ⟨h4,d4⟩ := h0 (t-f) (by linarith)
    simp [y,h1,h3,h4,d1,d3,d4]
  have down (t : ℝ) (ht : a+2*Y ≤ t) (ht' : t ≤ a+4*Y) :
      y t = Y - F (t-(a+2*Y)) ∧ deriv y t = -deriv F (t-(a+2*Y)) := by
    rw [hder]
    obtain ⟨h1,d1⟩ := h0 (-t) (by linarith)
    obtain ⟨h2',d2⟩ := h2 (t-a) (by linarith)
    obtain ⟨h4,d4⟩ := h0 (t-f) (by linarith)
    simp [y,h1,h2',h4,d1,d2,d4]
  have last (t : ℝ) (ht : a+4*Y ≤ t) : y t = F (t-f) ∧ deriv y t = deriv F (t-f) := by
    rw [hder]
    obtain ⟨h1,d1⟩ := h0 (-t) (by linarith)
    obtain ⟨h2',d2⟩ := h2 (t-a) (by linarith)
    obtain ⟨h3,d3⟩ := h2 (t-(a+2*Y)) (by linarith)
    simp [y,h1,h2',h3,d1,d2,d3]
  refine ⟨y,hy,?_,?_,?_,?_,?_⟩
  · have hvel (t : ℝ) : F t ∈ Icc 0 Y ∧ |deriv F t| ≤ 2/3 := by
      obtain ⟨h1,h2',h3,h4⟩ := hb t
      exact ⟨⟨h1,h2'⟩, by rwa [abs_of_nonneg h3]⟩
    intro t
    rcases le_total t a with ht|ht
    · rw [(first t ht).1, (first t ht).2, abs_neg]
      exact hvel _
    rcases le_total t (a+2*Y) with ht'|ht'
    · rw [(up t ht ht').1, (up t ht ht').2]
      exact hvel _
    rcases le_total t (a+4*Y) with ht''|ht''
    · rw [(down t ht' ht'').1, (down t ht' ht'').2, abs_neg]
      obtain ⟨⟨h1,h2'⟩,h3⟩ := hvel (t-(a+2*Y))
      exact ⟨⟨sub_nonneg.mpr h2', sub_le_self _ h1⟩,h3⟩
    rw [(last t ht'').1, (last t ht'').2]
    exact hvel _
  · intro t ht
    obtain ⟨h1,d1⟩ := first t (by linarith)
    obtain ⟨h2',d2⟩ := h2 (-t) (by linarith)
    simp [h1,d1,h2',d2]
  · intro t ht
    rcases ht with ht|ht
    · obtain ⟨h1,d1⟩ := first t ht.2
      obtain ⟨h2',d2⟩ := h0 (-t) (neg_nonpos.mpr ht.1)
      simp [h1,d1,h2',d2]
    · rw [(last t ht.1).1, (last t ht.1).2]
      exact h0 _ (sub_nonpos.mpr ht.2)
  · obtain ⟨h1,d1⟩ := up (a+2*Y) (by linarith) le_rfl
    rw [h1,d1]
    exact h2 _ (by linarith)
  · intro t ht
    obtain ⟨h1,d1⟩ := last t (by linarith)
    rw [h1,d1]
    exact h2 _ (by linarith)

private theorem voyage {V X : ℝ → ℝ} {σ R d Y a f : ℝ}
    (hσ : 0 < σ) (hR : 0 < R) (hX : ContDiff ℝ ∞ X) (hx : ∀ t, HasDerivAt X (V t) t)
    (hY : 0 < Y) (ha : 0 < a) (hf : a+4*Y < f)
    (hinit : ∀ t ≤ 0, X t = 0 ∧ V t = 0)
    (hstop : ∀ t ∈ Icc a (a+4*Y), X t = d ∧ V t = 0)
    (hend : ∀ t ≥ f, X t = 0 ∧ V t = 0) :
    Voyage (flight V X σ R) X d Y a f := by
  let b := flight V X σ R
  have hz : alcShape 1 σ R 0 = 1 := by
    rw [alcShape_eq hσ hR]
    simp [ne_of_gt (Real.cosh_pos (σ*R))]
  have hship (t : ℝ) : HasDerivAt (cabin X) (normal b (cabin X t)) t := by
    have hv : normal b (cabin X t) = ![1,V t,0,0] := by
      simp [b, normal, flight, pt, cabin, hz]
    rw [hv]
    exact graph_deriv (hx t) (hasDerivAt_const t 0)
  obtain ⟨y,hy,hbound,hbefore,hmiddle,hvisit,hafter⟩ := lateral_track hY ha hf
  let c := fun t => ground (X t) (y t) t
  have hc : ContDiff ℝ ∞ c := graph_smooth hX hy
  have dc (t : ℝ) : HasDerivAt c ![1,V t,deriv y t,0] t :=
    graph_deriv (hx t) (hy.differentiable (by simp) t).hasDerivAt
  have hshift (t : ℝ) : b (c t) 0 = V t := by
    have halt : V t = 0 ∨ y t = 0 := by
      rcases le_total t 0 with ht|ht
      · exact Or.inl (hinit _ ht).2
      rcases le_total t a with ht'|ht'
      · exact Or.inr (hmiddle _ (Or.inl ⟨ht,ht'⟩)).1
      rcases le_total t (a+4*Y) with ht''|ht''
      · exact Or.inl (hstop _ ⟨ht',ht''⟩).2
      rcases le_total t f with ht'''|ht'''
      · exact Or.inr (hmiddle _ (Or.inr ⟨ht'',ht'''⟩)).1
      exact Or.inl (hend _ ht''').2
    rcases halt with h|h <;> simp [b,flight,c,ground,h,hz]
  have hmetric (t : ℝ) : g b (c t) (deriv c t) (deriv c t) = -1 + (deriv y t)^2 := by
    have h1 : b (c t) 1 = 0 := rfl
    rw [(dc t).deriv]
    simp [g,hshift,h1,sq]
  have htime (t : ℝ) : g b (c t) (deriv c t) (deriv c t) < 0 ∧
      g b (c t) (deriv c t) (normal b (c t)) < 0 := by
    rw [hmetric, future_pair, (dc t).deriv]
    refine ⟨?_, by norm_num⟩
    have h := (hbound t).2
    nlinarith [sq_abs (deriv y t), abs_nonneg (deriv y t)]
  have rest (t x : ℝ) (hxv : X t = x ∧ V t = 0) (hyv : y t = Y ∧ deriv y t = 0) :
      Meets c (ground x Y) t := by
    rw [Meets, (dc t).deriv, (static_deriv x Y t).deriv, hxv.2, hyv.2]
    simp [c, hxv.1, hyv.1]
  refine ⟨?_, y,hy,hc,?_,?_,?_,?_,?_,?_⟩
  · intro t
    refine ⟨hship t, ?_⟩
    rw [(hship t).deriv, future_pair]
    rfl
  · intro t
    refine ⟨(hbound t).1, (hbound t).2, ?_, hmetric t, htime t⟩
    rw [(hx t).deriv]
    exact dc t
  · intro l r hlr
    have hc1 : ContDiff ℝ 1 c := hc.of_le (by simp)
    refine ⟨hlr, hc1.contDiffOn.absolutelyContinuousOnInterval, ?_⟩
    exact Eventually.of_forall fun t => ⟨_, (hc1.differentiable one_ne_zero t).hasDerivAt, htime t⟩
  · exact fun t ht => rest t 0 (hinit t (by linarith)) (hbefore t ht)
  · intro t ht
    obtain ⟨hz',hd'⟩ := hmiddle t ht
    have hder : HasDerivAt (cabin X) ![1,V t,0,0] t := graph_deriv (hx t) (hasDerivAt_const t 0)
    rw [Meets, (dc t).deriv, hder.deriv, hd']
    simp [hz', cabin, ground]
  · exact rest _ d (hstop _ ⟨by linarith, by linarith⟩) hvisit
  · exact fun t ht => rest t 0 (hend t (by linarith)) (hafter t ht)

theorem operational_mission : OperationalMission := by
  intro σ R ε δ hσ hR hε hδ L
  obtain ⟨V,X,d,Y,a,f,v,s,u,hV,hVc,hVne,hX,hXc,hx,hd,hL,hY,ha,hf,hfast,
    hinit,hstop,hend,hv,hs,hsu,hdur,hu,hplateau,hplan,hbound⟩ := station_program hσ hR (show 0 < ε/3 by positivity) hδ L
  let b := flight V X σ R
  have hb : ContDiff ℝ ∞ b := flight_smooth hV hX hσ hR
  have hflat (p : E) (hp : p 0 ≤ 0 ∨ p 0 ∈ Icc a (a+4*Y) ∨ f ≤ p 0) : b p = 0 := by
    have hz : V (p 0) = 0 := by
      rcases hp with h | h | h
      · exact (hinit _ h).2
      · exact (hstop _ h).2
      · exact (hend _ h).2
    ext i
    fin_cases i <;> simp [b, flight, hz]
  have hclock : GroundClocks b Y δ := fixed_clocks hb (fun _ => rfl) hbound
  have hrad : InitialRadar b d Y := initial_radar (fun p hp => hflat p (Or.inl hp)) hd
  have htrip := voyage hσ hR hX hx hY ha hf hinit hstop hend
  have hsmall : f+4*Y < ε*(2*d) := by linarith [mul_pos hε hd]
  have htime := (hclock 0).2 (-2*Y) (f+2*Y) (by linarith)
  have hquick : elapsed b (ground 0 Y) (-2*Y) (f+2*Y) < ε/3*(2*d) :=
    htime.2.2.trans_lt (by linarith)
  refine ⟨V,X,d,Y,a,f,v,s,u,hV,hVc,hVne,hX,hXc,hx,hd,hL,hY,ha,hf,hsmall,hinit,hstop,hend,
    hv,hs,hsu,hdur,hu,hplateau,hplan,hb,hflat,hclock,ground_comparison hσ hR hd hδ hclock,
    exterior_trips hd hclock (fun _ => rfl), hrad,htrip, ?_, ?_, ?_, front_barrier hσ hR hx hv hsu hplateau⟩
  · exact (mul_pos (by linarith) (by linarith [min_le_right δ (1/2)])).trans_le htime.2.1
  · rw [(hrad (-2*Y) (by linarith)).2.2.1]
    exact htime.2.2.trans_lt (by linarith)
  · apply hquick.trans_le
    rw [show ε/3*(2*d) = ε*(2*d/3) by ring]
    apply mul_le_mul_of_nonneg_left _ hε.le
    rw [le_div_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left (min_le_right δ (1/2)) hd.le]

end Plane

namespace InverseWall

theorem coupled_mission (hfly : ∀ {T ε τ : ℝ}, 0 < T → ε ∈ Ioc (0:ℝ) 1 → τ ∈ Ioo (-T) 0 →
    ∀ (σ R : ℝ) (V X : ℝ → ℝ), 0 < σ → 0 < R → ContDiff ℝ ∞ V → ContDiff ℝ ∞ X →
      (∀ t ≤ 0, V t = 0) → Coupled T ε (σ/2) τ (Plane.flight V X σ R)) : CoupledMission := by
  intro σ R ratio δ hσ hR hratio hδ L
  obtain ⟨V,X,d,Y,a,f,v,s,u,hV,hVc,hVne,hX,hXc,hx,hd,hL,hY,ha,hf,hsmall,hinit,hstop,hend,
    hv,hs,hsu,hdur,hu,hplateau,hplan,hb,hflat,hclock,hcomp,hext,hrad,htrip,hpos,hfast,hextfast,hfront⟩ :=
    Plane.operational_mission σ R ratio δ hσ hR hratio hδ L
  refine ⟨V,X,d,Y,a,f,v,s,u,hV,hVc,hVne,hX,hXc,hx,hd,hL,hY,ha,hf,hsmall,hinit,hstop,hend,
    hv,hs,hsu,hdur,hu,hplateau,hplan,hb,hflat,hclock,hcomp,hext,hrad,htrip,hpos,hfast,hextfast,hfront,?_,?_⟩
  · linarith only [hd,hY,ha,hf]
  intro T hT
  constructor
  · intro t ht
    exact ⟨by linarith only [ht.1,hT,ha,hf,hY,hd], by linarith only [ht.2,hT]⟩
  · intro ε hε τ hτ
    exact hfly (by linarith only [hT,hd,hY,ha,hf]) hε hτ σ R V X hσ hR hV hX
      (fun t ht => (hinit t ht).2)


theorem joint_flight :
    (∀ {T ε τ : ℝ}, 0 < T → ε ∈ Ioc (0 : ℝ) 1 → τ ∈ Ioo (-T) 0 →
      (∀ (μ : ℝ) (b : E → ℝ), 0 < μ → Wall T μ b →
        Coupled T ε μ τ (fun p => ![b p, 0])) ∧
      (∀ (σ R : ℝ) (V X : ℝ → ℝ), 0 < σ → 0 < R → ContDiff ℝ ∞ V → ContDiff ℝ ∞ X →
        (∀ t ≤ 0, V t = 0) →
        let B := Plane.flight V X σ R
        Wall T (σ/2) (fun p => B p 0) ∧ Coupled T ε (σ/2) τ B)) ∧ CoupledMission := by
  refine ⟨fun {_ _ _} hT hε hτ => finite_flight hT hε hτ, coupled_mission ?_⟩
  intro T ε τ hT hε hτ σ R V X hσ hR hV hX hoff
  exact ((finite_flight hT hε hτ).2 σ R V X hσ hR hV hX hoff).2

end InverseWall
end



open Set MeasureTheory
namespace Rescue31
private theorem collapse {f d : ℝ → ℝ} {l r b : ℝ} (lr : l ≤ r) (hb : 0 < b)
    (h0 : f l ≤ -b) (hd : ∀ s ∈ Icc l r, HasDerivAt f (d s) s)
    (hn : ∀ s ∈ Ioo l r, d s ≤ 0)
    (he : ∀ s ∈ Ioo l r, f s < 0 → d s ≤ -(f s)^2 / 2) :
    (r-l) * b < 2 ∧ f r ≤ -(2*b / (2-(r-l)*b)) := by
  have hi : interior (Icc l r) = Ioo l r := interior_Icc
  have mono : AntitoneOn f (Icc l r) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc l r)
    · exact fun s hs => (hd s hs).continuousAt.continuousWithinAt
    · exact fun s hs => (hd s (interior_subset hs)).differentiableAt.differentiableWithinAt
    · intro s hs
      rw [(hd s (interior_subset hs)).deriv]
      exact hn s (hi ▸ hs)
  have neg (s : ℝ) (hs : s ∈ Icc l r) : f s < 0 :=
    lt_of_le_of_lt (mono (left_mem_Icc.mpr lr) hs hs.1) (by linarith)
  have dn (s : ℝ) (hs : s ∈ Icc l r) :
      HasDerivAt (fun t => 2 * (f t)⁻¹ - t) (2 * (-d s / f s ^ 2) - 1) s :=
    (((hd s hs).inv (neg s hs).ne).const_mul 2).sub (hasDerivAt_id s)
  have mon : MonotoneOn (fun t => 2 * (f t)⁻¹ - t) (Icc l r) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc l r)
    · exact fun s hs => (dn s hs).continuousAt.continuousWithinAt
    · exact fun s hs => (dn s (interior_subset hs)).differentiableAt.differentiableWithinAt
    · intro s hs
      have h := interior_subset hs
      rw [(dn s h).deriv]
      have hp := sq_pos_of_ne_zero (neg s h).ne
      rw [sub_nonneg, ← mul_div_assoc, le_div_iff₀ hp]
      linarith only [he s (hi ▸ hs) (neg s h)]
  have h := mon (left_mem_Icc.mpr lr) (right_mem_Icc.mpr lr) lr
  have hl := neg l (left_mem_Icc.mpr lr)
  have hr := neg r (right_mem_Icc.mpr lr)
  have lo : -(2/b) ≤ 2 * (f l)⁻¹ := by
    rw [← div_eq_mul_inv, le_div_iff_of_neg hl]
    field_simp
    linarith
  have cmp : r-l - 2/b ≤ 2 / f r := by
    rw [div_eq_mul_inv (2:ℝ) (f r)]
    linarith only [lo,h]
  have gap : (r-l)*b < 2 := by
    apply (lt_div_iff₀ hb).mp
    linarith only [cmp, div_neg_of_pos_of_neg (by norm_num : (0:ℝ) < 2) hr]
  refine ⟨gap, ?_⟩
  rw [le_div_iff_of_neg hr] at cmp
  rw [le_neg, div_le_iff₀ (by linarith : 0 < 2-(r-l)*b)]
  field_simp at cmp
  linarith only [cmp]


theorem delayed_budget {θ D q : ℝ → ℝ} {b a T : ℝ}
    (hb : 0 < b) (ha : 0 ≤ a) (ht : a < T)
    (h0 : θ 0 ≤ -b) (hc : Continuous q)
    (hd : ∀ s ∈ Icc 0 T, HasDerivAt θ (D s) s)
    (he : ∀ s ∈ Ico 0 a, D s ≤ -(θ s)^2 / 2)
    (hq : ∀ s ∈ Icc a T, 0 ≤ q s ∧ D s ≤ q s - (θ s)^2 / 2) :
    a * b < 2 ∧ θ a ≤ -(2 * b / (2 - a * b)) ∧
      2 * b / (2 - a * b) < (∫ s in a..T, q s) + 2 / (T - a) := by
  have hr := collapse ha hb h0 (d := D)
    (fun s hs => hd s ⟨hs.1, hs.2.trans ht.le⟩)
    (fun s hs => (he s ⟨hs.1.le,hs.2⟩).trans (by nlinarith [sq_nonneg (θ s)]))
    (fun s hs _ => he s ⟨hs.1.le,hs.2⟩)
  rw [sub_zero] at hr
  refine ⟨hr.1,hr.2,?_⟩
  let w := fun t => θ t + ∫ s in t..T, q s
  let m := 2 * b / (2 - a * b) - ∫ s in a..T, q s
  have wd (s : ℝ) (hs : s ∈ Icc a T) : HasDerivAt w (D s + -q s) s :=
    (hd s ⟨ha.trans hs.1, hs.2⟩).add (intervalIntegral.integral_hasDerivAt_left
      (hc.intervalIntegrable s T) (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt)
  have len := sub_pos.mpr ht
  by_contra! bad
  have hm : 2 / (T-a) ≤ m := by unfold m; linarith only [bad]
  have hmpos := lt_of_lt_of_le (by positivity : 0 < 2 / (T-a)) hm
  have hinit : w a ≤ -m := by unfold w m; linarith only [hr.2]
  have dn (s : ℝ) (hs : s ∈ Ioo a T) : D s + -q s ≤ -(θ s)^2 / 2 := by
    linarith only [(hq s ⟨hs.1.le,hs.2.le⟩).2]
  have mono (s : ℝ) (hs : s ∈ Ioo a T) : D s + -q s ≤ 0 := by
    linarith only [dn s hs, sq_nonneg (θ s)]
  have cmp (s : ℝ) (hs : s ∈ Ioo a T) (hw : w s < 0) : D s + -q s ≤ -(w s)^2 / 2 := by
    have hi : 0 ≤ ∫ t in s..T, q t := intervalIntegral.integral_nonneg hs.2.le
      (fun t h => (hq t ⟨hs.1.le.trans h.1,h.2⟩).1)
    have le : θ s ≤ w s := le_add_of_nonneg_right hi
    nlinarith only [dn s hs, mul_nonneg (sub_nonneg.mpr le) (show 0 ≤ -w s - θ s by linarith)]
  have lim := (collapse ht.le hmpos hinit wd mono cmp).1
  linarith only [lim,(div_le_iff₀ len).mp hm]

end Rescue31

noncomputable section
open Set Filter Topology
open scoped ContDiff
namespace InverseWall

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

private theorem amp31 {x y k p F : ℝ} (hx : 16 < x) (hk : x/2 < k)
    (hy : k ≤ y+2) (hp : 0 ≤ p) (hh : x^2 < 8*p*k^2)
    (hF : p * Real.exp (y/2) ≤ F) : Real.exp (x/4-1) < 2*F := by
  let z := y-x/2+2
  have hz : 0 < z := by unfold z; linarith
  have xpos : 0 < x := by linarith
  have h1 : k ≤ x/2 + z := by unfold z; linarith
  have h2 : k ≤ (x/2) * Real.exp (z/4) := by
    have aux := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (z/4)) xpos.le
    nlinarith only [h1,aux,mul_pos (show 0 < x-8 by linarith) hz]
  have sq := (sq_le_sq₀ (show 0 ≤ k by linarith) (by positivity)).mpr h2
  rw [mul_pow, ← Real.exp_nat_mul, show (↑(2:ℕ) : ℝ) * (z/4) = z/2 by push_cast; ring] at sq
  have first : 1 < 2*p*Real.exp (z/2) := by
    apply lt_of_mul_lt_mul_right _ (sq_nonneg x)
    linarith only [hh,mul_le_mul_of_nonneg_left sq hp]
  have hh' := mul_lt_mul_of_pos_right first (Real.exp_pos (x/4-1))
  rw [one_mul,mul_assoc,← Real.exp_add,show z/2+(x/4-1) = y/2 by unfold z; ring] at hh'
  linarith only [hh',hF]

private theorem payoff31 {x y v F : ℝ} (hx : 16 < x) (hv : 8 < v)
    (hy : x/2-2 < y) (hF : Real.exp (x/4-1) < 2*F) :
    2*(9+(4+x-v*y)*F) < -((3*x-20)*Real.exp (x/4-1)-18) := by
  have g : 4*x-16 < v*y := by
    linarith only [mul_lt_mul_of_pos_right hv (show 0 < y by linarith),hy]
  have pos : 0 < F := by linarith only [hF,Real.exp_pos (x/4-1)]
  linarith only [mul_lt_mul_of_pos_right g pos,
    mul_lt_mul_of_pos_left hF (show 0 < 3*x-20 by linarith)]

theorem propagate (hc : Cruise V X D a v u) (hμ : 0 < μ) (hG : 16 < μ*D)
    (hτ : τ < 0) (hA : 0 < A) (hL : 0 < L)
    (hk : μ*v/2 < rate τ L (star u))
    (hz : μ^2*v^2/8 < F μ τ A L (point X u r) * rate τ L (star u)^2) :
    μ*D + 9 < L*D ∧ μ*D/2-2 < L*u ∧ ∀ q ∈ sphere a D,
      2 < F μ τ A L q ∧ Real.exp (μ*D/4-1) < 2 * F μ τ A L q := by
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
  have hlow : μ*D/2-2 < L*u := by
    rw [hc.length]
    linarith only [mul_lt_mul_of_pos_left hk hu,hrate]
  refine ⟨hlow, ?_⟩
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
  have hh : F μ τ A L p * Real.exp (L*u/2) ≤ F μ τ A L q := by
    unfold F
    rw [mul_right_comm, mul_assoc A]
    exact mul_le_mul (mul_le_mul_of_nonneg_left hb hA.le) hw (Real.exp_pos _).le
      (mul_nonneg hA.le (mul_nonneg (Real.exp_pos _).le (expNegInvGlue.nonneg _)))
  refine ⟨hamp.trans_le hh, amp31 hG ?_ hrate hF ?_ hh⟩
  · rw [hc.length]
    linarith only [mul_lt_mul_of_pos_left hk hu]
  · rw [hc.length]
    change (μ * (v*u))^2 < 8 * F μ τ A L (point X u r) * (u * rate τ L (star u))^2
    linarith only [mul_lt_mul_of_pos_right hz (sq_pos_of_pos hu)]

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
      2 * (η * w p / Real.sqrt (radiusSq p) - d 0 w p - η * Dr w p) * D ≤
        2*(9+(4+(σ/2)*D-v*(L*u))*F (σ/2) τ A L p) := by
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
  rw [hp.2]
  have hu' := div_le_div_of_nonneg_right hu (by positivity : 0 ≤ D/4)
  have raw := add_le_add (sub_le_sub hu' hdt) hdr
  have eq : v*(L*u)=L*D := by rw [hc.length]; ring
  rw [eq]
  calc
    _ ≤ 2 * ((2 + F (σ/2) τ A L p)/(D/4) - L * F (σ/2) τ A L p +
        (1/D + (σ/2) * F (σ/2) τ A L p)) * D :=
      mul_le_mul_of_nonneg_right (by linarith only [raw]) hD0.le
    _ = _ := by field_simp; ring

end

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

theorem price_forced : Priced := by
  intro V X σ R ratio δ D Y a f v s u h T ε τ A L U P H hT hε hτ he
  have hc := cruise_facts h
  have hG := guard_bound h
  obtain ⟨r,hr,hhalf,hd,hq⟩ := half_radius h.width h.radius
  have hj := jet_at h hc hr hhalf hd hq
  obtain ⟨hk,hz⟩ := force_at h hc hG hT hε hτ he hj
  obtain ⟨hl,hy,hF⟩ := propagate hc (half_pos h.width) hG hτ.2 he.1 he.2.1 hk hz
  let w := U ∘ fields T ε
  let b := shift V X σ R
  have hb : ContDiff ℝ ∞ b := (contDiff_apply (𝕜 := ℝ) (fun _ : Fin 2 => ℝ) 0).comp h.smoothB
  have hD := h.separation
  have hprice : 94/D < debt σ D := by
    unfold debt
    apply (div_lt_div_iff_of_pos_right hD).mpr
    have hl' : 4 < Real.exp (σ/2*D/4-1) := by
      linarith only [hG, Real.add_one_le_exp (σ/2*D/4-1)]
    linarith only [mul_lt_mul_of_pos_right (show 28 < 3*(σ/2*D)-20 by linarith only [hG])
      (Real.exp_pos (σ/2*D/4-1)), hl']
  have pos : 0 < debt σ D := lt_trans (by positivity) hprice
  have strict (p : E) (hp : p ∈ sphere a D) (η : ℝ) (hη : η = 1 ∨ η = -1) :
      expansion w b η p < -debt σ D := by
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
    have hw : 0 < w p := zero_lt_one.trans_le (he.2.2.1.positive _)
    rw [screen_trace hrp hu hw hb hoff η hη]
    have hh := signs h hc hT hε hτ he hl hp (hF p hp).1 η hη
    have hi := payoff31 hG hc.speed hy (hF p hp).2
    unfold debt
    rw [← neg_div,lt_div_iff₀ hD]
    exact lt_of_le_of_lt hh hi
  refine ⟨?_, hprice, ?_⟩
  · refine ⟨⟨![a,D/4,0,0], rfl, ?_⟩, ?_⟩
    · simpa [radiusSq] using Real.sqrt_sq (show 0 ≤ D/4 by positivity)
    intro p hp
    have ht : p 0 = a := hp.1
    have hrp : 0 < Real.sqrt (radiusSq p) := hp.2.symm ▸ (by positivity : 0 < D/4)
    have ht0 : p ∈ slab (T+1/2) := by
      change |p 0| < T+1/2
      rw [ht, abs_of_pos h.arrival]
      linarith only [h.turnaround,h.height,hT,hD]
    have hv : V a = 0 := (h.stop a ⟨le_rfl, by linarith [h.height]⟩).2
    have hb0 : b p = 0 := by simp [b,shift,Plane.flight,ht,hv]
    have hw : 0 < w p := zero_lt_one.trans_le (he.2.2.1.positive _)
    obtain ⟨hfuture,hunit,hcross,hn⟩ := normals hrp hw hb0
    refine ⟨ht0,hfuture,hunit,hcross,?_⟩
    intro η hη
    obtain ⟨hn1,hn2,hn3⟩ := hn η hη
    exact ⟨hn1,hn2,hn3,(strict p hp η hη).trans (neg_neg_of_pos pos)⟩
  · intro p hp η hη
    refine ⟨strict p hp η hη, ?_⟩
    intro θ J q h t hh ht h0 hq hd he hlate
    have init : θ 0 ≤ -debt σ D := h0.trans_le (strict p hp η hη).le
    obtain ⟨h1,_,h3⟩ := Rescue31.delayed_budget pos hh ht init hq hd he hlate
    exact ⟨h1,h3⟩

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

theorem mission_price : CoupledMission ∧ Attained ∧ Priced := by
  refine ⟨joint_flight.2,attained_of_forced ?_ joint_flight.2,price_forced⟩
  intro V X σ R ratio δ D Y a f v s u h T ε τ A L U P H hT hε hτ he
  exact (price_forced h hT hε hτ he).1

end Trap
end InverseWall
end
