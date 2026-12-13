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
open scoped ContDiff

namespace Einstein

abbrev Point := ℝ × E
abbrev Index := Option (Fin 3)

-- none labels the future normal; some i labels the spatial leg i.
def eps : Index → ℝ
  | none => -1
  | some _ => 1

def eta (a c : Index) : ℝ := if a = c then eps a else 0

def metric (u b : Point → ℝ) (z v w : Point) : ℝ :=
  (-(v.1 * w.1) + inner ℝ (v.2 - (b z * v.1) • leg 0)
    (w.2 - (b z * w.1) • leg 0)) / u z ^ 2

def tetrad (u b : Point → ℝ) (a : Index) (z : Point) : Point :=
  u z • (match a with
    | none => normalDir b z
    | some i => (0, leg i))

def D (u b : Point → ℝ) (a : Index) (f : Point → ℝ) (z : Point) : ℝ :=
  fderiv ℝ f z (tetrad u b a z)

-- C_acd = g([e_a,e_c],e_d), Γ_acd = g(∇_{e_a} e_c,e_d) by Koszul.
def bracket (u b : Point → ℝ) (a c d : Index) (z : Point) : ℝ :=
  metric u b z (VectorField.lieBracket ℝ (tetrad u b a) (tetrad u b c) z) (tetrad u b d z)

def conn (u b : Point → ℝ) (a c d : Index) (z : Point) : ℝ :=
  (bracket u b a c d z - bracket u b c d a z + bracket u b d a c z) / 2

-- g(R(e_a,e_c)e_d,e_f), R(X,Y) = [∇_X,∇_Y] - ∇_[X,Y].
def riemann (u b : Point → ℝ) (a c d f : Index) (z : Point) : ℝ :=
  D u b a (conn u b c d f) z - D u b c (conn u b a d f) z +
  ∑ k, eps k * (conn u b c d k z * conn u b a k f z -
    conn u b a d k z * conn u b c k f z - bracket u b a c k z * conn u b k d f z)

def ricci (u b : Point → ℝ) (c d : Index) (z : Point) : ℝ :=
  ∑ a, eps a * riemann u b a c d a z

def tensor (u b : Point → ℝ) (c d : Index) (z : Point) : ℝ :=
  ricci u b c d z - (∑ a, eps a * ricci u b a a z) / 2 * eta c d

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

def source (s : Point → Frame F) (a c : Index) (z : Point) : ℝ :=
  match a, c with
  | none, none => (s z).rho
  | some i, none | none, some i => (s z).mom i
  | some i, some j => (s z).stress i j

-- (div T)_d = Σ_a ε_a (∇_{e_a} T)(e_a,e_d).
def divergence (u b : Point → ℝ) (s : Point → Frame F) (d : Index) (z : Point) : ℝ :=
  ∑ a, eps a * (D u b a (source s a d) z -
    ∑ k, eps k * (conn u b a a k z * source s k d z + conn u b a d k z * source s a k z))

end Einstein

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

structure EinsteinSlab (u b : ℝ × E → ℝ) (Y : ℝ × E → F) (q : E → ℝ) (g : E → E)
    (K : F → F →ₗ[ℝ] F) (P : F → ℝ) (p : F) (A : F → ℝ)
    (V X : ℝ → ℝ) (σ R T : ℝ) : Prop where
  hu : ContDiff ℝ 2 u
  hy : ContDiff ℝ 1 Y
  hq : ContDiff ℝ 1 q
  hg : ContDiff ℝ 1 g
  hK : ∀ a, Function.Injective (K a)
  hjet : ∀ x t v, fderiv ℝ u (0, x) (t, v) = t * q x + inner ℝ (g x) v
  hcomp : ∀ x v : E, ‖v‖ = 1 → ¬ IntegrableOn (fun s => (past u x v s ^ 2)⁻¹) (Ici 0)
  pot : ∀ᶠ a in 𝓝 p, 0 ≤ P a
  afU : Tendsto (snap u) (cocompact E) (𝓝 1)
  afY : Tendsto (snap Y) (cocompact E) (𝓝 p)
  afQ : Tendsto (fun x : E => ‖x‖ * q x) (cocompact E) (𝓝 0)
  coupling : ∀ z, u z = A (Y z)
  regular : ContDiff ℝ 2 A
  positive : ∀ z, 0 < u z
  width : 0 < σ
  radius : 0 < R
  duration : 0 < T
  pulse : ContDiff ℝ ∞ V
  preflight : ∀ t ≤ 0, V t = 0
  shift : b = tanhWall σ R V X
  shiftReg : ContDiff ℝ 2 b
  sourceReg : ∀ a c, ContDiff ℝ 1 (Einstein.source (frame u b Y K P) a c)
  einstein : ∀ t ≤ T, ∀ x a c,
    Einstein.tensor u b a c (t,x) = Einstein.source (frame u b Y K P) a c (t,x)
  conserved : ∀ t ∈ Icc 0 T, ∀ x d, Einstein.divergence u b (frame u b Y K P) d (t,x) = 0

theorem einstein_no_flight
    {u b : ℝ × E → ℝ} {Y : ℝ × E → F} {q : E → ℝ} {g : E → E}
    {K : F → F →ₗ[ℝ] F} {P : F → ℝ} {p : F} {A : F → ℝ}
    {V X : ℝ → ℝ} {σ R T : ℝ} (h : EinsteinSlab u b Y q g K P p A V X σ R T) :
    (∀ x, VacuumData u Y q g P p x) ∧
      ∀ t ∈ Icc 0 T, V t = 0 ∧ ∀ x, Y (t,x) = p ∧ u (t,x) = 1 ∧ (frame u b Y K P (t,x)).rho = 0 := by
  sorry

end Slice.Flow
