import Mathlib
open Filter Set MeasureTheory Topology
noncomputable section
namespace Slice
abbrev E := EuclideanSpace ℝ (Fin 3)
def div3 (g : E → E) (x : E) := ∑ i : Fin 3, fderiv ℝ g x (EuclideanSpace.single i 1) i

def snap {F : Type*} (f : ℝ × E → F) (x : E) := f (0, x)
def past {F : Type*} (f : ℝ × E → F) (x v : E) (s : ℝ) := f (-s, x + s • v)

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

def vel (Y : ℝ × E → F) (x : E) := fderiv ℝ Y (0, x) (1, 0)
def kinetic (K : F → F →ₗ[ℝ] F) (Y : ℝ × E → F) (x : E) :=
  ‖K (snap Y x) (vel Y x)‖ ^ 2 +
  ∑ i : Fin 3, ‖K (snap Y x) (fderiv ℝ (snap Y) x (EuclideanSpace.single i 1))‖ ^ 2


structure ScalarPreflight (U : ℝ × E → ℝ) (Y : ℝ × E → F) (q : E → ℝ) (g : E → E)
    (K : F → F →ₗ[ℝ] F) (P : F → ℝ) (p : F) : Prop where
  hu : ContDiff ℝ 2 U
  hy : ContDiff ℝ 1 Y
  hq : ContDiff ℝ 1 q
  hg : ContDiff ℝ 1 g
  hK : ∀ a, Function.Injective (K a)
  hpos : ∀ t ≤ 0, ∀ x, 0 < U (t, x)
  hjet : ∀ x t v, fderiv ℝ U (0, x) (t, v) = t * q x + inner ℝ (g x) v
  hnull : ∀ x v : E, ‖v‖ = 1 → ∀ s > 0,
    2 * deriv (deriv (past U x v)) s = past U x v s * ‖K (past Y x v s) (deriv (past Y x v) s)‖ ^ 2
  hcomp : ∀ x v : E, ‖v‖ = 1 → ¬ IntegrableOn (fun s => (past U x v s ^ 2)⁻¹) (Ici 0)
  ham : ∀ x, 2 * snap U x * div3 g x + 3 * (q x ^ 2 - ‖g x‖ ^ 2) =
    snap U x ^ 2 * kinetic K Y x / 2 + P (snap Y x)
  mom : ∀ x v, 2 * snap U x * fderiv ℝ q x v =
    snap U x ^ 2 * inner ℝ (K (snap Y x) (vel Y x)) (K (snap Y x) (fderiv ℝ (snap Y) x v))
  pot : ∀ᶠ a in 𝓝 p, 0 ≤ P a
  afU : Tendsto (snap U) (cocompact E) (𝓝 1)
  afY : Tendsto (snap Y) (cocompact E) (𝓝 p)
  afQ : Tendsto (fun x : E => ‖x‖ * q x) (cocompact E) (𝓝 0)

def VacuumData (U : ℝ × E → ℝ) (Y : ℝ × E → F) (q : E → ℝ) (g : E → E)
    (P : F → ℝ) (p : F) (x : E) : Prop :=
  snap U x = 1 ∧ q x = 0 ∧ g x = 0 ∧ snap Y x = p ∧ vel Y x = 0 ∧
    fderiv ℝ (snap Y) x = 0 ∧ P (snap Y x) = 0

end Slice
namespace Slice.Flow
open Real
def hamDensity (u b : ℝ × E → ℝ) (z : ℝ × E) : ℝ :=
  let d (f : ℝ × E → ℝ) (i : Fin 3) (w : ℝ × E) :=
    fderiv ℝ f w (0, EuclideanSpace.single i 1)
  let q := fderiv ℝ u z (1, EuclideanSpace.single 0 (b z))
  2 * u z * (∑ i, d (d u i) i z) - 3 * (∑ i, d u i z ^ 2) + 3 * q ^ 2 -
    2 * u z * q * d b 0 z - u z ^ 2 * (d b 1 z ^ 2 + d b 2 z ^ 2) / 4


end Slice.Flow
namespace Slice.Flow
open scoped ContDiff

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

structure Frame (F : Type*) where
  w : F
  a : Fin 3 → F
  potential : ℝ

def leg (i : Fin 3) : E := EuclideanSpace.single i 1

def normalDir (b : ℝ × E → ℝ) (z : ℝ × E) : ℝ × E := (1, b z • leg 0)

def frame (u b : ℝ × E → ℝ) (Y : ℝ × E → F) (K : F → F →ₗ[ℝ] F)
    (P : F → ℝ) (z : ℝ × E) : Frame F :=
  ⟨u z • K (Y z) (fderiv ℝ Y z (normalDir b z)),
   fun i => u z • K (Y z) (fderiv ℝ Y z (0, leg i)), P (Y z)⟩

def Frame.rho (s : Frame F) :=
  (‖s.w‖ ^ 2 + ∑ i, ‖s.a i‖ ^ 2) / 2 + s.potential

def Frame.mom (s : Frame F) : E := WithLp.toLp 2 (fun i => inner ℝ s.w (s.a i))

def Frame.stress (s : Frame F) (i j : Fin 3) :=
  inner ℝ (s.a i) (s.a j) + if i = j then ‖s.w‖ ^ 2 - s.rho else 0

def Frame.trace (s : Frame F) := (∑ i, s.stress i i) - s.rho

def weight (u : ℝ × E → ℝ) (z : ℝ × E) := (u z ^ 4)⁻¹

def energy (u : ℝ × E → ℝ) (s : ℝ × E → Frame F) (z : ℝ × E) := weight u z * (s z).rho

def current (u b : ℝ × E → ℝ) (s : ℝ × E → Frame F) (z : ℝ × E) :=
  weight u z • ((b z * (s z).rho) • leg 0 - (s z).mom)

def work (u b : ℝ × E → ℝ) (s : ℝ × E → Frame F) (z : ℝ × E) :=
  weight u z * (fderiv ℝ u z (normalDir b z) / u z * (s z).trace -
    ∑ i, fderiv ℝ b z (0, leg i) * (s z).stress i 0)

def Balance (u b : ℝ × E → ℝ) (s : ℝ × E → Frame F) (T : ℝ) : Prop :=
  ∀ t ∈ Icc 0 T, ∀ x, fderiv ℝ (energy u s) (t,x) (1,0) +
    div3 (fun y => current u b s (t,y)) x = work u b s (t,x)

def tanhWall (σ R : ℝ) (V X : ℝ → ℝ) (z : ℝ × E) :=
  let r := ‖z.2 - EuclideanSpace.single 0 (X z.1)‖
  V z.1 * ((Real.tanh (σ * (r + R)) - Real.tanh (σ * (r - R))) / (2 * Real.tanh (σ * R)))

structure ScalarSlab (u b : ℝ × E → ℝ) (Y : ℝ × E → F) (q : E → ℝ) (g : E → E)
    (K : F → F →ₗ[ℝ] F) (P : F → ℝ) (p : F) (A : F → ℝ)
    (V X : ℝ → ℝ) (σ R T : ℝ) : Prop where
  initial : ScalarPreflight u Y q g K P p
  coupling : ∀ z, u z = A (Y z)
  regular : ContDiff ℝ 2 A
  positive : ∀ z, 0 < u z
  width : 0 < σ
  radius : 0 < R
  duration : 0 < T
  pulse : ContDiff ℝ ∞ V
  preflight : ∀ t ≤ 0, V t = 0
  shift : b = tanhWall σ R V X
  shiftReg : ContDiff ℝ 1 b
  densityReg : ContDiff ℝ 1 (energy u (frame u b Y K P))
  currentReg : ContDiff ℝ 1 (current u b (frame u b Y K P))
  conserved : Balance u b (frame u b Y K P) T
  ham : ∀ t ∈ Icc 0 T, ∀ x, hamDensity u b (t,x) = (frame u b Y K P (t,x)).rho

end Slice.Flow

namespace Slice.Flow
variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

theorem scalar_no_flight
    {u b : ℝ × E → ℝ} {Y : ℝ × E → F} {q : E → ℝ} {g : E → E}
    {K : F → F →ₗ[ℝ] F} {P : F → ℝ} {p : F} {A : F → ℝ}
    {V X : ℝ → ℝ} {σ R T : ℝ} (h : ScalarSlab u b Y q g K P p A V X σ R T) :
    (∀ x, VacuumData u Y q g P p x) ∧
      ∀ t ∈ Icc 0 T, V t = 0 ∧ ∀ x, Y (t,x) = p ∧ u (t,x) = 1 ∧ (frame u b Y K P (t,x)).rho = 0 := by
  sorry

end Slice.Flow
