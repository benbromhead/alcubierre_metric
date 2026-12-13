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
def K (b : Shift) (p : E) : E := pt 1 (b p) 1
def expansion (b : Shift) (p : E) : ℝ :=
  D 1 (fun q => b q 0) p + D 2 (fun q => b q 1) p
def strain (b : Shift) (p : E) : ℝ :=
  (D 1 (fun q => b q 0) p)^2 + (D 2 (fun q => b q 1) p)^2 +
  (D 2 (fun q => b q 0) p + D 1 (fun q => b q 1) p)^2 / 2
def Ray (b : Shift) (γ : ℝ → E) : Prop :=
  ∀ t, HasDerivAt γ (K b (γ t)) t

def g (b : Shift) (p v w : E) : ℝ :=
  -(v 0 * w 0) + (v 1 - b p 0 * v 0) * (w 1 - b p 0 * w 0) +
  (v 2 - b p 1 * v 0) * (w 2 - b p 1 * w 0) + v 3 * w 3



def lower (b : Shift) (p v : E) : E := fun i => g b p v (e i)

def sharp (b : Shift) (p a : E) : E :=
  let u := -(a 0 + b p 0 * a 1 + b p 1 * a 2)
  ![u, a 1 + b p 0 * u, a 2 + b p 1 * u, a 3]

def gInv (b : Shift) (p : E) (i j : Fin 4) : ℝ := sharp b p (e j) i

def dg (b : Shift) (p u v w : E) : ℝ := fderiv ℝ (fun q => g b q v w) p u

def Gamma (b : Shift) (p v w : E) : E := sharp b p (fun i =>
  (dg b p v w (e i) + dg b p w v (e i) - dg b p (e i) v w) / 2)

def AffineNull (b : Shift) (γ : ℝ → E) : Prop :=
  ∀ t, HasDerivAt γ (deriv γ t) t ∧ 0 < deriv γ t 0 ∧
    g b (γ t) (deriv γ t) (deriv γ t) = 0 ∧
    HasDerivAt (deriv γ) (-Gamma b (γ t) (deriv γ t) (deriv γ t)) t

def frame (b : Shift) (p v : E) : E :=
  ![v 0, v 1 + b p 0 * v 0, v 2 + b p 1 * v 0, v 3]

def coframe (b : Shift) (p v : E) : E :=
  ![v 0, v 1 - b p 0 * v 0, v 2 - b p 1 * v 0, v 3]

def dFrame (b : Shift) (p v w : E) : E :=
  fderiv ℝ (fun q => frame b q w) p (frame b p v)

def conn (b : Shift) (p v w : E) : E :=
  coframe b p (dFrame b p v w + Gamma b p (frame b p v) (frame b p w))

def bracket (b : Shift) (p v w : E) : E :=
  coframe b p (dFrame b p v w - dFrame b p w v)

def iterConn (b : Shift) (p x y z : E) : E :=
  fderiv ℝ (fun q => conn b q y z) p (frame b p x) + conn b p x (conn b p y z)

def riemann (b : Shift) (p x y z : E) : E :=
  iterConn b p x y z - iterConn b p y x z - conn b p (bracket b p x y) z

def ricci (b : Shift) (p v w : E) : ℝ :=
  ∑ i, riemann b p (e i) (coframe b p v) (coframe b p w) i

def normal (b : Shift) (p : E) : E := pt 1 (b p) 0

def TimelikeAC (b : Shift) (c : ℝ → E) (a d : ℝ) : Prop :=
  a < d ∧ AbsolutelyContinuousOnInterval c a d ∧
  ∀ᵐ s ∂volume.restrict (Ioc a d), ∃ v : E, HasDerivAt c v s ∧
    g b (c s) v v < 0 ∧ g b (c s) v (normal b (c s)) < 0

def Achronal (b : Shift) (γ : ℝ → E) : Prop :=
  ∀ (c : ℝ → E) (a d : ℝ), TimelikeAC b c a d →
    c a ∈ range γ → c d ∈ range γ → False

def nullPhase : E →L[ℝ] ℝ :=
  ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 0 -
  ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 3

def RicciAlong (b : Shift) (γ : ℝ → E) (t : ℝ) : ℝ :=
  ricci b (γ t) (deriv γ t) (deriv γ t)

def TransverseLine (b : Shift) (γ : ℝ → E) : Prop :=
  ContDiff ℝ ∞ γ ∧ (∀ t, γ t 0 = t) ∧ (∀ t, γ t 3 = γ 0 3 + t) ∧
  Ray b γ ∧ AffineNull b γ ∧ Achronal b γ ∧
  ∀ t, RicciAlong b γ t = -deriv (expansion b ∘ γ) t - strain b (γ t)

def shear (b : Shift) (p : E) : ℝ :=
  ((D 1 (fun q => b q 0) p - D 2 (fun q => b q 1) p)^2 +
    (D 2 (fun q => b q 0) p + D 1 (fun q => b q 1) p)^2) / 2

def alcShape (v σ R s : ℝ) := v *
  ((Real.tanh (σ * (Real.sqrt s + R)) - Real.tanh (σ * (Real.sqrt s - R))) /
   (2 * Real.tanh (σ * R)))

def flight (V X : ℝ → ℝ) (σ R : ℝ) : Shift := fun p =>
  ![V (p 0) * alcShape 1 σ R ((p 1 - X (p 0))^2 + p 2^2 + p 3^2), 0]

def TimeCompact (b : Shift) : Prop := ∃ C : ℝ, ∀ p : E, C < |p 0| → b p = 0

abbrev TotalStress := E → E →L[ℝ] E →L[ℝ] ℝ

def scalarCurv (b : Shift) (p : E) : ℝ :=
  ∑ i, ∑ j, gInv b p i j * ricci b p (e i) (e j)

def EinsteinLaw (b : Shift) (Λ κ : ℝ) (T : TotalStress) : Prop :=
  ∀ p v w, ricci b p v w - scalarCurv b p / 2 * g b p v w + Λ * g b p v w = κ * T p v w

def stressAlong (T : TotalStress) (γ : ℝ → E) (t : ℝ) : ℝ :=
  T (γ t) (deriv γ t) (deriv γ t)

def wall (b : Shift) (p : E) : ℝ :=
  (D 1 (fun q => b q 0) p)^2 + (D 2 (fun q => b q 0) p)^2 / 2

def ReversingControls : Prop :=
  ∀ A : ℝ, 0 < A → ∃ V X : ℝ → ℝ, ContDiff ℝ ∞ V ∧ HasCompactSupport V ∧ V ≠ 0 ∧
    ContDiff ℝ ∞ X ∧ HasCompactSupport X ∧ (∀ t, HasDerivAt X (V t) t) ∧
    V (-1) = -A ∧ V 1 = A ∧ Integrable V ∧ (∫ t, V t) = 0

-- α = Ω⁻² is the positive affine speed. Coordinates are (t,x,y,z).
def jordanMetric (b : Shift) (α : E → ℝ) (p v w : E) : ℝ := (α p)⁻¹ * g b p v w

def jordanK (b : Shift) (α : E → ℝ) (p : E) : E := α p • K b p

def JordanRay (b : Shift) (α : E → ℝ) (γ : ℝ → E) : Prop :=
  ∀ s, HasDerivAt γ (jordanK b α (γ s)) s

def jordanExpansion (b : Shift) (α : E → ℝ) (p : E) : ℝ :=
  α p * expansion b p - fderiv ℝ α p (K b p)

def jordanSharp (b : Shift) (α : E → ℝ) (p a : E) : E := α p • sharp b p a

def jordanDg (b : Shift) (α : E → ℝ) (p u v w : E) : ℝ :=
  fderiv ℝ (fun q => jordanMetric b α q v w) p u

def jordanGamma (b : Shift) (α : E → ℝ) (p v w : E) : E :=
  jordanSharp b α p (fun i => (jordanDg b α p v w (e i) +
    jordanDg b α p w v (e i) - jordanDg b α p (e i) v w) / 2)

def JordanAffine (b : Shift) (α : E → ℝ) (γ : ℝ → E) : Prop :=
  ∀ s, HasDerivAt γ (deriv γ s) s ∧ 0 < deriv γ s 0 ∧
    jordanMetric b α (γ s) (deriv γ s) (deriv γ s) = 0 ∧
    HasDerivAt (deriv γ) (-jordanGamma b α (γ s) (deriv γ s) (deriv γ s)) s

-- The frame α·frame is not unit. It is used for the endomorphism trace,
-- which requires a basis and its inverse, not an orthonormal basis.
def jordanFrame (b : Shift) (α : E → ℝ) (p v : E) : E := α p • frame b p v

def jordanCoframe (b : Shift) (α : E → ℝ) (p v : E) : E := (α p)⁻¹ • coframe b p v

def jordanDFrame (b : Shift) (α : E → ℝ) (p v w : E) : E :=
  fderiv ℝ (fun q => jordanFrame b α q w) p (jordanFrame b α p v)

def jordanConn (b : Shift) (α : E → ℝ) (p v w : E) : E :=
  jordanCoframe b α p (jordanDFrame b α p v w +
    jordanGamma b α p (jordanFrame b α p v) (jordanFrame b α p w))

def jordanBracket (b : Shift) (α : E → ℝ) (p v w : E) : E :=
  jordanCoframe b α p (jordanDFrame b α p v w - jordanDFrame b α p w v)

def jordanIter (b : Shift) (α : E → ℝ) (p x y z : E) : E :=
  fderiv ℝ (fun q => jordanConn b α q y z) p (jordanFrame b α p x) +
  jordanConn b α p x (jordanConn b α p y z)

-- R(X,Y)Z = ∇_X∇_Y Z - ∇_Y∇_X Z - ∇_[X,Y] Z for constant frame components.
def jordanRiemann (b : Shift) (α : E → ℝ) (p x y z : E) : E :=
  jordanIter b α p x y z - jordanIter b α p y x z - jordanConn b α p (jordanBracket b α p x y) z

def jordanRicci (b : Shift) (α : E → ℝ) (p v w : E) : ℝ :=
  ∑ i, jordanRiemann b α p (e i) (jordanCoframe b α p v) (jordanCoframe b α p w) i

def jordanClock (α : E → ℝ) (γ : ℝ → E) (t : ℝ) : ℝ :=
  ∫ x in (0 : ℝ)..t, (α (γ x))⁻¹

def ClockComplete (α : E → ℝ) (γ : ℝ → E) : Prop :=
  Tendsto (jordanClock α γ) atTop atTop ∧ Tendsto (jordanClock α γ) atBot atBot

def JordanTimelikeAC (b : Shift) (α : E → ℝ) (c : ℝ → E) (a d : ℝ) : Prop :=
  a < d ∧ AbsolutelyContinuousOnInterval c a d ∧
  ∀ᵐ s ∂volume.restrict (Ioc a d), ∃ v : E, HasDerivAt c v s ∧
    jordanMetric b α (c s) v v < 0 ∧
    jordanMetric b α (c s) v (normal b (c s)) < 0

def JordanAchronal (b : Shift) (α : E → ℝ) (η : ℝ → E) : Prop :=
  ∀ (c : ℝ → E) (a d : ℝ), JordanTimelikeAC b α c a d →
    c a ∈ range η → c d ∈ range η → False

def kineticAlong (φ : E → ℝ) (h : ℝ → ℝ) (η : ℝ → E) (s : ℝ) : ℝ :=
  h (φ (η s)) * (deriv (φ ∘ η) s)^2

def jordanRicciAlong (b : Shift) (α : E → ℝ) (η : ℝ → E) (s : ℝ) : ℝ :=
  jordanRicci b α (η s) (deriv η s) (deriv η s)

-- 8πG = 1. Only the scalar-tensor null projection is assumed, not a field realization.
def JordanLaw (b : Shift) (α φ : E → ℝ) (F h : ℝ → ℝ) (T : TotalStress) : Prop :=
  ContDiff ℝ ∞ φ ∧ ContDiff ℝ ∞ F ∧ ContDiff ℝ ∞ h ∧
  (∀ p, 0 < F (φ p)) ∧ Continuous T ∧ (∀ p v w, T p v w = T p w v) ∧
  ∀ η : ℝ → E, JordanAffine b α η → ∀ s,
    (deriv (F ∘ φ ∘ η) s)^2 / (2 * F (φ (η s))) ≤ kineticAlong φ h η s ∧
    F (φ (η s)) * jordanRicciAlong b α η s = stressAlong T η s + kineticAlong φ h η s +
      deriv (deriv (F ∘ φ ∘ η)) s

def jordanBulk (θ q F P : ℝ → ℝ) (s : ℝ) : ℝ :=
  F s * (q s + (θ s - deriv F s / F s)^2 / 2) + P s - (deriv F s)^2 / (2 * F s)

def ANECDeficit (M : ℝ → ℝ) : Prop :=
  (∃ δ : ℝ, 0 < δ ∧ ∀ U V : ℝ, ∃ L : ℝ, 0 ≤ L ∧
    (∫ s in (-(U+L))..(V+L), M s) < -δ) ∧
  (∀ I : ℝ, Tendsto (fun r : ℝ × ℝ => ∫ s in (-r.1)..r.2, M s)
    (atTop ×ˢ atTop) (𝓝 I) → I < 0) ∧
  (∀ a b I : ℝ, Tendsto (fun r : ℝ => ∫ s in (a-r)..(b+r), M s) atTop (𝓝 I) → I < 0) ∧
  (Integrable M → (∫ s, M s) < 0)

def JordanDeficit (θ q F P M : ℝ → ℝ) : Prop :=
  (∀ a b d ε : ℝ, a ≤ b → 0 < ε → ∃ L : ℝ, d ≤ L ∧ 0 ≤ L ∧
    (∫ s in (a-L)..(b+L), M s) < -(∫ s in a..b, jordanBulk θ q F P s) + ε) ∧
  ANECDeficit M

def screenAlong (b : Shift) (α : E → ℝ) (η : ℝ → E) (s : ℝ) : ℝ :=
  (α (η s))^2 * shear b (η s)

def MissionStatement : Prop := ReversingControls ∧
  ∀ (V X : ℝ → ℝ) (σ R : ℝ), ContDiff ℝ ∞ V → HasCompactSupport V → V ≠ 0 →
    ContDiff ℝ ∞ X → 0 < σ → 0 < R →
    let b := flight V X σ R
    ContDiff ℝ ∞ b ∧
    (∀ p v w, g b p (frame b p v) (frame b p w) =
      -(v 0 * w 0) + v 1 * w 1 + v 2 * w 2 + v 3 * w 3) ∧
    (∀ p i j, (∑ a, g b p (e i) (e a) * gInv b p a j) = if i = j then 1 else 0) ∧
    (∀ Λ κ : ℝ, 0 < κ → ∃! T : TotalStress, EinsteinLaw b Λ κ T) ∧
    ∀ p : E, p 2 ≠ 0 → ∃ γ : ℝ → E, γ (p 0) = p ∧ TransverseLine b γ ∧
      (∀ t, γ t 2 = p 2) ∧ (∀ t, V t ≠ 0 → 0 < shear b (γ t) ∧ 0 < wall b (γ t)) ∧
      (∀ α : E → ℝ, ContDiff ℝ ∞ α → (∀ x, 0 < α x) → ClockComplete α γ →
         ∃ η : ℝ → E, (∀ t, η (jordanClock α γ t) = γ t) ∧ range η = range γ ∧
           ContDiff ℝ ∞ η ∧ JordanRay b α η ∧ JordanAffine b α η ∧ JordanAchronal b α η ∧
           JordanDeficit (jordanExpansion b α ∘ η) (screenAlong b α η)
             (fun _ => 1) (fun _ => 0) (jordanRicciAlong b α η) ∧
           ∀ (φ : E → ℝ) (F h : ℝ → ℝ) (T : TotalStress), JordanLaw b α φ F h T →
             JordanDeficit (jordanExpansion b α ∘ η) (screenAlong b α η)
               (F ∘ φ ∘ η) (kineticAlong φ h η) (stressAlong T η)) ∧
      Integrable (wall b ∘ γ) ∧ Integrable (RicciAlong b γ) ∧
      (∫ t, RicciAlong b γ t) = -(∫ t, wall b (γ t)) ∧ (∫ t, RicciAlong b γ t) < 0 ∧
      ∀ (Λ κ : ℝ) (T : TotalStress), 0 < κ → EinsteinLaw b Λ κ T →
        Integrable (stressAlong T γ) ∧ (∫ t, stressAlong T γ t) = -(∫ t, wall b (γ t)) / κ ∧
        (∫ t, stressAlong T γ t) < 0

theorem finite_mission : MissionStatement := by sorry
end Plane
end
